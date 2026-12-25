;; Heading fragments published before the December 2026 editorial revision.
;; Removed sections fall back to the start of their original chapter.
#hash(
  (|book/appendix/chapter/6| .
   ("observable状态自己会通知"
    "view声明界面而非组装控件"
    "一个计数器看清整套循环"
    "什么时候值得上-gui-easy"
    "列表与派生状态组合出来的界面"
    "命令式-gui-的累累在哪"
    "控件回调谁的-lambda-吃几个参数"
    "验收与版本边界"))
  (|book/appendix/chapter/3| .
   ("1-不是直接的机器码默认情况"))
  (|book/part-1/chapter/1| .
   ("为什么世界分出了这么多领域"
    "先问一个最基本的问题电脑凭什么听话"
    "同一件事为什么有那么多不同的写法"
    "所以这本书会怎么带你走"
    "翻译靠的是符号和规则"))
  (|book/part-1/chapter/3| .
   ("不只是一门语言是一个语言平台"
    "它真的能跑在生产环境"
    "教学语言这个标签从哪来的"
    "这本书会带你走多远"
    "那为什么它还是最佳入门语言"))
  (|book/part-1/chapter/5| .
   ("本系列的阅读地图"))
  (|book/part-2/chapter/10| .
   ("闭包不是功能而是必然"))
  (|book/part-2/chapter/11| .
   ("宏在编译期改写代码"))
  (|book/part-2/chapter/12| .
   ("curry-的暗刃"))
  (|book/part-2/chapter/6| .
   ("从一个能装两样东西的盒子开始"
    "代码也是数据同像性的真正含义"
    "列表不是发明而是出现"
    "拍平一段嵌套的加法"
    "结构之上生长语言"
    "结构决定表达能力"
    "语法从结构里长出来"))
  (|book/part-2/chapter/7| .
   ("数12-就是-12不是-05"))
  (|book/part-2/chapter/8| .
   ("用递归处理列表"))
  (|book/part-2/chapter/9| .
   ("match-把拆解写进模式"
    "列表能装一切代价是你得记位置"
    "默认不可变不是限制是底线"))
  (|book/part-3/chapter/15| .
   ("暗刃参数没给够它一声不吭"))
  (|book/part-3/chapter/19| .
   ("按字段名拆开结构体"))
  (|book/part-3/chapter/21| .
   ("函数有名字才能调用自己"))
  (|book/part-4/chapter/23| .
   ("with-handlershandler-能拿到抛出点的续延"
    "异常背后是-escape-continuation"))
  (|book/part-4/chapter/24| .
   ("gc-管内存管不了句柄"
    "一个暗刃内存算在谁的头上"))
  (|book/part-4/chapter/26| .
   ("一条线四种刻度"))
  (|book/part-5/chapter/29| .
   ("canvas-不是退路是入口"
    "panel-只管排位置"
    "一个-hello-world-级别的需求"
    "事件点到谁就归谁"
    "大家都走了同一条路"
    "控件是原子不是积木"
    "浏览器的秘密是自绘不是-html"
    "窗口归-gui界面归-canvas"
    "视觉上一项逻辑上是三个对象"))
  (|book/part-5/chapter/30| .
   ("先问用户要做什么"
    "几条会咬人的暗刃"
    "控件是意图的外壳"
    "文字输入text-field-的单行与多行"
    "装不下的用-canvas-画"
    "触发用-button展示用-message"
    "进度该展示不是该输入"
    "选择类控件先问能不能多选"))
  (|book/part-5/chapter/31| .
   ("一切的起点是-frame"
    "从几个选项里挑一个"
    "拼成一个完整小应用"
    "控件放进面板才有排列"
    "数值的输入与显示"
    "文字的进与出"
    "留一块自己画的区域"
    "菜单与弹窗"
    "触发与勾选"))
  (|book/part-5/chapter/32| .
   ("加上状态与回调自绘按钮"
    "动起来timer-驱动刷新"
    "另一条路组合已有控件"
    "回到-canvas-这条路"
    "想控制大小min-width-与-on-size"
    "第一个自绘控件会变色的方块"
    "自定义控件的三件事"))
  (|book/part-5/chapter/33| .
   ("observable状态自己会通知"
    "view声明界面而非组装控件"
    "一个计数器看清整套循环"
    "什么时候值得上-gui-easy"
    "列表与派生状态组合出来的界面"
    "命令式-gui-的累累在哪"
    "控件回调谁的-lambda-吃几个参数"))
  (|book/part-5/chapter/34| .
   ("五件工具各管一段"
    "卡顿的根源事件循环只有一条道"
    "回到主线程queue-callback"
    "在回调里等结果yield不要忙等"
    "把耗时任务扔进新线程"
    "流式进度channel-在线程间递东西"
    "给后台任务一个独立的事件循环eventspace"))
  (|book/part-6/chapter/36| .
   ("callcc时间旅行的开关"
    "web-服务器里的会话魔法"
    "它不是-return是跳回任意时刻"
    "真生成器用-callcc-造一个-yield"))
  (|book/part-6/chapter/37| .
   ("真正的协程thread-加-channel"))
  (|book/part-6/chapter/38| .
   ("lang-是-module-的简写"))
  (|book/part-6/chapter/40| .
   ("该懒的时候才懒"
    "默认是急的"))
  (|book/part-6/chapter/41| .
   ("代码即数据解析器是免费的"))
  (|book/part-6/chapter/42| .
   ("一门语言的三层结构"
    "内部-dsl-和外部-dsl差在哪"
    "真实的-lang-都是怎么造的"
    "第一步一个最简单的自定义语言"
    "第三步换掉-reader造真正不一样的语言"
    "第二步语言声明文件"))
  (|book/part-7/chapter/53| .
   ("七racket-web-server-的哲学优势"))
  (|book/part-7/chapter/55| .
   ("1-蓝图系统秒速启动项目"
    "2-交互式控制台开发效率倍增器"
    "3-类型安全的配置系统"
    "koyo-是什么"
    "为什么选择-koyo"
    "开发工作流一览"
    "开箱即用的功能清单"
    "总结"
    "核心架构组件化设计"
    "给-racket-新手的建议"))
  (|book/part-7/chapter/58| .
   ("8-常见坑与调试建议"))
  (|book/part-7/chapter/60| .
   ("克隆仓库"
    "安装依赖项"
    "总结"
    "构建可执行文件"
    "构建和运行概览"
    "生成安装程序仅-windows"
    "设置包目录"
    "运行应用程序"))
)
