#import "/i18n-scope.typ": babel, note
#import "/components/index.typ": docs-chapter, docs-table, short-or-long

#show: docs-chapter.with(
  title: babel(
    en: "Scripting",
    zh-status: "proofread",
    zh: "脚本",
  ),
  route: "/reference/scripting",
  description: babel(
    en: "Automate your document with Typst's scripting capabilities.",
    zh-status: "proofread",
    zh: "使用Typst的脚本功能让文档自动程度更高。",
  ),
)

#babel(
  en: [
    Typst embeds a powerful scripting language. You can automate your documents and create more sophisticated styles with code. Below is an overview over the scripting concepts.
  ],
  zh-status: "proofread",
  zh: [
    Typst内置的脚本语言很强大。您可以用脚本自动处理文档并实现丰富多彩的样式。下面就来介绍脚本相关的概念。
  ],
)

= #babel(en: [Expressions], zh-status: "proofread", zh: [表达式]) <expressions>
#babel(
  en: [
    In Typst, markup and code are fused into one. All but the most common elements are created with _functions._ To make this as convenient as possible, Typst provides compact syntax to embed a code expression into markup: An expression is introduced with a hash (`#`) and normal markup parsing resumes after the expression is finished. If a character would continue the expression but should be interpreted as text, the expression can forcibly be ended with a semicolon (`;`). You can @reference:syntax:escapes[escape a literal `#` or `;` with a backslash].
  ],
  zh-status: "proofread",
  zh: [
    在Typst中，标记与脚本融为一体。除了最常用的元素，其它元素均是用_函数_创建。为方便在标记文本中嵌入脚本表达式，Typst设计了简洁的语法：用井号（`#`）引入脚本表达式，表达式结束后再接着按标记语法解析。如果紧跟表达式的字符需解释为普通文本，可用分号（`;`）强制结束表达式。如需输出真正的`#`或`;`，请@reference:syntax:escapes[用反斜杠转义]。
  ],
)

```example
#emph[Hello] \
#emoji.face \
#"hello".len()
```

#babel(
  en: [
    The example above shows a few of the available expressions, including @function[function calls], @reference:scripting:fields[field accesses], and @reference:scripting:methods[method calls]. More kinds of expressions are discussed in the remainder of this chapter. A few kinds of expressions are not compatible with the hash syntax (e.g. binary operator expressions). To embed these into markup, you can use parentheses, as in `[#(1 + 2)]`.
  ],
  zh-status: "proofread",
  zh: [
    上例展示了几种表达式，包括@function[函数调用]、@reference:scripting:fields[字段获取]、@reference:scripting:methods[方法调用]。之后本章还会介绍其它表达式。有几种表达式用不了井号语法（如二元运算式），可用圆括号将它们嵌入标记文本，比如 `[#(1 + 2)]`。

    #note[
      【译注】汉字能用于@reference:syntax:identifiers[变量名]，所以变量后紧跟汉字时，需用`;`或括号明确分隔；中文标点符号则无此问题。

      ```example
      >>> #set text(lang: "zh", font: ("Noto Serif CJK SC", "Twitter Color Emoji"))
      #let 船 = emoji.boat.row
      #let 寒 = emoji.ice

      绕#船;月明江水#寒。
      ```
      // #(明)这样也行，不过语法着色不同。为避免干扰，就不放了。
    ]
  ],
)

= #babel(en: [Blocks], zh-status: "proofread", zh: [块]) <blocks>
#babel(
  en: [
    To structure your code and embed markup into it, Typst provides two kinds of _blocks:_

    - *Code block:* `{{ let x = 1; x + 2 }}` \
      When writing code, you'll probably want to split up your computation into multiple statements, create some intermediate variables and so on. Code blocks let you write multiple expressions where one is expected. The individual expressions in a code block should be separated by line breaks or semicolons. The output values of the individual expressions in a code block are joined to determine the block's value. Expressions without useful output, like `{let}` bindings yield `{none}`, which can be joined with any value without effect.

    - *Content block:* `{[*Hey* there!]}` \
      With content blocks, you can handle markup/content as a programmatic value, store it in variables and pass it to @function[functions]. Content blocks are delimited by square brackets and can contain arbitrary markup. A content block results in a value of type @content[content]. An arbitrary number of content blocks can be passed as trailing arguments to functions. That is, `{list([A], [B])}` is equivalent to `{list[A][B]}`.

    Content and code blocks can be nested arbitrarily. In the example below, `{[hello ]}` is joined with the output of  `{a + [ the ] + b}` yielding `{[hello from the *world*]}`.
  ],
  zh-status: "proofread",
  zh: [
    为了组织脚本并向其中嵌入标记，Typst提供了两种_块_：

    - *脚本块：*`{{ let x = 1; x + 2 }}` \
      编写脚本时，或许想把一段计算过程拆成多条语句，创建若干中间变量。
      这时可把多个表达式组成一个脚本块，整体能当成单个表达式用。脚本块内各表达式之间用换行或分号分隔。这些表达式的输出值还会串接合并起来，作为脚本块整体的值。`{let}`绑定等表达式并无有用输出，就会算作输出`{none}`。`{none}`可串接任何值，串接的效果等于跳过`{none}`。

    - *内容块：*`{[*Hey* there!]}` \
      使用内容块，可把标记/内容作为可编程的值，存入变量或传给@function[函数]。内容块用方括号括住，括号内可用任意标记。内容块相当于类型为@content[content]的值。如果函数的最后几个参数接收content类型，那么可以直接传入内容块。具体来说，`{list([A], [B])}` 可简写为 `{list[A][B]}`。

    内容块与脚本块可任意嵌套。下例中，`{[hello ]}` 串接了 `{a + [ the ] + b}` 的输出，得到`{[hello from the *world*]}`。
  ],
)

```example
#{
  let a = [from]
  let b = [*world*]
  [hello ]
  a + [ the ] + b
}
```

= #babel(
  en: short-or-long[Bindings][Bindings and Destructuring],
  zh-status: "proofread",
  zh: short-or-long[绑定][绑定与解构赋值],
) <bindings>
#babel(
  en: [
    As already demonstrated above, variables can be defined with `{let}` bindings. The variable is assigned the value of the expression that follows the `=` sign. A @reference:syntax:identifiers[valid variable name] may contain `-`, but cannot start with `-`. The assignment of a value is optional, if no value is assigned, the variable will be initialized as `{none}`. The `{let}` keyword can also be used to create a @function:defining-functions[custom named function]. Variables can be accessed for the rest of the containing block (or the rest of the file if there is no containing block).
  ],
  zh-status: "proofread",
  zh: [
    上面已经展示怎样用`{let}`绑定来定义变量。`=`符号后表达式的值会被赋值给变量。@reference:syntax:identifiers[合法的变量名]可以包含`-`，但不能以`-`开头。定义时也可以不赋值，这时变量会初始化为`{none}`。`{let}`关键字也能用来@function:defining-functions[命名并定义函数]。定义变量后，所在块的剩余部分能够访问它（若外面没有块，则整个文件的剩余部分都能访问）。
  ],
)

```example
#let name = "Typst"
This is #name's documentation.
It explains #name.

#let my-add(x, y) = x + y
Sum is #my-add(2, 3).
```

#babel(
  en: [
    Let bindings can also be used to destructure @array[arrays] and @dictionary[dictionaries]. In this case, the structure of the left-hand side of the assignment should mirror the array or dictionary: With bindings corresponding by position for arrays and by key name for dictionaries. The `..` operator can be used once in the pattern to collect the remainder of the array's or the dictionary's items.
  ],
  zh-status: "proofread",
  zh: [
    let绑定也可用于解构@array[数组]和@dictionary[字典]。解构赋值时，等号左侧的形式需要与数组或字典对应：数组按位置对应，字典按键名对应。模式中还能用一次`..`运算符，表示收集数组或字典的剩余项目。
  ],
)

```example
#let (x, y) = (1, 2)
The coordinates are #x, #y.

#let (a, .., b) = (1, 2, 3, 4)
The first element is #a.
The last element is #b.

#let books = (
  Shakespeare: "Hamlet",
  Homer: "The Odyssey",
  Austen: "Persuasion",
)

#let (Austen,) = books
Austen wrote #Austen.

#let (Homer: h) = books
Homer wrote #h.

#let (Homer, ..other) = books
#for (author, title) in other [
  #author wrote #title.
]
```

#babel(
  en: [
    You can use the underscore to discard elements in a destructuring pattern:
  ],
  zh-status: "proofread",
  zh: [
    解构模式中，可用下划线丢弃元素：
  ],
)

```example
#let (_, y, _) = (1, 2, 3)
The y coordinate is #y.
```

#babel(
  en: [
    Destructuring also works in argument lists of functions ...
  ],
  zh-status: "proofread",
  zh: [
    解构也可用于函数的参数列表……
  ],
)

```example
#let left = (2, 4, 5)
#let right = (3, 2, 6)
#left.zip(right).map(
  ((a,b)) => a + b
)
```

#babel(
  en: [
    ... and on the left-hand side of normal assignments. This can be useful to swap variables among other things.
  ],
  zh-status: "proofread",
  zh: [
    ……以及普通赋值的等号左侧。有交换变量等需求时会很方便。
  ],
)

```example
#{
  let a = 1
  let b = 2
  (a, b) = (b, a)
  [a = #a, b = #b]
}
```

= #babel(en: [Conditionals], zh-status: "proofread", zh: [条件控制]) <conditionals>
#babel(
  en: [
    With a conditional, you can display or compute different things depending on whether some condition is fulfilled. Typst supports `{if}`, `{else if}` and `{else}` expressions. When the condition evaluates to `{true}`, the conditional yields the value resulting from the if's body. Otherwise, it yields the value resulting from the else's body.
  ],
  zh-status: "proofread",
  zh: [
    条件控制语句可以根据某条件是否成立，展示或计算不同东西。Typst支持`{if}`、`{else if}`、`{else}`三种表达式。若条件计算出`{true}`，则条件语句取if分支的值，否则取else分支的值。
  ],
)

```example
#if 1 < 2 [
  This is shown
] else [
  This is not.
]
```

#babel(
  en: [
    Each branch can have a code or content block as its body.
  ],
  zh-status: "proofread",
  zh: [
    每个分支都可随意选择脚本块或内容块。
  ],
)

- `{if condition {..}}`
- `{if condition [..]}`
- `{if condition [..] else {..}}`
- `{if condition [..] else if condition {..} else [..]}`

= #babel(en: [Loops], zh-status: "proofread", zh: [循环控制]) <loops>
#babel(
  en: [
    With loops, you can repeat content or compute something iteratively. Typst supports two types of loops: `{for}` and `{while}` loops. The former iterate over a specified collection whereas the latter iterate as long as a condition stays fulfilled. Just like blocks, loops _join_ the results from each iteration into one value.

    In the example below, the three sentences created by the for loop join together into a single content value and the length-1 arrays in the while loop join together into one larger array.
  ],
  zh-status: "proofread",
  zh: [
    循环控制语句可以重复内容或迭代计算。Typst支持`{for}`和`{while}`两种循环，前者遍历指定序列，后者在条件成立时持续迭代。循环控制语句与块类似，它会把各次迭代的结果_串接合并_成一个值。

    下例中，for循环生成了三句话，然后再串接成一个内容值；而while循环每次生成一个单元素数组，然后再串接成一个更长的数组。
  ],
)

```example
#for c in "ABC" [
  #c is a letter.
]

#let n = 2
#while n < 10 {
  n = (n * 2) - 1
  (n,)
}
```

#babel(
  en: [
    For loops can iterate over a variety of collections:
  ],
  zh-status: "proofread",
  zh: [
    for循环可以遍历各种序列：
  ],
)

- `{for value in array {..}}` \
  #babel(
    en: [
      Iterates over the items in the @array[array]. The destructuring syntax described in @reference:scripting:bindings[Let binding] can also be used here.
    ],
    zh-status: "proofread",
    zh: [
      遍历@array[数组]各项。@reference:scripting:bindings[let绑定]中介绍的解构语法亦可在此使用。
    ],
  )

- `{for pair in dict {..}}` \
  #babel(
    en: [
      Iterates over the key-value pairs of the @dictionary[dictionary]. The pairs can also be destructured by using `{for (key, value) in dict {..}}`. It is more efficient than `{for pair in dict.pairs() {..}}` because it doesn't create a temporary array of all key-value pairs.
    ],
    zh-status: "proofread",
    zh: [
      遍历@dictionary[字典]中的键值对。也可用 `{for (key, value) in dict {..}}` 语法解构键值对。这种写法比 `{for pair in dict.pairs() {..}}` 更高效，因为不会创建包含所有键值对的临时数组。
    ],
  )

- `{for letter in "abc" {..}}` \
  #babel(
    en: [
      Iterates over the characters of the @str[string]. Technically, it iterates over the grapheme clusters of the string. Most of the time, a grapheme cluster is just a single codepoint. However, a grapheme cluster could contain multiple codepoints, like a flag emoji.
    ],
    zh-status: "proofread",
    zh: [
      遍历@str[字符串]中的字符。严格来说，遍历的是字符串中的@str.clusters[字素簇]。一个字素簇通常对应一个码位，但也有可能对应一串码位，例如旗帜表情符号。
    ],
  )

- `{for byte in bytes("😀") {..}}` \
  #babel(
    en: [
      Iterates over the @bytes[bytes], which can be converted from a @str[string] or @read[read] from a file without encoding. Each byte value is an @int[integer] between `{0}` and `{255}`.
    ],
    zh-status: "proofread",
    zh: [
      遍历@bytes[字节]。@str[字符串]可转换成字节，@read[读取]文件如果不加编码也会得到字节。每个字节的值是`{0}`到`{255}`之间的@int[整数]。
    ],
  )

#babel(
  en: [
    To control the execution of the loop, Typst provides the `{break}` and `{continue}` statements. The former performs an early exit from the loop while the latter skips ahead to the next iteration of the loop.
  ],
  zh-status: "proofread",
  zh: [
    Typst提供了`{break}`和`{continue}`语句来控制循环的执行。前者提前退出循环，后者提前结束本次迭代而直接跳到下次迭代。
  ],
)

```example
#for letter in "abc nope" {
  if letter == " " {
    break
  }

  letter
}
```

#babel(
  en: [
    The body of a loop can be a code or content block:
  ],
  zh-status: "proofread",
  zh: [
    循环体可以是脚本块，也可以是内容块：
  ],
)

- `{for .. in collection {..}}`
- `{for .. in collection [..]}`
- `{while condition {..}}`
- `{while condition [..]}`

= #babel(en: [Fields], zh-status: "proofread", zh: [字段]) <fields>
#babel(
  en: [
    You can use _dot notation_ to access fields on a value. For values of type @content, you can also use the @content.fields[`fields`] function to list the fields.

    The value in question can be either:
    - a @dictionary[dictionary] that has the specified key,
    - a @symbol[symbol] that has the specified modifier,
    - a @module[module] containing the specified definition,
    - @content[content] consisting of an element that has the specified field. The available fields match the arguments of the @function:element-functions[element function] that were given when the element was constructed.
  ],
  zh-status: "proofread",
  zh: [
    可以用_句点写法_获取一个值的字段。对于@content\类型的值，还可用@content.fields[`fields`]函数列出字段。

    这些值带有字段：

    - 具有相应键的@dictionary[字典]、
    - 具有相应修饰变体的@symbol[符号]、
    - 包含相应定义的@module[模块]、
    - 由具有相应字段的元素构成的@content[内容]。可用的字段对应于构造该元素时传给@function:element-functions[元素函数]的参数。
  ],
)

```example
#let it = [= Heading]
#it.body \
#it.depth \
#it.fields()

#let dict = (greet: "Hello")
#dict.greet \
#emoji.face

```

= #babel(en: [Methods], zh-status: "proofread", zh: [方法]) <methods>
#babel(
  en: [
    A _method call_ is a convenient way to call a function that is scoped to a value's @type[type]. For example, we can call the @str.len function in the following two equivalent ways:
  ],
  zh-status: "proofread",
  zh: [
    _方法调用_是调用某@type[类型]的附属函数的便捷方法。例如，有以下两种等价方法调用 @str.len 函数：
  ],
)

```example
#str.len("abc") is the same as
#"abc".len()
```

#babel(
  en: [
    The structure of a method call is `{value.method(..args)}` and its equivalent full function call is `{type(value).method(value, ..args)}`. The documentation of each type lists its scoped functions. You cannot currently define your own methods.
  ],
  zh-status: "proofread",
  zh: [
    方法调用的结构为 `{value.method(..args)}`，与之等价的完整函数调用是 `{type(value).method(value, ..args)}`。各种类型的文档会列出其附属函数。目前不支持自己定义方法。
  ],
)

```example
#let values = (1, 2, 3, 4)
#values.pop() \
#values.len() \

#("a, b, c"
    .split(", ")
    .join[ --- ])

#"abc".len() is the same as
#str.len("abc")
```

#babel(
  en: [
    There are a few special functions that modify the value they are called on (e.g. @array.push). These functions _must_ be called in method form. In some cases, when the method is only called for its side effect, its return value should be ignored (and not participate in joining). The canonical way to discard a value is with a let binding: `{let _ = array.remove(1)}`.
  ],
  zh-status: "proofread",
  zh: [
    有些特殊函数会修改被调用的值（例如@array.push）。这些函数_必须_按方法形式调用。某些情况下，调用某方法只是为了产生副作用，此时应忽略其返回值（从而不让其参与串接合并）。丢弃值的规范做法是用let绑定：`{let _ = array.remove(1)}`。
  ],
)

= #babel(en: [Modules], zh-status: "proofread", zh: [模块]) <modules>
#babel(
  en: [
    You can split up your Typst projects into multiple files called _modules._ A module can refer to the content and definitions of another module in multiple ways:

    - *Including:* `{include "bar.typ"}` \
      Evaluates the file at the @path[path] `bar.typ` and returns the resulting @content[content].

    - *Import:* `{import "bar.typ"}` \
      Evaluates the file at the @path[path] `bar.typ` and inserts the resulting @module[module] into the current scope as `bar` (filename without extension). You can use the `as` keyword to rename the imported module: `{import "bar.typ" as baz}`. You can import nested items using dot notation: `{import "bar.typ": baz.a}`.

    - *Import items:* `{import "bar.typ": a, b}` \
      Evaluates the file at the @path[path] `bar.typ`, extracts the values of the variables `a` and `b` (that need to be defined in `bar.typ`, e.g. through `{let}` bindings) and defines them in the current file. Replacing `a, b` with `*` loads all variables defined in a module. You can use the `as` keyword to rename the individual items: `{import "bar.typ": a as one, b as two}`

    Instead of a string or @path[path], you can also use a @module[module value], as shown in the following example:
  ],
  zh-status: "proofread",
  zh: [
    一个Typst项目可以拆分成多个_模块_文件。一个模块有多种方式引用另一模块的内容和定义：

    - *插入内容：*`{include "bar.typ"}` \
      加载@path[路径]`bar.typ`处的文件，返回所得@content[内容]。

    - *导入模块：*`{import "bar.typ"}` \
      加载@path[路径]`bar.typ`处的文件，将所得@module[模块]以`bar`的名称（去除了后缀扩展名的文件名）导入当前作用域。可用`as`关键字重命名导入的模块：`{import "bar.typ" as baz}`。还可用句点写法导入嵌套的项目：`{import "bar.typ": baz.a}`。

    - *导入模块中的项目：*`{import "bar.typ": a, b}` \
      加载@path[路径]`bar.typ`处的文件，提取变量`a`和`b`的值（这些变量需在`bar.typ`中用`{let}`绑定等方式定义），将其定义导入到当前文件。`a, b`可以替换为`*`，表示导入模块中定义的所有变量。可用`as`关键字重命名各个项目：`{import "bar.typ": a as one, b as two}`。

    除了字符串和@path[路径]，您也可以使用@module[模块值]，如下例所示：
  ],
)

```example
#import emoji: face
#face.grin
```

= #babel(en: [Packages], zh-status: "proofread", zh: [包]) <packages>
#babel(
  en: [
    To reuse building blocks across projects, you can also create and import Typst _packages._ A package import is specified as a triple of a namespace, a name, and a version.
  ],
  zh-status: "proofread",
  zh: [
    可以创建并导入Typst_包_，在多个项目中复用。导入包时需指定命名空间、名称、版本号三个要素。
  ],
)

```example
>>> #let add(x, y) = x + y
<<< #import "@preview/example:0.1.0": add
#add(2, 7)
```

#babel(
  en: [
    The `preview` namespace contains packages shared by the community. You can find all available community packages on #link("https://typst.app/universe")[Typst Universe].

    If you are using Typst locally, you can also create your own system-local packages. For more details on this, see the #link("https://github.com/typst/packages")[package repository].
  ],
  zh-status: "proofread",
  zh: [
    `preview`命名空间包含社区分享的包。可在#link("https://typst.app/universe")[Typst Universe]找到所有可用的社区包。

    如果您在本地使用Typst，也可以在自己的系统创建本地包。更多详情请参考#link("https://github.com/typst/packages")[typst/packages仓库]。

    #note[
      【译注】该仓库内容杂乱，不太方便查阅文档；可换用专门针对文档的镜像 #link("https://typst-community.github.io/extra-docs/packages/index.html")[Packages - Typst Extra Docs]。

      至于如何上传到Typst Universe，可参考中文社区导航站「#link("https://typst-doc-cn.github.io/guide/FAQ/how-to-publish-package.html")[如何发布自己的包以及模板]」（需了解`git push`、GitHub pull request等基础知识）。
    ]
  ],
)

= #babel(en: [Operators], zh-status: "proofread", zh: [运算符]) <operators>
#babel(
  en: [
    The following table lists all available unary and binary operators with effect, arity (unary, binary) and precedence level (higher binds stronger). Some operations, such as @calc.rem-euclid[modulus], do not have a special syntax and can be achieved using functions from the @calc module.
  ],
  zh-status: "proofread",
  zh: [
    下表列出了可用的所有一元与二元运算符，以及它们的作用、操作数个数（一元或二元）、优先级（数值越大，越优先执行）。@calc.rem-euclid[取模]等运算没有专门语法，可用@calc\模块中的函数实现。

    #note[
      【译注】为避免看串，下表中将「一」写作「壹」。平常沟通还请用「一元」。
    ]
  ],
)

#let i18n--arity = (
  unary: babel(
    en: [Unary],
    zh-status: "proofread",
    zh: [壹元],
  ),
  binary: babel(
    en: [Binary],
    zh-status: "proofread",
    zh: [二元],
  ),
)

#docs-table(
  table.header(
    babel(en: [Operator], zh-status: "proofread", zh: [运算符]),
    babel(en: [Effect], zh-status: "proofread", zh: [作用]),
    babel(en: [Arity], zh-status: "proofread", zh: [操作数个数]),
    babel(en: [Precedence], zh-status: "proofread", zh: [优先级]),
  ),

  [`{-}`],
  babel(en: [Negation], zh-status: "proofread", zh: [取相反数]),
  i18n--arity.unary,
  [7],

  [`{+}`],
  babel(en: [No effect (exists for symmetry)], zh-status: "proofread", zh: [无作用（仅为对称而存在）]),
  i18n--arity.unary,
  [7],

  [`{*}`],
  babel(en: [Multiplication], zh-status: "proofread", zh: [相乘]),
  i18n--arity.binary,
  [6],

  [`{/}`],
  babel(en: [Division], zh-status: "proofread", zh: [除以]),
  i18n--arity.binary,
  [6],

  [`{+}`],
  babel(en: [Addition], zh-status: "proofread", zh: [相加]),
  i18n--arity.binary,
  [5],

  [`{-}`],
  babel(en: [Subtraction], zh-status: "proofread", zh: [相减]),
  i18n--arity.binary,
  [5],

  [`{==}`],
  babel(en: [Check equality], zh-status: "proofread", zh: [等于]),
  i18n--arity.binary,
  [4],

  [`{!=}`],
  babel(en: [Check inequality], zh-status: "proofread", zh: [不等于]),
  i18n--arity.binary,
  [4],

  [`{<}`],
  babel(en: [Check less-than], zh-status: "proofread", zh: [小于]),
  i18n--arity.binary,
  [4],

  [`{<=}`],
  babel(en: [Check less-than or equal], zh-status: "proofread", zh: [小于等于]),
  i18n--arity.binary,
  [4],

  [`{>}`],
  babel(en: [Check greater-than], zh-status: "proofread", zh: [大于]),
  i18n--arity.binary,
  [4],

  [`{>=}`],
  babel(en: [Check greater-than or equal], zh-status: "proofread", zh: [大于等于]),
  i18n--arity.binary,
  [4],

  [`{in}`],
  babel(en: [Check if in collection], zh-status: "proofread", zh: [属于某序列]),
  i18n--arity.binary,
  [4],

  [`{not in}`],
  babel(en: [Check if not in collection], zh-status: "proofread", zh: [不属于某序列]),
  i18n--arity.binary,
  [4],

  [`{not}`],
  babel(en: [Logical "not"], zh-status: "proofread", zh: [逻辑非]),
  i18n--arity.unary,
  [3],

  [`{and}`],
  babel(en: [Short-circuiting logical "and"], zh-status: "proofread", zh: [短路式逻辑与]),
  i18n--arity.binary,
  [3],

  [`{or}`],
  babel(en: [Short-circuiting logical "or"], zh-status: "proofread", zh: [短路式逻辑或]),
  i18n--arity.binary,
  [2],

  [`{=}`],
  babel(en: [Assignment], zh-status: "proofread", zh: [赋值]),
  i18n--arity.binary,
  [1],

  [`{+=}`],
  babel(en: [Add-Assignment], zh-status: "proofread", zh: [相加并赋值]),
  i18n--arity.binary,
  [1],

  [`{-=}`],
  babel(en: [Subtraction-Assignment], zh-status: "proofread", zh: [相减并赋值]),
  i18n--arity.binary,
  [1],

  [`{*=}`],
  babel(en: [Multiplication-Assignment], zh-status: "proofread", zh: [相乘并赋值]),
  i18n--arity.binary,
  [1],

  [`{/=}`],
  babel(en: [Division-Assignment], zh-status: "proofread", zh: [除以并赋值]),
  i18n--arity.binary,
  [1],
)
