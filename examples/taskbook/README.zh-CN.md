# Taskbook——一个小型教学应用

[English](README.md) · **简体中文**

第 59 章配套工程。代码是本书原创示例，按 [MIT](../../LICENSE-CODE) 授权；没有复制 Taskly 源码，与真实产品的数据格式独立。需要完整 Racket 9.3，不需要安装第三方包。

在本目录执行以下命令，使用一个尚不存在的练习数据库路径，不要使用真实 Taskly 数据库：

```sh
raco test taskbook-test.rkt
racket cli.rkt practice.sqlite init
racket cli.rkt practice.sqlite add "Read a chapter"
racket cli.rkt practice.sqlite add "Write a test"
racket cli.rkt practice.sqlite done 1
racket cli.rkt practice.sqlite list
racket cli.rkt practice.sqlite reopen 1
racket cli.rkt practice.sqlite export
```

完成第 1 项任务后，list 输出：

```text
1 [x] Read a chapter
2 [ ] Write a test
```

- core.rkt：不可变任务记录、字段验证、纯函数形式的新增、完成、重新打开、筛选规则。编号是唯一的正 SQLite 整数，本教学版本不提供删除操作。
- store.rkt：显式初始化 SQLite 文件、版本检查、参数化 SQL、事务内快照更新与连接释放。
- cli.rkt：显式数据库路径、文本列表、带版本的 JSON 导出；操作失败退出码为 1，命令用法错误为 2。
- taskbook-test.rkt：业务测试、真实 CLI 子进程、重启持久化、非法输入，以及部分写入后注入 SQL 失败的回滚检查。

本项目假定小型本地数据集、同一时间只有一个交互式写入者。为教学清晰度，事务内替换整个快照，而非追求性能；并发写入可能遇到数据库 busy 错误，没有重试策略。版本检查不是完整的数据库模式或安全校验。初始化不主动截断已有文件；若创建新文件后失败，请检查该文件，并使用新路径重试。JSON 导出只是快照，尚非经过验证的备份恢复流程。未提供加密、生产级迁移、删除或打包发行。尝试其他界面时复用 core.rkt 与 store.rkt，不必重写规则；本书 Glaze、Rivet 和 Loom 示例是独立起点，并非已接入 Taskbook 的适配器。

从测试入手，尝试增加纯函数 rename-task，覆盖普通输入、编号不存在与空标题，然后增加 CLI 命令及事务测试。

## 选修：本地 HTTP API

初始化独立练习数据库后，在终端环境中设置新的非空 TASKBOOK_TOKEN，再运行 `racket api.rkt practice.sqlite`。服务仅绑定 127.0.0.1:8766。在另一个设置了相同令牌的终端尝试（POSIX shell）：

```sh
curl -H "Authorization: Bearer $TASKBOOK_TOKEN" http://127.0.0.1:8766/tasks
curl -H "Authorization: Bearer $TASKBOOK_TOKEN" -H "Content-Type: application/json" -d '{"title":"Learn HTTP"}' http://127.0.0.1:8766/tasks
curl -H "Authorization: Bearer $TASKBOOK_TOKEN" -H "Content-Type: application/json" -d '{"done":true}' http://127.0.0.1:8766/tasks/1/completion
```

GET /tasks 返回快照；POST /tasks 新增任务（201）；POST /tasks/ID/completion 修改完成状态（200）。最后一条命令请使用实际存在的编号。错误使用 JSON 和 400/401/404/405/413/415/500 状态码。通过其他 CLI 进程写入前先停止服务。令牌只是本地教学防护，不是生产认证；未启用 CORS。解析长度限制发生在服务器接收请求体之后，不是传输层防护。不要开放端口、建立公网隧道或公开部署。本例使用 Racket 自带 Web Server，不依赖 Loom。`raco test api-test.rkt` 检查模拟请求/响应对象及 CLI 共用 SQLite 行为，另运行 `racket http-smoke.rkt`（本机 8766 端口空闲），启动真实服务和临时 SQLite 数据库，检查 HTTP 状态码、响应头、JSON、拒绝写入、停止服务后 CLI 写入以及重启持久化。使用独立测试令牌，并清理自身进程和文件。不覆盖浏览器、原生界面或生产安全。

## 选修：原生桌面窗口

初始化独立练习数据库后，在图形会话中执行 `racket desktop.rkt practice.sqlite`。输入标题，点击 Add，选择任务，点击 Complete/Reopen，再尝试 Refresh；在标题输入框按 Enter 也可新增。操作失败时保留上次已知列表并显示错误对话框；仅成功新增后清空标题。窗口使用基础 `racket/gui/base`，不是 Glaze 或 Rivet 应用。使用前停止其他写入入口。小型示例同步执行短 SQLite 操作；长任务需要第 34 章介绍的后台工作方式。

`raco test desktop-test.rkt` 测试无图形依赖的控制器、失败行为及 CLI 互操作；`raco make desktop.rkt` 编译窗口源码。二者均不能证明真实窗口行为。请在目标平台手动测试焦点、选择、错误、缩放、刷新和关闭重启。参见[设计与原型](../../design/DESIGN.md)，此处不宣称已完成原生窗口验收。
