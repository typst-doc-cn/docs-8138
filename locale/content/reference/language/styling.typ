#import "/i18n-scope.typ": babel, note
#import "/components/index.typ": docs-chapter

#show: docs-chapter.with(
  title: babel(
    en: "Styling",
    zh-status: "proofread",
    zh: "样式",
  ),
  route: "/reference/styling",
  description: babel(
    en: "All concepts needed to style your document with Typst.",
    zh-status: "proofread",
    zh: "用Typst设置文档样式所需的全部概念。",
  ),
)

#babel(
  en: [
    Typst includes a flexible styling system that automatically applies styling of your choice to your document. With _set rules,_ you can configure basic properties of elements. This way, you create most common styles. However, there might not be a built-in property for everything you wish to do. For this reason, Typst further supports _show rules_ that can completely redefine the appearance of elements.
  ],
  zh-status: "proofread",
  zh: [
    Typst的样式系统很灵活，您选的样式会自动应用到文档。利用_set规则_，您可以设置元素的基本属性，从而实现绝大多数样式。不过您想要的样式未必总有内置属性可设，所以Typst还支持_show规则_，允许完全重新定义元素的显示方式。
  ],
)

= #babel(en: [Set rules], zh-status: "proofread", zh: [set规则]) <set-rules>
#babel(
  en: [
    With set rules, you can customize the appearance of elements. They are written as a @function[function call] to an @function:element-functions[element function] preceded by the `{set}` keyword (or `[#set]` in markup). Only optional parameters of that function can be provided to the set rule. Refer to each function's documentation to see which parameters are optional. In the example below, we use two set rules to change the @text.font[font family] and @heading.numbering[heading numbering].
  ],
  zh-status: "proofread",
  zh: [
    set规则可以定制元素样式。其写法类似于@function:element-functions[元素函数]的@function[函数调用]，不过前面要加上`{set}`关键字（标记模式下为`[#set]`）。只有函数的可选参数才能用于set规则，具体哪些参数可选请参阅各函数的文档。下例中，两条set规则分别修改了@heading.numbering[章节标题编号]（heading numbering）与@text.font[字体]（text font）。
  ],
)

```example
#set heading(numbering: "I.")
#set text(
  font: "New Computer Modern"
)

= Introduction
With set rules, you can style
your document.
```

#babel(
  en: [
    A top level set rule stays in effect until the end of the file. When nested inside of a code or content block, it is only in effect until the end of that block. With a block, you can thus restrict the effect of a rule to a particular segment of your document. Below, we use a content block to scope the list styling to one particular list.
  ],
  zh-status: "proofread",
  zh: [
    文件顶层的set规则，会一直作用到文件结尾；而写在脚本块或内容块中的set规则，只会作用到该块结尾。所以套上这些块，就能把规则的作用域限制到文档的某一部分。下例就用内容块把项目符号列表的样式限制到了特定列表。
  ],
)

```example
This list is affected: #[
  #set list(marker: [--])
  - Dash
]

This one is not:
- Bullet
```

#babel(
  en: [
    Sometimes, you'll want to apply a set rule conditionally. For this, you can use a _set-if_ rule.
  ],
  zh-status: "proofread",
  zh: [
    有时希望set规则只在特定条件下生效，这时可用_set-if_规则。
  ],
)

```example
#let task(body, critical: false) = {
  set text(red) if critical
  [- #body]
}

#task(critical: true)[Food today?]
#task(critical: false)[Work deadline]
```

= #babel(en: [Show rules], zh-status: "proofread", zh: [show规则]) <show-rules>
#babel(
  en: [
    With show rules, you can deeply customize the look of a type of element. The most basic form of show rule is a _show-set rule._ Such a rule is written as the `{show}` keyword followed by a @selector[selector], a colon and then a set rule. The most basic form of selector is an @function:element-functions[element function]. This lets the set rule only apply to the selected element. In the example below, headings become dark blue while all other text stays black.
  ],
  zh-status: "proofread",
  zh: [
    show规则可以深度定制一类元素的显示方式。最常用的基本形式是_show-set规则_。其写法是`{show}`关键字加@selector[选择器]、冒号，再加一条set规则。最基本的选择器是@function:element-functions[元素函数]，它会让set规则只应用于相应元素。下例中，章节标题会变成深蓝色，而其它字保持黑色不变。
  ],
)

```example
#show heading: set text(navy)

= This is navy-blue
But this stays black.
```

#babel(
  en: [
    With show-set rules you can mix and match properties from different functions to achieve many different effects. But they still limit you to what is predefined in Typst. For maximum flexibility, you can instead write a _transformational_ show rule that defines how to format an element from scratch. To write such a show rule, replace the set rule after the colon with an arbitrary @function[function]. This function receives the element in question and can return arbitrary content. The function is often defined inline as `{it => ..}` using the @function:unnamed[unnamed function syntax]. The function's parameter is typically named `it` by convention.

    The available @reference:scripting:fields[fields] on the element passed to the function match the parameters of the respective element function. Below, we define a show rule that formats headings for a fantasy encyclopedia.

    The show rule itself adds tilde characters around the title (these must be escaped with a backslash because otherwise they would indicate a non-breaking space), emphasizes the title with italics, and then displays the heading counter after the title.

    For this example, we also wanted center alignment and a different font. While we could've added these set rules into the existing show rule, we instead added them as separate show-set rules. This is good practice because now these rules can still be overridden by later show-set rules in the document, keeping styling composable. In contrast, set rules within a transformational show rule would not be overridable anymore.
  ],
  zh-status: "proofread",
  zh: [
    show-set规则可以组合不同函数的属性实现不同效果，但仍限于Typst内置的功能。如想更灵活，您可改用_转换式_show规则，从头定义元素的显示方式。这类show规则的写法是把show-set规则冒号后的set规则换成任意@function[函数]，这个函数接收目标元素并返回任意内容。该函数往往会按@function:unnamed[无名函数语法]就地用 `{it => ..}` 定义，其参数习惯上命名为`it`。

    该函数收到的元素带有若干@reference:scripting:fields[字段]，对应于相应元素函数的参数。下面我们定义一条show规则，为某部奇幻百科全书设置章节标题的格式。

    这条show规则会在标题两边加上波浪号（必须用反斜杠转义，否则会解释为无间断空格），以斜体强调标题，并在标题后写上章节编号。

    此例还会让标题居中并改换字体。确实可以把这些set规则加进之前的show规则，但写成单独的show-set规则更好。因为这样写的规则能被文中后续show-set规则覆盖，更容易组合样式；而转换式show规则内的set规则就无法再被覆盖了。

    #note[
      【译注】关于前后规则的覆盖关系，中文社区导航站「#link("https://typst-doc-cn.github.io/guide/FAQ/strong-emph.html")[如何控制嵌套emph和strong的样式]」有更细致的讲解。
    ]
  ],
)

```example
#set heading(numbering: "(I)")
#show heading: set align(center)
#show heading: set text(font: "Inria Serif")
#show heading: it => block[
  \~
  #emph(it.body)
  #counter(heading).display()
  \~
]

= Dragon
With a base health of 15, the dragon is the most
powerful creature.

= Manticore
While less powerful than the dragon, the manticore
gets extra style points.
```

#babel(
  en: [
    Like set rules, show rules are in effect until the end of the current block or file.

    Instead of a function, the right-hand side of a show rule can also take a literal string or content block that should be directly substituted for the element. And apart from a function, the left-hand side of a show rule can also take a number of other _selectors_ that define what to apply the transformation to:

    - *Everything:* `{show: rest => ..}` \
      Transform everything after the show rule. This is useful to apply a more complex layout to your whole document without wrapping everything in a giant function call.

    - *Text:* `{show "Text": ..}` \
      Style, transform or replace text.

    - *Regex:* `{show regex("\w+"): ..}` \
      Select and transform text with a regular expression for even more flexibility. See the documentation of the @regex[`regex` type] for details.

    - *Function with fields:* `{show heading.where(level: 1): ..}` \
      Transform only elements that have the specified fields. For example, you might want to only change the style of level-1 headings.

    - *Label:* `{show <intro>: ..}` \
      Select and transform elements that have the specified label. See the documentation of the @label[`label` type] for more details.
  ],
  zh-status: "proofread",
  zh: [
    与set规则类似，show规则的作用域也是持续到它所在块或文件的结尾。

    show规则的冒号右侧，除了能放函数，也能放字符串或内容块，表示直接替换相应元素。而show规则的冒号左侧，除了指定元素函数，还能指定其它各种_选择器_，选择要应用于哪些东西：
    // 翻译时忽略了以上第一句中 literal string 的 literal，因为存储于变量的字符串其实也能用；同时把以上第二句的 function 当作 element function 翻译，以与前文「最基本的选择器是元素函数」对应。

    - *全部内容：*`{show: rest => ..}` \
      应用于show规则后的全部内容。这可用于实现复杂的全篇布局，同时避免把整篇文档写成一个巨大的函数调用。

    - *特定文本：*`{show "Text": ..}` \
      应用于特定文本，设置其样式，或者转换、替换它。

    - *正则表达式：*`{show regex("\w+"): ..}` \
      用正则表达式更灵活地匹配并转换文本。详见@regex[`regex`类型]的文档。

    - *元素函数加字段：*`{show heading.where(level: 1): ..}` \
      只应用于具有相应字段的元素。例如，您可能想只更改一级标题的样式。

    - *标签：*`{show <intro>: ..}` \
      只应用于具有相应标签的元素。详见@label[`label`类型]的文档。
  ],
)

```example
#show "Project": smallcaps
#show "badly": "great"

We started Project in 2019
and are still working on it.
Project is progressing badly.
```
