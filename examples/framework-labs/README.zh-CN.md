# 框架版本参考与 Loom 选修验收

[English](README.md) · **简体中文**

本书框架章节引用下列已经核对的源码修订，不承诺浮动包目录或当前发行版的行为。

| 章节 | 上游源码修订 | 包元数据 / 成熟度 |
| --- | --- | --- |
| 30–31 | [Glaze](https://github.com/turlamai-labs/glaze/tree/47bd2f09f5e21a1e9cfb34572f4d897f5a142944) | 0.20；原生 WebView，0.x 默认 HTTP 或显式 native GLZ1 |
| 32–33 | [Rivet](https://github.com/turlamai-labs/rivet/tree/1e36e554b64b8881483ed3e4a80405f49cae543c) | 0.17；平台原生桌面界面与 RVT1 |
| 55 | [Loom](https://github.com/turlamai-labs/loom/tree/bbbc65f226b8ece372adef06ca0d4e9645f01659) | 0.0.2 开发预览；不是 v0.0.1 标签 |
| 49 | [Waybill](https://github.com/turlamai-labs/waybill/tree/3159ef849e3b8150a51e8aa009c6b849196afcda) | 0.1；源码能力，消费框架迁移尚未验收 |
| 60 | [Taskly](https://github.com/turlamai-labs/taskly/tree/aff041fe905ed8e7eb99f2acb442e95522e08e2c) | 开发预览，该修订源码可见 BUSL-1.1 |

该 Taskly 修订的 CI 固定 Rivet `0db8b76396f70dde6d0a9c7935a0bd91d8c066f3` 和 Glaze `f50e9fc133b1c4e08b56e5f9661e7d6672dbcfa6`，不能用各框架单独章节的版本替换。直接源码 pin 不等于完整传递依赖锁。Glaze/Rivet/Waybill/Loom 是独立项目，Taskbook 不依赖这些框架。

在 Linux 环境安装完整 Racket 9.3、Git、Bash、curl、Python 3、上游系统依赖（Ubuntu 包含 libargon2-1），并确保网络可用，从书籍仓库根目录执行：

```sh
bash examples/framework-labs/check-loom.sh
```

脚本使用临时源码目录和 PLTUSERHOME，执行 Loom 主模块测试及 Taskboard 在回环端口 18880 的真实 HTTP smoke。请使用空闲端口与隔离环境。上游 smoke 使用临时数据库，覆盖 CSRF 拒绝、新增、转义、完成、删除和方法拒绝，结束后清理。它不验证公网部署、浏览器 UI、生产负载或重启恢复。实际结果由独立 CI 记录。该检查不证明 Glaze/Rivet 原生窗口、Taskly 构建或 Waybill 实际产品升级已经通过。
