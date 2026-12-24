#import "/i18n-scope.typ": babel, note
#import "/components/index.typ": docs-chapter, docs-table, short-or-long

#show: docs-chapter.with(
  title: babel(
    en: "Syntax",
    zh-status: "proofread",
    zh: "语法",
  ),
  route: "/reference/syntax",
  description: babel(
    en: "A compact reference for Typst's syntax. Learn more about the language within markup, math, and code mode.",
    zh-status: "proofread",
    zh: "Typst语法的简明参考索引。了解标记、数学、脚本三种模式的语言特性。",
  ),
)

#babel(
  en: [
    Typst is a markup language. This means that you can use simple syntax to accomplish common layout tasks. The lightweight markup syntax is complemented by set and show rules, which let you style your document easily and automatically. All this is backed by a tightly integrated scripting language with built-in and user-defined functions.
  ],
  zh-status: "proofread",
  zh: [
    Typst是一种标记语言，可用简单轻量的语法实现常见排版任务。标记语法再辅以set规则和show规则，就能轻松自动地设置文档样式。标记与样式又紧密集成了一种脚本语言，脚本内置了许多函数，也支持自己定义函数。
  ],
)

= #babel(en: [Modes], zh-status: "proofread", zh: [模式]) <modes>
#babel(
  en: [
    Typst has three syntactical modes: Markup, math, and code. Markup mode is the default in a Typst document, math mode lets you write mathematical formulas, and code mode lets you use Typst's scripting features.

    You can switch to a specific mode at any point by referring to the following table:
  ],
  zh-status: "proofread",
  zh: [
    Typst有三种语法模式：标记、数学、脚本。标记模式是Typst文档默认，数学模式用于书写数学公式，脚本模式用于使用编程功能。

    您可随时切换模式，参考下表：
  ],
)

#docs-table(
  table.header(
    babel(en: [New mode], zh-status: "proofread", zh: [切换后的模式]),
    babel(en: [Syntax], zh-status: "proofread", zh: [语法]),
    babel(en: [Example], zh-status: "proofread", zh: [示例]),
  ),

  babel(en: [Code], zh-status: "proofread", zh: [脚本]),
  babel(en: [Prefix the code with `#`], zh-status: "proofread", zh: [在脚本前加`#`]),
  [`[Number: #(1 + 2)]`],

  babel(en: [Math], zh-status: "proofread", zh: [数学]),
  babel(en: [Surround equation with `[$..$]`], zh-status: "proofread", zh: [将公式用 `[$..$]` 括住]),
  [`[$-x$ is the opposite of $x$]`],

  babel(en: [Markup], zh-status: "proofread", zh: [标记]),
  babel(en: [Surround markup with `[[..]]`], zh-status: "proofread", zh: [将标记用 `[[..]]` 括住]),
  [`{let name = [*Typst!*]}`],
)

#babel(
  en: [
    Once you have entered code mode with `#`, you don't need to use further hashes unless you switched back to markup or math mode in between.
  ],
  zh-status: "proofread",
  zh: [
    一旦用`#`进入脚本模式，就不用再重复加`#`了，除非又换回标记模式或数学模式。
  ],
)

= #babel(en: [Markup], zh-status: "proofread", zh: [标记模式]) <markup>
#babel(
  en: [
    Typst provides built-in markup for the most common document elements. Most of the syntax elements are just shortcuts for a corresponding function. The table below lists all markup that is available and links to the  best place to learn more about their syntax and usage.
  ],
  zh-status: "proofread",
  zh: [
    Typst为常用文档元素内置了语法标记。这些标记大多只是相应元素函数的快捷写法。下表列出了可用的所有标记，并链接了介绍相应用法的文档。
  ],
)

#let i18n--table-header = table.header(
  babel(en: [Name], zh-status: "proofread", zh: [名称]),
  babel(en: [Example], zh-status: "proofread", zh: [示例]),
  babel(en: [See], zh-status: "proofread", zh: [详情链接]),
)

#let i18n--see = (
  below: babel(en: [Below], zh-status: "proofread", zh: [见下]),
  styling: babel(en: [Styling], zh-status: "proofread", zh: [样式]),
  scripting: babel(en: [Scripting], zh-status: "proofread", zh: [脚本]),
  "context": [@reference:context[#babel(en: [Context], zh-status: "proofread", zh: [上下文])]],
  math: [@math[#babel(en: [Math], zh-status: "proofread", zh: [数学])]],
  symbols: babel(en: [Symbols], zh-status: "proofread", zh: [符号]),
)

#docs-table(
  i18n--table-header,

  babel(en: [Paragraph break], zh-status: "need proofread", zh: [段落中断]),
  babel(en: [Blank line], zh-status: "proofread", zh: [空行]),
  [@parbreak],

  babel(en: [Strong emphasis], zh-status: "need proofread", zh: [着重强调]),
  [`[*strong*]`],
  [@strong],

  babel(en: [Emphasis], zh-status: "need proofread", zh: [强调]),
  [`[_emphasis_]`],
  [@emph],

  babel(en: [Raw text], zh-status: "proofread", zh: [代码段]),
  [``` [`print(1)`]```],
  [@raw],

  babel(en: [Link], zh-status: "proofread", zh: [链接]),
  [`[https://typst.app/]`],
  [@link],

  babel(en: [Label], zh-status: "proofread", zh: [标签]),
  [`[<intro>]`],
  [@label],

  babel(en: [Reference], zh-status: "proofread", zh: [交叉引用]),
  [`[@intro]`],
  [@ref],

  babel(en: [Heading], zh-status: "proofread", zh: [章节标题]),
  [`[= Heading]`],
  [@heading],

  babel(en: [Bullet list], zh-status: "proofread", zh: [项目符号列表]),
  [`[- item]`],
  [@list],

  babel(en: [Numbered list], zh-status: "proofread", zh: [编号列表]),
  [`[+ item]`],
  [@enum],

  babel(en: [Term list], zh-status: "proofread", zh: [术语列表]),
  [`[/ Term: description]`],
  [@terms],

  babel(en: [Math], zh-status: "proofread", zh: [数学公式]),
  [`[$x^2$]`],
  i18n--see.math,

  babel(en: [Line break], zh-status: "need proofread", zh: [行中断]),
  [`[\]`],
  [@linebreak],

  babel(en: [Smart quote], zh-status: "proofread", zh: [智能引号]),
  [`['single' or "double"]`],
  [@smartquote],

  babel(en: [Symbol shorthand], zh-status: "need proofread", zh: [快捷符号]),
  [`[~]`, `[---]`],
  [@reference:symbols:shorthands[#i18n--see.symbols]],

  babel(en: [Code expression], zh-status: "proofread", zh: [脚本表达式]),
  [`[#rect(width: 1cm)]`],
  [@reference:scripting:expressions[#i18n--see.scripting]],

  babel(en: [Character escape], zh-status: "proofread", zh: [转义字符]),
  [`[Tweet at us \#ad]`],
  [@reference:syntax:escapes[#i18n--see.below]],

  babel(en: [Comment], zh-status: "proofread", zh: [注释]),
  [`[/* block */]`, `[// line]`],
  [@reference:syntax:comments[#i18n--see.below]],
)

= #babel(en: short-or-long[Math][Math mode], zh-status: "proofread", zh: [数学模式])  <math>
#babel(
  en: [
    Math mode is a special markup mode that is used to typeset mathematical formulas. It is entered by wrapping an equation in `[$]` characters. This works both in markup and code. The equation will be typeset into its own block if it starts and ends with at least one space (e.g. `[$ x^2 $]`). Inline math can be produced by omitting the whitespace (e.g. `[$x^2$]`). An overview over the syntax specific to math mode follows:
  ],
  zh-status: "proofread",
  zh: [
    数学模式是专用于排版数学公式的语法模式。将公式用`[$]`符号括住，即可进入数学模式。这在标记模式和脚本模式都适用。公式如果首尾都至少有一个空格（例如 `[$ x^2 $]`），就会独占整行，排成独行公式；如果首尾没有空格（例如 `[$x^2$]`），就会与周围文本共占一行，排成行内公式。下面概述数学模式特有的语法：
    // 原文“special markup mode”容易引发误解，没照译。
  ],
)

#docs-table(
  i18n--table-header,

  babel(en: [Inline math], zh-status: "proofread", zh: [行内公式]),
  [`[$x^2$]`],
  i18n--see.math,

  babel(en: [Block-level math], zh-status: "proofread", zh: [独行公式]),
  [`[$ x^2 $]`],
  i18n--see.math,

  babel(en: [Bottom attachment], zh-status: "proofread", zh: [下标]),
  [`[$x_1$]`],
  [@math:attach[`attach`]],

  babel(en: [Top attachment], zh-status: "proofread", zh: [上标]),
  [`[$x^2$]`],
  [@math:attach[`attach`]],

  babel(en: [Fraction], zh-status: "proofread", zh: [分数]),
  [`[$1 + (a+b)/5$]`],
  [@math.frac[`frac`]],

  babel(en: [Line break], zh-status: "need proofread", zh: [行中断]),
  [`[$x \ y$]`],
  [@linebreak],

  babel(en: [Alignment point], zh-status: "need proofread", zh: [对齐点]),
  [`[$x &= 2 \ &= 3$]`],
  i18n--see.math,

  babel(en: [Variable access], zh-status: "proofread", zh: [获取变量]),
  [`[$#x$, $pi$]`],
  i18n--see.math,

  babel(en: [Field access], zh-status: "proofread", zh: [获取字段]),
  [`[$arrow.r.long$]`],
  [@reference:scripting:fields[#i18n--see.scripting]],

  babel(en: [Implied multiplication], zh-status: "proofread", zh: [隐式表达的乘积]),
  [`[$x y$]`],
  i18n--see.math,

  babel(en: [Symbol shorthand], zh-status: "need proofread", zh: [快捷符号]),
  [`[$->$]`, `[$!=$]`],
  [@reference:symbols:shorthands[#i18n--see.symbols]],

  babel(en: [Text/string in math], zh-status: "need proofread", zh: [数学公式内字符串]),
  [`[$a "is natural"$]`],
  i18n--see.math,

  babel(en: [Math function call], zh-status: "need proofread", zh: [数学函数调用]),
  [`[$floor(x)$]`],
  i18n--see.math,

  babel(en: [Code expression], zh-status: "proofread", zh: [脚本表达式]),
  [`[$#rect(width: 1cm)$]`],
  [@reference:scripting:expressions[#i18n--see.scripting]],

  babel(en: [Character escape], zh-status: "proofread", zh: [转义字符]),
  [`[$x\^2$]`],
  [@reference:syntax:escapes[#i18n--see.below]],

  babel(en: [Comment], zh-status: "proofread", zh: [注释]),
  [`[$/* comment */$]`],
  [@reference:syntax:comments[#i18n--see.below]],
)

= #babel(en: short-or-long[Code][Code mode], zh-status: "proofread", zh: [脚本模式]) <code>
#babel(
  en: [
    Within code blocks and expressions, new expressions can start without a leading `#` character. Many syntactic elements are specific to expressions. Below is a table listing all syntax that is available in code mode:
  ],
  zh-status: "proofread",
  zh: [
    在脚本块和表达式中，新表达式不必再前缀`#`符号。许多语法元素只会在表达式中用到。下表列出了脚本模式可用的所有语法：
  ],
)

#docs-table(
  i18n--table-header,

  [None],
  [`{none}`],
  [@none],

  [Auto],
  [`{auto}`],
  [@auto],

  babel(en: [Boolean], zh-status: "proofread", zh: [布尔值]),
  [`{false}`, `{true}`],
  [@bool],

  babel(en: [Integer], zh-status: "proofread", zh: [整数]),
  [`{10}`, `{0xff}`],
  [@int],

  babel(en: [Floating-point number], zh-status: "proofread", zh: [浮点数]),
  [`{3.14}`, `{1e5}`],
  [@float],

  babel(en: [Length], zh-status: "proofread", zh: [长度]),
  [`{2pt}`, `{3mm}`, `{1em}`, ..],
  [@length],

  [Angle],
  [`{90deg}`, `{1rad}`],
  [@angle],

  babel(en: [Fraction], zh-status: "proofread", zh: [分数占比]),
  [`{2fr}`],
  [@fraction],

  babel(en: [Ratio], zh-status: "proofread", zh: [百分比]),
  [`{50%}`],
  [@ratio],

  babel(en: [String], zh-status: "proofread", zh: [字符串]),
  [`{"hello"}`],
  [@str],

  babel(en: [Label], zh-status: "proofread", zh: [标签]),
  [`{<intro>}`],
  [@label],

  babel(en: [Math], zh-status: "proofread", zh: [数学公式]),
  [`[$x^2$]`],
  i18n--see.math,

  babel(en: [Raw text], zh-status: "proofread", zh: [代码段]),
  [``` [`print(1)`]```],
  [@raw],

  babel(en: [Variable access], zh-status: "proofread", zh: [获取变量]),
  [`{x}`],
  [@reference:scripting:blocks[#i18n--see.scripting]],

  babel(en: [Code block], zh-status: "proofread", zh: [脚本块]),
  [`{{ let x = 1; x + 2 }}`],
  [@reference:scripting:blocks[#i18n--see.scripting]],

  babel(en: [Content block], zh-status: "proofread", zh: [内容块]),
  [`{[*Hello*]}`],
  [@reference:scripting:blocks[#i18n--see.scripting]],

  babel(en: [Parenthesized expression], zh-status: "proofread", zh: [括起来的表达式]),
  [`{(1 + 2)}`],
  [@reference:scripting:blocks[#i18n--see.scripting]],

  babel(en: [Array], zh-status: "proofread", zh: [数组]),
  [`{(1, 2, 3)}`],
  [@array[Array]],

  babel(en: [Dictionary], zh-status: "proofread", zh: [字典]),
  [`{(a: "hi", b: 2)}`],
  [@dictionary[Dictionary]],

  babel(en: [Unary operator], zh-status: "proofread", zh: [一元运算符]),
  [`{-x}`],
  [@reference:scripting:operators[#i18n--see.scripting]],

  babel(en: [Binary operator], zh-status: "proofread", zh: [二元运算符]),
  [`{x + y}`],
  [@reference:scripting:operators[#i18n--see.scripting]],

  babel(en: [Assignment], zh-status: "proofread", zh: [赋值]),
  [`{x = 1}`],
  [@reference:scripting:operators[#i18n--see.scripting]],

  babel(en: [Field access], zh-status: "proofread", zh: [获取字段]),
  [`{x.y}`],
  [@reference:scripting:fields[#i18n--see.scripting]],

  babel(en: [Method call], zh-status: "proofread", zh: [方法调用]),
  [`{x.flatten()}`],
  [@reference:scripting:methods[#i18n--see.scripting]],

  babel(en: [Function call], zh-status: "proofread", zh: [函数调用]),
  [`{min(x, y)}`],
  [@function[Function]],

  [Argument spreading],
  [`{min(..nums)}`],
  [@arguments[Arguments]],

  babel(en: [Unnamed function], zh-status: "proofread", zh: [无名函数]),
  [`{(x, y) => x + y}`],
  [@function:unnamed[Function]],

  babel(en: [Let binding], zh-status: "proofread", zh: [let绑定]),
  [`{let x = 1}`],
  [@reference:scripting:bindings[#i18n--see.scripting]],

  babel(en: [Named function], zh-status: "proofread", zh: [命名函数]),
  [`{let f(x) = 2 * x}`],
  [@function[Function]],

  babel(en: [Set rule], zh-status: "proofread", zh: [set规则]),
  [`{set text(14pt)}`],
  [@reference:styling:set-rules[#i18n--see.styling]],

  babel(en: [Set-if rule], zh-status: "proofread", zh: [set-if规则]),
  [`{set text(..) if .. }`],
  [@reference:styling:set-rules[#i18n--see.styling]],

  babel(en: [Show-set rule], zh-status: "proofread", zh: [show-set规则]),
  [`{show heading: set block(..)}`],
  [@reference:styling:show-rules[#i18n--see.styling]],

  babel(en: [Show rule with function], zh-status: "proofread", zh: [用函数转换的show规则]),
  [`{show raw: it => {..}}`],
  [@reference:styling:show-rules[#i18n--see.styling]],

  babel(en: [Show-everything rule], zh-status: "proofread", zh: [show-全部规则]),
  [`{show: template}`],
  [@reference:styling:show-rules[#i18n--see.styling]],

  babel(en: [Context expression], zh-status: "proofread", zh: [上下文表达式]),
  [`{context text.lang}`],
  i18n--see.context,

  babel(en: [Conditional], zh-status: "proofread", zh: [条件控制]),
  [`{if x == 1 {..} else {..}}`],
  [@reference:scripting:conditionals[#i18n--see.scripting]],

  babel(en: [For loop], zh-status: "proofread", zh: [for循环]),
  [`{for x in (1, 2, 3) {..}}`],
  [@reference:scripting:loops[#i18n--see.scripting]],

  babel(en: [While loop], zh-status: "proofread", zh: [while循环]),
  [`{while x < 10 {..}}`],
  [@reference:scripting:loops[#i18n--see.scripting]],

  babel(en: [Loop control flow], zh-status: "proofread", zh: [循环控制流]),
  [`{break, continue}`],
  [@reference:scripting:loops[#i18n--see.scripting]],

  babel(en: [Return from function], zh-status: "need proofread", zh: [从函数返回]),
  [`{return x}`],
  [@function[Function]],

  babel(en: [Include module], zh-status: "proofread", zh: [导入内容]),
  [`{include "bar.typ"}`],
  [@reference:scripting:modules[#i18n--see.scripting]],

  babel(en: [Import module], zh-status: "proofread", zh: [导入模块]),
  [`{import "bar.typ"}`],
  [@reference:scripting:modules[#i18n--see.scripting]],

  babel(en: [Import items from module], zh-status: "proofread", zh: [导入模块中的项目]),
  [`{import "bar.typ": a, b, c}`],
  [@reference:scripting:modules[#i18n--see.scripting]],

  babel(en: [Comment], zh-status: "proofread", zh: [注释]),
  [`{/* block */}`, `{// line}`],
  [@reference:syntax:comments[#i18n--see.below]],
)

= #babel(en: [Comments], zh-status: "proofread", zh: [注释]) <comments>
#babel(
  en: [
    Comments are ignored by Typst and will not be included in the output. This is useful to exclude old versions or to add annotations. To comment out a single line, start it with `//`:
  ],
  zh-status: "proofread",
  zh: [
    注释会被Typst忽略，不会包含在输出中。这可用于隐藏旧版文档，或者标注说明。要注释单行，请在行首加`//`：
  ],
)

```example
// our data barely supports
// this claim

We show with $p < 0.05$
that the difference is
significant.
```

#babel(
  en: [
    Comments can also be wrapped between `/*` and `*/`. In this case, the comment can span over multiple lines:
  ],
  zh-status: "proofread",
  zh: [
    注释也可用`/*` 和 `*/` 括住。采用这种写法，注释可以跨越多行：
  ],
)

```example
Our study design is as follows:
/* Somebody write this up:
   - 1000 participants.
   - 2x2 data design. */
```

= #babel(en: short-or-long[Escapes][Escape sequences], zh-status: "proofread", zh: [转义序列]) <escapes>
#babel(
  en: [
    Escape sequences are used to insert special characters that are hard to type or otherwise have special meaning in Typst. To escape a character, precede it with a backslash. To insert any Unicode codepoint, you can write a hexadecimal escape sequence: `[\u{1f600}]`. The same kind of escape sequences also work in @str[strings].
  ],
  zh-status: "proofread",
  zh: [
    转义序列用于插入难以输入的特殊字符，或者在Typst内有特殊含义的字符。要转义某字符，请在它前面加反斜杠。要插入某Unicode码位，可用十六进制转义序列：`[\u{1f600}]`。这种转义序列也适用于@str[字符串]。

    #note[
      【译注】对于中文来说，转义序列还用于去除交叉引用后侧的空格。这是目前的临时解决方案，详见#link("https://typst-doc-cn.github.io/clreq/#ref-space")[中文社区差距分析文档]。
    ]
  ],
)

```example
I got an ice cream for
\$1.50! \u{1f600}
```

= #babel(en: [Identifiers], zh-status: "proofread", zh: [标识符]) <identifiers>
#babel(
  en: [
    Names of variables, functions, and so on (_identifiers_) can contain letters, numbers, hyphens (`-`), and underscores (`_`). They must start with a letter or an underscore.

    More specifically, the identifier syntax in Typst is based on the #link("https://www.unicode.org/reports/tr31/")[Unicode Standard Annex \#31], with two extensions: Allowing `_` as a starting character, and allowing both `_` and `-` as continuing characters.

    For multi-word identifiers, the recommended case convention is #link("https://en.wikipedia.org/wiki/Letter_case#Kebab_case")[Kebab case]. In Kebab case, words are written in lowercase and separated by hyphens (as in `top-edge`). This is especially relevant when developing modules and packages for others to use, as it keeps things predictable.
  ],
  zh-status: "proofread",
  zh: [
    变量、函数等的名称（标识符）可包含字母、数字、连字符（`-`）、下划线（`_`），但必须以字母或下划线开头。

    具体来说，Typst的标识符语法遵循#link("https://www.unicode.org/reports/tr31/")[Unicode规范附录第31号（UAX \#31）]，并加了两项扩展：起始字符允许`_`，后续字符允许`_`和`-`。

    对于由多个单词组成的标识符，建议采用#link("https://en.wikipedia.org/wiki/Letter_case#Kebab_case")[烤串命名法]。按这种写法，每个单词完全小写，单词之间用连字符分隔（例如`top-edge`）。开发可供他人使用的模块与包时，这特别重要，因为它能让命名方式容易预测。

    #note[
      【译注】烤串命名法因单词排列形状类似烤串（kebab）上的烤肉而得名。以上「烤串命名法」链接至维基百科 Kebab case，需要科学上网才能访问。
    ]
  ],
)

```example
#let kebab-case = [Using hyphen]
#let _schön = "😊"
#let 始料不及 = "😱"
#let π = calc.pi

#kebab-case
#if -π < 0 { _schön } else { 始料不及 }
// -π means -1 * π,
// so it's not a valid identifier
```
