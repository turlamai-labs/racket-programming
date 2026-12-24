# 选修：跨应用契约实验

[English](README.md) · **简体中文**

第 46 章原创 MIT 教学示例，使用 [Keel 固定源码 9020441f3322d31165e4b85b54c31844f8dd3f1b](https://github.com/turlamai-labs/keel/tree/9020441f3322d31165e4b85b54c31844f8dd3f1b)（包元数据 0.4）。上游另有 v0.4.0 Release，本实验固定核对过的源码 commit，而非发行标签。需要完整 Racket 9.3、Git、Bash 与网络。在本书仓库根目录执行：

```sh
bash examples/contract-lab/check.sh
```

脚本在临时 PLTUSERHOME 安装，测试后清理，不改变 Taskbook 或书站固定的 Folio 环境。

实验验证值往返、Map 的规范化顺序、Int64 固定字节向量、非法值与多余字节、结构化错误、任务形状的命令描述和有方向的 Schema 兼容性。按固定版本 Keel 的描述符规则，新增可选记录字段兼容，新增必填字段和删除字段不兼容。描述符不是命令实现、完整业务校验、协议协商或安全边界。不同运行时还必须独立验证兼容和传输行为。未涉及 Glaze/Rivet 安装、网络监听、原生界面、更新签名和生产部署。

具体字节格式以 [上游规范](https://github.com/turlamai-labs/keel/blob/9020441f3322d31165e4b85b54c31844f8dd3f1b/docs/contract-v1.md) 为准，本书不另行维护一份可能失效的协议。实际测试结果由本书对应 commit 的独立契约实验工作流记录。
