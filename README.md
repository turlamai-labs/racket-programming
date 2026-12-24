# Racket Programming

**《Racket 编程入门——从零基础到独立开发应用》** — an online book about the Racket programming language, written in Chinese. It runs from the first principles of computation, through functional and imperative programming, object-oriented GUIs and language design with macros and `#lang`, all the way to shipping real applications. Published with Racket and Pollen.

![MDX](https://img.shields.io/badge/MDX-1B1C1D?logo=mdx&logoColor=white) [![License](https://img.shields.io/badge/license-CC%20BY--NC--SA%204.0-blue)](LICENSE)

**English** · [中文](README.zh-CN.md) · 🌐 [racket.jrtx.site](https://racket.jrtx.site)

## Read first

[Start learning with Racket Programming](https://racket.jrtx.site/) · [Reading, privacy and corrections](docs/READING.md)

The book is free and needs no account. Chapters are educational material, not a promise that every example works on every Racket version, OS or hardware. Record your actual environment and compare errors with the chapter’s assumptions.

The [Taskbook companion project](examples/taskbook/README.md) accompanies chapter 59: a standalone teaching project with a CLI, SQLite, a local HTTP API and a desktop window, with its own tests and data format, independent of Taskly. See [chapter 5's learning routes](https://racket.jrtx.site/book/part-1/chapter/5/) and the [content acceptance guide](docs/CONTENT-ACCEPTANCE.md) for the tested environment and verification boundaries.

## Book Structure

Seven volumes (60 chapters), followed by an appendix (6 articles). Read in chapter order or consult the reading suggestions in chapter 5.

### Part 1: 起点：编程与计算的本质 (Foundations)

| Chapter | Title |
|---------|-------|
| 1 | 写几行文字，电脑就会动 |
| 2 | 两种回答——图灵机与λ演算 |
| 3 | Racket 不只是一门教学语言 |
| 4 | 装好 Racket，认出 DrRacket 的两扇窗 |
| 5 | 导读——为什么学、怎么读 |

### Part 2: 基础：用 Racket 写点什么 (Basics)

| Chapter | Title |
|---------|-------|
| 6 | 括号不是负担——Racket 的结构之美 |
| 7 | Racket 的数据——原子与复合 |
| 8 | 列表——Racket 的主力数据结构 |
| 9 | 结构体——给数据一个明确的形状 |
| 10 | 函数与闭包——Racket 里动作如何成为值 |
| 11 | 符号表达式——Lisp 元编程的根基 |
| 12 | 从嵌套到管道——Racket 函数组合的两种方向 |
| 13 | 告别循环——map、filter 与 fold 的列表处理 |

### Part 3: 函数式：不动状态的计算 (Functional)

| Chapter | Title |
|---------|-------|
| 14 | 递归——Racket 处理列表与树的方式 |
| 15 | 柯里化——把多参数函数拆成一串小函数 |
| 16 | 三种局部绑定——let 的并行、顺序与递归 |
| 17 | let-values——一次接收函数的多个返回值 |
| 18 | case-lambda——按参数个数分派一个函数 |
| 19 | 模式匹配——用形状拆解数据 |
| 20 | Lambda 演算——用函数表达一切计算 |
| 21 | Y-Combinator——递归从哪里来 |
| 22 | 写一个迷你解释器——递归遍历语法树 |

### Part 4: 命令式与状态 (State)

| Chapter | Title |
|---------|-------|
| 23 | 异常处理——把错误当控制流 |
| 24 | Custodian——Racket 资源的生命周期管家 |
| 25 | 红绿灯状态机——状态、转移与驱动 |
| 26 | 从状态到世界——为什么会有命令式、GUI、Web |

### Part 5: 对象与界面 (Objects & GUI)

| Chapter | Title |
|---------|-------|
| 27 | 面向对象——Racket 的 class 与对象 |
| 28 | 第一个 GUI——窗口、按钮与点击计数器 |
| 29 | 从控件到应用——理解现代 GUI 的三条路线 |
| 30 | Glaze——从零开发第一个桌面应用 |
| 31 | Glaze——任务列表、界面布局与应用状态 |
| 32 | Rivet——从 Racket 业务逻辑到平台原生窗口 |
| 33 | Rivet——共享业务逻辑与平台原生界面 |
| 34 | GUI 并发、测试与发布——让应用稳定运行 |

### Part 6: 语言设计与计算模型 (Language Design)

| Chapter | Title |
|---------|-------|
| 35 | 宏——让 Racket 语言自己长出来的方式 |
| 36 | 延续——Racket 里的时间旅行 |
| 37 | generator——用延续造出来的迭代器 |
| 38 | 语言声明与 require——Racket 的模块机制 |
| 39 | include——源码级引入，不是模块 |
| 40 | 惰性求值——按需才算 |
| 41 | 造一个 DSL——Racket 让你设计自己的语言 |
| 42 | 写你自己的 lang——从内部 DSL 到一门独立语言 |

### Part 7: 走向生产：工程化与实战 (Production)

| Chapter | Title |
|---------|-------|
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

### Appendix (附录)

Embedding Racket, compiling Racket from source, language implementation, standard GUI controls, custom canvas drawing, and framework-independent application state.

| # | Title |
|---|-------|
| 1 | 把 Racket 嵌进原生应用——嵌入式运行时的通用模式 |
| 2 | Racket 编译完全指南 |
| 3 | Racket 语言实现剖析 |
| 4 | Racket GUI 标准控件与选型 |
| 5 | 自定义控件与 Canvas |
| 6 | 应用状态、事件与派生视图 |

## Reader Feedback

Chapter pages have a feedback box: a chapter or selected passage opens a prefilled public GitHub issue draft, not an automatically submitted report. Review the text before opening the link and before submitting; the selection is included in the destination URL. The current reader does not automatically apply a label. Alternatively, choose the [chapter feedback form](https://github.com/turlamai-labs/racket-programming/issues/new?template=page-feedback.yml), which requests the environment and applies `book-feedback`. Include the chapter URL, actual Racket version, OS/architecture and book revision if known. See [reader guidance](docs/READING.md) for privacy and recovery.

## Tech Stack

- Racket and Pollen for static publishing
- Markdown/MDX source, shared CSS and lightweight browser JavaScript
- GitHub Pages hosting

## Quick Start

Use full Racket 9.3. Install the pinned Folio revision from the [build guide](pollen-pilot/README.md), then run from this repository:

```sh
bash scripts/check-book
raco folio build
raco folio check
python3 -m http.server 8765 --directory dist
```


For a clean-commit reproduction of the source checks, two independent builds and publication verification, run `bash scripts/reproduce-book.sh`. Add `--browser` for the pinned Chromium checks after meeting the [prerequisites](pollen-pilot/README.md). This does not publish the book or overwrite `dist/`.

## Project Structure

- `content/`: original book chapters
- `pollen-pilot/`: book routes, source adaptation and editorial checks
- `public/`: static assets
- `scripts/`, `tests/`: content and example checks
- `design/`: book design contract and live preview instructions


## Adding / Editing a Chapter

Chapters live under `content/<part-id>/`. The Racket staging step scans the source directories and regenerates the chapter index.

1. Create or edit a `.mdx` file under `content/part-N/` (or `content/appendix/`)
2. The first line `# Title` becomes the chapter title
3. The first blockquote line `> Summary` becomes the chapter description
4. The filename's numeric prefix controls ordering within the part

## License

Book text is licensed under [CC BY-NC-SA 4.0](LICENSE); code samples are
additionally available under the [MIT License](LICENSE-CODE).
