# Agent guide

## Commercial authorization decision

Decision `2026-10-auth-1`: this remains a free content/community project. Do not add Permit commercial credentials, Commerce checkout, licensing accounts or a content paywall. Preserve source attribution, existing licenses and reader recovery/correction paths. Read the [portfolio authorization map](https://github.com/turlamai-labs/turlamai.github.io/blob/master/PORTFOLIO.md#authorization-integration-map) at each new slice and record the source/policy SHAs actually read; an updated file is not an acknowledgement by an already running agent.

## Required policy discovery at each slice

Before starting the next bounded slice, refresh remote state safely and re-read
this root AGENTS file, the repository's canonical implementation handoff, and
the current [family delivery standard](https://github.com/turlamai-labs/turlamai.github.io/blob/master/docs/PRODUCT-STANDARD.md),
[documentation language policy](https://github.com/turlamai-labs/turlamai.github.io/blob/master/docs/DOCUMENTATION-LANGUAGES.md)
and [portfolio decisions](https://github.com/turlamai-labs/turlamai.github.io/blob/master/PORTFOLIO.md).
Follow the corresponding Chinese links when preferred; both public user paths
must express the same promises. Product-specific plans and technical protocol
owners remain in their owning repositories.

Record the repository starting SHA and the central-policy commit/revision
actually read in the PR or handoff. A link's presence is not an acknowledgement
that an agent has read it. Existing conversations and stale checkouts do not
receive policy updates automatically: refresh these inputs at slice boundaries.
Preserve other agents' dirty worktrees; use an isolated checkout when needed,
without stashing, resetting or overwriting their work. Missing/offline policy
inputs must be reported as unverified, not silently claimed current.



## 产品交付与下一步（2026-10-23）

- 家族[交付标准](https://github.com/turlamai-labs/turlamai.github.io/blob/master/docs/PRODUCT-STANDARD.md)与[组合策略](https://github.com/turlamai-labs/turlamai.github.io/blob/master/PORTFOLIO.md)是共用政策；本仓具体行为以 `README.md` 为准，不复制五库依赖图。
- 当前执行入口：[产品审查 issue](https://github.com/turlamai-labs/racket-programming/issues/8)。保持免费内容维护：先复现指定 Racket 版本的书站构建、可执行示例、导航与勘误流程；不引入桌面产品交付要求。
- 开工先检查干净工作树与远端，以 fast-forward-only 更新并记录 SHA；共享文件一次一个写入者，保留其他 checkout 的未提交工作。
- 每次只完成一个可验收切片，记录 owned files、依赖 pin、命令/平台/产物证据和回滚。已实现、已发布、实机验收分别陈述；不修改 requirements 或复用旧证据来制造通过。

## 设计流程（原型先行）

所有 UI 开发与界面改造一律先原型后代码：brief → `design/DESIGN.md`
视觉契约 → HTML 原型 → 按 HIG 基准评审通过才开工；改界面先改原型再改
代码。契约与原型放本仓 `design/`（尚未建立时随首个 UI 切片建立），
实物截图验收后才能作为对外宣传素材。

## 出版定位与编辑纪律（2026-12-10，作者确认）

本项目是面向正式出版的中文技术图书，不是课程平台、博客合集、知识门户或软件产品官网。线上阅读是出版形式之一；最高目标是专业技术出版社可审阅的完整书稿，而非页面功能数量。出版准备不等于已经通过出版社审校、获得 ISBN 或具备纸书发行资格。

- 全书只有一套权威目录，保持现有分部、章名、编号、前言/序章及附录顺序；未经作者批准不重新组织全书，不建立平行知识分类、专题入口或产品索引。阅读建议可留在导读或附录。
- 首页仅突出书名、副标题、作者、简短内容简介和正式目录；搜索、续读、主题、勘误属于辅助阅读功能。禁止营销卡片、指标、重复导航和无阅读价值的装饰。成熟的 Folio 样式默认不动。
- 正文应是连贯的技术论述：准确界定问题，交代必要前提，解释机制、设计取舍和适用边界，再以恰当实例验证。不要机械套用栏目、堆砌术语、口号或夸张比喻；不以增加字数或重写次数作为质量指标。
- 核心术语首次出现时准确释义，后文统一；核对公式、单位、图表、代码、跨章引用和参考来源。案例以教学必要性为准，作者参与的项目与其他方案使用同样的证据标准，不做产品推广。区分示意代码、可运行代码与实机验证。
- 插图应服务于论证，图题、编号、标注、代码排版和中文标点一致；正文结构保持适合未来纸书、PDF、EPUB 排版，不依赖折叠交互才能理解。未实际制作及验收的格式不声称已支持。
- 改稿采取最小必要修改，保留成熟段落和作者叙述风格。发现事实冲突、重要结构变更、书名或署名调整、作者私人经历、版权/授权疑问时记录待作者确认，不擅自定稿。

### 出版验收

按书稿版本记录逐章技术审校、文字审校与术语一致性；核查完整目录、编号、交叉引用、插图来源及版权、代码示例的运行范围；检查真实生成书页的窄屏/桌面、浅深主题、搜索、前后章导航及勘误入口。区分已检查、失败、未检查、不适用；自动构建通过仅证明其覆盖的检查，不等于已完成出版审校。

后续优先校对真实问题，不增加无必要的功能、内容或页面；已有良好结构和设计不因统一而重做。具体修订以书稿内容为中心，内部审校计划不展示给读者。

### 本书专用约束

保持七卷、60 章、前言与六篇附录的单一目录；依据 [书稿修订路线](meta/book-outline.md) 和 [验收文档](docs/CONTENT-ACCEPTANCE.md) 做增量审校。尤其检查基础概念与工程实践之间的前置知识、Racket 版本、标准库与可选框架的边界，不将自研库或 Taskly 案例变成宣传。
