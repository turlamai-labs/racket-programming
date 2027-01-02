# 选修库实验

[English](README.md) · **简体中文**

本书原创 MIT 教学代码，将第 7、26 章连接到两个外部 Racket 包。基础书稿与 Taskbook 不依赖它们。隔离检查需要完整 Racket 9.3、Git、Bash 和网络。

| 库 | 源码修订 | info.rkt 中的包版本 |
| --- | --- | --- |
| [validate](https://github.com/turlamai-labs/validate/tree/a7540bd6d4d631e191a1fa6e502b87e94f2a8d0f) | a7540bd6d4d631e191a1fa6e502b87e94f2a8d0f | 0.1 |
| [crc](https://github.com/turlamai-labs/crc/tree/56818469b7e41625b41f1c81369e502e12ac9a0f) | 56818469b7e41625b41f1c81369e502e12ac9a0f | 0.2 |

两个上游均为 MIT 许可证；核对时均无 GitHub Release，包版本字段不等于发行标签。实验固定源码 commit，而非浮动包目录版本。在本书仓库根目录执行：

```sh
bash examples/library-labs/check.sh
```

脚本使用临时 PLTUSERHOME 安装，测试后清理；不主动修改日常用户包、真实设备或应用数据。CI 使用独立工作流，不是书站出版门禁。

- validate-lab.rkt：声明 JSON 数据形状、封闭对象、false 与缺失、多个嵌套错误路径及独立的编号唯一业务规则。不代替 Taskbook 完整数据库校验，也不是 JSON 导入功能。
- crc-lab.rkt：可读的 CRC-8/SMBUS 参考算法、标准检查值、库结果交叉比较、CRC-32 分块及端口输入。CRC 可检测许多意外变化，不提供密码学认证；真实协议还可能规定数据覆盖范围、位序和序列化方式。未验证车载硬件或协议合规性。

具体接口参阅固定版本源码和 [CRC 参数目录](https://reveng.sourceforge.io/crc-catalogue/)。实际验证状态以对应 commit 的 Actions 为准。
