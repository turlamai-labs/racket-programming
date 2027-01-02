# Racket 编程入门

《Racket 编程入门——从零基础到独立开发应用》——一本关于 Racket 编程语言的在线书籍。从计算的第一性原理出发，经函数式与命令式编程、面向对象的 GUI、用宏和 `#lang` 做语言设计，一路走到工程化与上线实战。使用 Racket 与 Pollen 出版。

![MDX](https://img.shields.io/badge/MDX-1B1C1D?logo=mdx&logoColor=white) [![License](https://img.shields.io/badge/license-CC%20BY--NC--SA%204.0-blue)](LICENSE)

[English](README.md) · **中文** · 🌐 [racket.jrtx.site](https://racket.jrtx.site)

## 阅读入口

[开始阅读《Racket 编程入门》](https://racket.jrtx.site/) · [阅读、隐私与更正](docs/READING.zh-CN.md)

本书免费，无需账号。章节属于教学材料，不保证所有示例在每个 Racket 版本、系统或硬件上都可运行。记录实际环境，并将错误与章节前提核对。

[Taskbook 配套工程](examples/taskbook/README.zh-CN.md) 对应第 59 章：包含 CLI、SQLite、本地 HTTP API 和桌面窗口的独立教学项目，拥有自己的测试与数据格式，不依赖 Taskly。另见[第 5 章学习路线](https://racket.jrtx.site/book/part-1/chapter/5/)和[内容验收指南](docs/CONTENT-ACCEPTANCE.md)，了解验证环境及边界。

## 全书结构

全书七卷（60 章）及附录（6 篇）。按章节顺序阅读，亦可参考第 5 章的阅读建议。

### 起点：编程与计算的本质

回答"编程是什么、计算是什么、Racket 值不值得学"。全书的地基——零基础读者从这里建立直觉，有经验读者从这里对齐认知。

| 章 | 标题 |
|----|------|
| 1 | 写几行文字，电脑就会动 |
| 2 | 两种回答——图灵机与λ演算 |
| 3 | Racket 不只是一门教学语言 |
| 4 | 装好 Racket，认出 DrRacket 的两扇窗 |
| 5 | 导读——为什么学、怎么读 |

### 基础：用 Racket 写点什么

回答"用 Racket 写点什么，最少要知道什么"。从括号的含义到数据、列表、结构体、函数，建立 Racket 代码的基本形状。

| 章 | 标题 |
|----|------|
| 6 | 括号不是负担——Racket 的结构之美 |
| 7 | Racket 的数据——原子与复合 |
| 8 | 列表——Racket 的主力数据结构 |
| 9 | 结构体——给数据一个明确的形状 |
| 10 | 函数与闭包——Racket 里动作如何成为值 |
| 11 | 符号表达式——Lisp 元编程的根基 |
| 12 | 从嵌套到管道——Racket 函数组合的两种方向 |
| 13 | 告别循环——map、filter 与 fold 的列表处理 |

### 函数式：不动状态的计算

回答"不动用状态，怎么完成计算"。从高阶函数、递归到 λ 演算、Y-Combinator、迷你解释器——Racket 的核心范式。

| 章 | 标题 |
|----|------|
| 14 | 递归——Racket 处理列表与树的方式 |
| 15 | 柯里化——把多参数函数拆成一串小函数 |
| 16 | 三种局部绑定——let 的并行、顺序与递归 |
| 17 | let-values——一次接收函数的多个返回值 |
| 18 | case-lambda——按参数个数分派一个函数 |
| 19 | 模式匹配——用形状拆解数据 |
| 20 | Lambda 演算——用函数表达一切计算 |
| 21 | Y-Combinator——递归从哪里来 |
| 22 | 写一个迷你解释器——递归遍历语法树 |

### 命令式与状态

回答"状态随时间怎么改变"。异常、资源管理（Custodian）、状态机实战，最后用枢纽章把命令式、GUI、Web 串成一条线。

| 章 | 标题 |
|----|------|
| 23 | 异常处理——把错误当控制流 |
| 24 | Custodian——Racket 资源的生命周期管家 |
| 25 | 红绿灯状态机——状态、转移与驱动 |
| 26 | 从状态到世界——为什么会有命令式、GUI、Web |

### 对象与界面

回答"对象怎么组织、界面怎么搭"。从 class 与第一个 GUI，到 Glaze、Rivet 实战及并发、测试与发布。

| 章 | 标题 |
|----|------|
| 27 | 面向对象——Racket 的 class 与对象 |
| 28 | 第一个 GUI——窗口、按钮与点击计数器 |
| 29 | 从控件到应用——理解现代 GUI 的三条路线 |
| 30 | Glaze——从零开发第一个桌面应用 |
| 31 | Glaze——任务列表、界面布局与应用状态 |
| 32 | Rivet——从 Racket 业务逻辑到平台原生窗口 |
| 33 | Rivet——共享业务逻辑与平台原生界面 |
| 34 | GUI 并发、测试与发布——让应用稳定运行 |

### 语言设计与计算模型

回答"语言本身是怎么造出来的"。宏、延续、generator、模块机制、惰性求值、DSL，最后亲手造一门 #lang 语言。

| 章 | 标题 |
|----|------|
| 35 | 宏——让 Racket 语言自己长出来的方式 |
| 36 | 延续——Racket 里的时间旅行 |
| 37 | generator——用延续造出来的迭代器 |
| 38 | 语言声明与 require——Racket 的模块机制 |
| 39 | include——源码级引入，不是模块 |
| 40 | 惰性求值——按需才算 |
| 41 | 造一个 DSL——Racket 让你设计自己的语言 |
| 42 | 写你自己的 lang——从内部 DSL 到一门独立语言 |

### 走向生产：工程化与实战

回答"读完这本书，我能用 Racket 做什么"。工具链、打包分发、数据库、Web 实战、以及 Taskly 综合工程案例。

| 章 | 标题 |
|----|------|
| 43 | 打印函数——给人看还是给程序读 |
| 44 | 三种执行方式——同一份代码为何表现不同 |
| 45 | REPL——边想边跑的开发方式 |
| 46 | 读懂 Racket 官方文档——Guide、Reference 与 contract |
| 47 | raco——Racket 工程体系的控制中心 |
| 48 | 发布一个 Racket 包——从零走完官方流程 |
| 49 | 打包分发——从可执行文件到三平台安装包 |
| 50 | 结构化编辑——让 DrRacket 替你管括号 |
| 51 | 编码规范——别把 Lisp 写成只写语言 |
| 52 | 数据库是什么——从 Excel 到 SQL |
| 53 | 从零开始用 Racket 写一个 Web Server |
| 54 | 深入理解 Racket Web Server 的工作方式 |
| 55 | Loom——从零开发第一个 Web 应用 |
| 56 | 稳定上线——给 Racket Web 程序配好 Nginx |
| 57 | xexpr——HTML 是数据，不是字符串 |
| 58 | FFI——当 Racket 需要调用 C |
| 59 | 一个 Racket 程序员的工具箱 |
| 60 | Taskly——从源码到完整桌面产品 |

### 附录

嵌入式运行时、Racket 编译与语言实现，以及标准控件、Canvas 和独立于框架的应用状态设计。

| 篇 | 标题 |
|----|------|
| 1 | 把 Racket 嵌进原生应用——嵌入式运行时的通用模式 |
| 2 | Racket 编译完全指南 |
| 3 | Racket 语言实现剖析 |
| 4 | Racket GUI 标准控件与选型 |
| 5 | 自定义控件与 Canvas |
| 6 | 应用状态、事件与派生视图 |

## 读者反馈

章节页有反馈入口：反馈整章或选中的原文，会打开预填的公开 GitHub Issue 草稿，不会自动提交。打开链接前和提交前都请检查内容；选中文字包含在目标 URL 中。当前阅读器不会自动打标签。也可主动选择[章节反馈表单](https://github.com/turlamai-labs/racket-programming/issues/new?template=page-feedback.yml)，填写环境信息并使用 `book-feedback` 标签。请注明章节 URL、实际 Racket 版本、系统及架构，以及已知的书稿修订。隐私和恢复说明见[阅读指南](docs/READING.zh-CN.md)。

## 技术栈

- Racket 与 Pollen 静态出版
- Markdown/MDX 原稿、共享 CSS 和轻量浏览器 JavaScript
- GitHub Pages 托管

## 快速开始

使用 Racket 9.3 完整发行版。按[构建指南](pollen-pilot/README.md)安装固定版本的 Folio，然后在书籍仓运行：

```sh
bash scripts/check-book
raco folio build
raco folio check
python3 -m http.server 8765 --directory dist
```


要从干净的 Git 提交复现源码检查、两次独立构建及出版验证，可执行 `bash scripts/reproduce-book.sh`。满足[环境要求](pollen-pilot/README.md)后加 `--browser` 可运行固定版本 Chromium 阅读器检查。脚本不会发布书站或覆盖 `dist/`。

## 项目结构

- `content/`：原始书稿
- `pollen-pilot/`：书籍路由、原稿适配和书籍专用检查
- `public/`：静态资源
- `scripts/`、`tests/`：内容和示例检查
- `design/`：书籍设计契约与实际预览指南

## 新增 / 编辑章节

章节放在 `content/<part-id>/` 下。Racket 出版转换阶段扫描源目录并重新生成章节索引。

1. 在 `content/part-N/`（或 `content/appendix/`）下新建或编辑 `.mdx` 文件
2. 第 1 行 `# 标题` 作为章节标题
3. 第一个 blockquote 行 `> 摘要` 作为章节描述
4. 文件名的数字前缀决定在所在 part 内的排序

## 许可证

正文采用 [CC BY-NC-SA 4.0](LICENSE) 许可；代码示例同时适用 [MIT License](LICENSE-CODE)。
