#import "/i18n-scope.typ": babel, note
#import "/components/index.typ": docs-chapter, short-or-long

#show: docs-chapter.with(
  title: babel(
    en: "Context",
    zh-status: "proofread",
    zh: "上下文",
  ),
  route: "/reference/context",
  description: babel(
    en: "How to deal with content that reacts to its location in the document.",
    zh-status: "proofread",
    zh: "如何让文档内容响应上下文信息。",
  ),
)

#babel(
  en: [
    Sometimes, we want to create content that reacts to its location in the document. This could be a localized phrase that depends on the configured text language or something as simple as a heading number which prints the right value based on how many headings came before it. However, Typst code isn't directly aware of its location in the document. Some code at the beginning of the source text could yield content that ends up at the back of the document.

    To produce content that is reactive to its surroundings, we must thus specifically instruct Typst: We do this with the `{context}` keyword, which precedes an expression and ensures that it is computed with knowledge of its environment. In return, the context expression itself ends up opaque. We cannot directly access whatever results from it in our code, precisely because it is contextual: There is no one correct result, there may be multiple results in different places of the document. For this reason, everything that depends on the contextual data must happen inside of the context expression.

    Aside from explicit context expressions, context is also established implicitly in some places that are also aware of their location in the document: @reference:styling:show-rules[Show rules] provide context #footnote[Currently, all show rules provide @reference:context:style-context[style context], but only show rules on @location:locatable[locatable] elements provide a @reference:context:location-context[location context].] and numberings in the outline, for instance, also provide the proper context to resolve counters.
  ],
  zh-status: "proofread",
  zh: [
    有时希望文档内容能响应上下文信息。例如希望一个短语能响应文本语言设置，从而选择相应翻译；又如希望章节标题编号能响应它在文中的位置，从而按此前章节数量正确输出数值。然而单凭Typst脚本无法确定上下文信息。一段脚本即使写于源文件开头，其渲染位置也可能在全文结尾。

    为让内容响应上下文，我们必须明确告知Typst：在表达式前标上`{context}`关键字，就能让Typst在计算时带着上下文信息了。不过上下文表达式也会相应变得不透明，上下文表达式之外的脚本无法直接访问上下文表达式的结果。这恰恰是因为结果与上下文相关——同一个上下文表达式，出现在文中不同地方，可能有多种不同结果，所以并不存在单一的正确结果。因此，依赖上下文信息的所有东西都应该包在上下文表达式中。

    #note[
      【译注】初学者只要记住上面最后一句就差不多了。实操起来，就是把依赖上下文的部分用 `{context {…}}` 套住，其中花括号可按需省略或者换成@reference:syntax:modes[标记模式]的`{[…]}`。
    ]

    除了明确标出的上下文表达式，有些掌握上下文信息的地方也会隐含提供上下文。具体而言，@reference:styling:show-rules[show规则]会提供上下文#footnote[目前所有show规则都提供@reference:context:style-context[样式上下文]，但只有@location:locatable[可定位]元素的show规则才提供@reference:context:location-context[位置上下文]。]，此外像目录中的编号之类的也会在解析计数器时提供正确的上下文。
  ],
)

= #babel(en: [Style context], zh-status: "proofread", zh: [样式上下文]) <style-context>
#babel(
  en: [
    With set rules, we can adjust style properties for parts or the whole of our document. We cannot access these without a known context, as they may change throughout the course of the document. When context is available, we can retrieve them simply by accessing them as fields on the respective element function.
  ],
  zh-status: "proofread",
  zh: [
    set规则能给部分或整篇文档调整样式属性。这些属性可能在行文过程中变化，所以不掌握上下文就无法访问。取得上下文后，从相应元素函数的字段就能访问属性。

    #note[
      【译注】之后几例中的en、de、fr分别代表英语（English）、德语（Deutsch）、法语（français）；中文是zh，代表Zhōngwén。
    ]
  ],
)

```example
#set text(lang: "de")
#context text.lang
```

#babel(
  en: [
    As explained above, a context expression is reactive to the different environments it is placed into. In the example below, we create a single context expression, store it in the `value` variable and use it multiple times. Each use properly reacts to the current surroundings.
  ],
  zh-status: "proofread",
  zh: [
    前文已经解释，上下文表达式会响应所在环境。下例中，我们创建单个上下文表达式，将其存入`value`变量，再多次调用。每次调用都会正常响应调用处的环境。
  ],
)

```example
#let value = context text.lang
#value

#set text(lang: "de")
#value

#set text(lang: "fr")
#value
```

#babel(
  en: [
    Crucially, upon creation, `value` becomes opaque @content[content] that we cannot peek into. It can only be resolved when placed somewhere because only then the context is known. The body of a context expression may be evaluated zero, one, or multiple times, depending on how many different places it is put into.
  ],
  zh-status: "proofread",
  zh: [
    特别注意，`value`一旦创建，就变成不透明的@content[内容]了，无法再还原查看其值。使用它的唯一方法是把它放到文档中某处，因为到那时候才能确定上下文。上下文表达式的内容可能被计算零次、一次或任意多次，具体取决于它被放到了多少地方。

    #note[
      【译注】读者如有编程经验，可能会认为`{context}`类似async/await。注意上下文表达式的计算次数不定，所以它其实与异步编程并不相同。详细分析请参考 Laurenz Mädje（Typst创立者之一）2023年#link("https://laurmaedje.github.io/posts/types-and-context/#:~:text=%7D-,Async/await%3F,-I%20would%20like")[确立上下文机制的博文]（英语）。
    ]
  ],
)

= #babel(en: [Location context], zh-status: "proofread", zh: [位置上下文]) <location-context>
#babel(
  en: [
    We've already seen that context gives us access to set rule values. But it can do more: It also lets us know _where_ in the document we currently are, relative to other elements, and absolutely on the pages. We can use this information to create very flexible interactions between different document parts. This underpins features like heading numbering, the table of contents, or page headers dependent on section headings.

    Some functions like @counter.get implicitly access the current location. In the example below, we want to retrieve the value of the heading counter. Since it changes throughout the document, we need to first enter a context expression. Then, we use `get` to retrieve the counter's current value. This function accesses the current location from the context to resolve the counter value. Counters have multiple levels and `get` returns an array with the resolved numbers. Thus, we get the following result:
  ],
  zh-status: "proofread",
  zh: [
    我们已经看到，上下文能让我们获取set规则设置的值；其实上下文的用处不限于此——它还让我们知道当前在文中的_位置_，包括相对其它元素的位置，以及在页面上的绝对位置。利用这些信息，能让文档各部分灵活交互。章节编号、目录、在页眉显示章节标题……这些功能都能用位置上下文实现。

    @counter.get\等函数会隐含获取当前位置。下例中，我们想获取章节标题的编号。它在行文过程中一直变化，所以需先进入上下文表达式。接着用`get`获取当前编号，它会从上下文获取当前位置，然后算出计数器当前的值。编号可能有多级，所以`get`返回的编号是个数组。因此结果如下：
  ],
)

```example
#set heading(numbering: "1.")

= Introduction
#lorem(5)

#context counter(heading).get()

= Background
#lorem(5)

#context counter(heading).get()
```

#babel(
  en: [
    For more flexibility, we can also use the @here function to directly extract the current @location[location] from the context. The example below demonstrates this:

    - We first have `{counter(heading).get()}`, which resolves to `{(2,)}` as before.
    - We then use the more powerful  @counter.at with @here, which in combination is equivalent to `get`, and thus get `{(2,)}`.
    - Finally, we use `at` with a @label[label] to retrieve the value of the counter at a _different_ location in the document, in our case that of the introduction heading. This yields `{(1,)}`. Typst's context system gives us time travel abilities and lets us retrieve the values of any counters and states at _any_ location in the document.
  ],
  zh-status: "proofread",
  zh: [
    也可以用@here\函数更灵活地直接从上下文提取当前@location[位置]，详见下例：

    - 首先使用 `{counter(heading).get()}`。和之前一样，它会解析为`{(2,)}`。
    - 然后换用更强大的 @counter.at，并结合使用@here。这整体等价于`get`，故结果仍为`{(2,)}`。
    - 最后把`at`的参数换成一个@label[标签]，获取计数器在文档_别处_的值。此例中，计数器在Introduction标题处的值是`{(1,)}`。Typst的上下文系统支持时间旅行，各种计数器与状态在文中_任意地方_的值都能获取到。
  ],
)

```example
#set heading(numbering: "1.")

= Introduction <intro>
#lorem(5)

= Background <back>
#lorem(5)

#context [
  #counter(heading).get() \
  #counter(heading).at(here()) \
  #counter(heading).at(<intro>)
]
```

#babel(
  en: [
    As mentioned before, we can also use context to get the physical position of elements on the pages. We do this with the @locate function, which works similarly to `counter.at`: It takes a location or other @selector[selector] that resolves to a unique element (could also be a label) and returns the position on the pages for that element.
  ],
  zh-status: "proofread",
  zh: [
    如前所述，上下文还能提供元素在页面上的物理位置。相应函数是@locate，其用法与`counter.at`类似：接收一个位置或者其它能唯一确定元素的@selector[选择器]（标签也算），返回该元素在页面上的位置。
  ],
)

```example
Background is at: \
#context locate(<back>).position()

= Introduction <intro>
#lorem(5)
#pagebreak()

= Background <back>
#lorem(5)
```

#babel(
  en: [
    There are other functions that make use of the location context, most prominently @query. Take a look at the @reference:introspection[introspection] category for more details on those.
  ],
  zh-status: "proofread",
  zh: [
    还有其它函数能利用位置上下文，主要是@query。详情请参考@reference:introspection[内省]类别。
  ],
)

= #babel(en: [Nested contexts], zh-status: "proofread", zh: [上下文嵌套]) <nested-contexts>
#babel(
  en: [
    Context is also accessible from within function calls nested in context blocks. In the example below, `foo` itself becomes a contextual function, just like @length.to-absolute[`to-absolute`] is.
  ],
  zh-status: "proofread",
  zh: [
    上下文块内调用的函数也会拿到上下文。下例中，@length.to-absolute[`to-absolute`]是上下文相关函数，所以`foo`函数也与上下文相关了。
  ],
)

```example
#let foo() = 1em.to-absolute()
#context {
  foo() == text.size
}
```

#babel(
  en: [
    Context blocks can be nested. Contextual code will then always access the innermost context. The example below demonstrates this: The first `text.lang` will access the outer context block's styles and as such, it will *not* see the effect of `{set text(lang: "fr")}`. The nested context block around the second `text.lang`, however, starts after the set rule and will thus show its effect.
  ],
  zh-status: "proofread",
  zh: [
    上下文块可以嵌套，上下文相关的脚本会拿到最内层上下文。下例展示了具体情况：第一处`text.lang`只拿到了外层上下文块的样式，所以*看不到* `{set text(lang: "fr")}` 的效果；而第二处`text.lang`又嵌套了一层上下文块，这个上下文块起始于set规则之后，所以能看到set规则的效果。
  ],
)

```example
#set text(lang: "de")
#context [
  #set text(lang: "fr")
  #text.lang \
  #context text.lang
]
```

#babel(
  en: [
    You might wonder why Typst ignores the French set rule when computing the first `text.lang` in the example above. The reason is that, in the general case, Typst cannot know all the styles that will apply as set rules can be applied to content after it has been constructed. Below, `text.lang` is already computed when the template function is applied. As such, it cannot possibly be aware of the language change to French in the template.
  ],
  zh-status: "proofread",
  zh: [
    您可能奇怪Typst计算上例第一处`text.lang`时为何忽略那条法语set规则。这是因为，在一般情况下，set规则可能在一段内容完成构建后才应用于这段内容，于是Typst无法预判会生效的全部样式。下面举了一例，其中`text.lang`在传给模板函数前就已经计算出来了，所以它没办法预知模板函数会把语言改成法语。
  ],
)

```example
#let template(body) = {
  set text(lang: "fr")
  upper(body)
}

#set text(lang: "de")
#context [
  #show: template
  #text.lang \
  #context text.lang
]
```

#babel(
  en: [
    The second `text.lang`, however, _does_ react to the language change because evaluation of its surrounding context block is deferred until the styles for it are known. This illustrates the importance of picking the right insertion point for a context to get access to precisely the right styles.

    The same also holds true for the location context. Below, the first `{c.display()}` call will access the outer context block and will thus not see the effect of `{c.update(2)}` while the second `{c.display()}` accesses the inner context and will thus see it.
  ],
  zh-status: "proofread",
  zh: [
    第二处`text.lang`则_确实_会响应语言变化，因为它这层上下文块会等到相应样式确定了再计算。由此可知，在正确的地方取得上下文十分重要，只有这样才能拿到正确的样式。

    位置上下文同样如此。下例第一处 `{c.display()}` 会拿到外层上下文块，所以看不到 `{c.update(2)}` 的效果；而第二处 `{c.display()}` 拿到了内层上下文，所以能看到效果。
  ],
)

```example
#let c = counter("mycounter")
#c.update(1)
#context [
  #c.update(2)
  #c.display() \
  #context c.display()
]
```

= #babel(
  en: [Compiler iterations],
  zh-status: "proofread",
  zh: short-or-long[迭代编译][编译迭代次数],
) <compiler-iterations>
#babel(
  en: [
    To resolve contextual interactions, the Typst compiler processes your document multiple times. For instance, to resolve a `locate` call, Typst first provides a placeholder position, layouts your document and then recompiles with the known position from the finished layout. The same approach is taken to resolve counters, states, and queries. In certain cases, Typst may even need more than two iterations to resolve everything. While that's sometimes a necessity, it may also be a sign of misuse of contextual functions (e.g. of @state:caution[state]). If Typst cannot resolve everything within five attempts, it will stop and output the warning "document did not converge within five attempts."

    A very careful reader might have noticed that not all of the functions presented above actually make use of the current location. While `{counter(heading).get()}` definitely depends on it, `{counter(heading).at(<intro>)}`, for instance, does not. However, it still requires context. While its value is always the same _within_ one compilation iteration, it may change over the course of multiple compiler iterations. If one could call it directly at the top level of a module, the whole module and its exports could change over the course of multiple compiler iterations, which would not be desirable.
  ],
  zh-status: "proofread",
  zh: [
    为解析上下文交互，Typst编译器会多次处理文档。例如为解析一处`locate`调用，Typst会先填个占位位置，排版文档，然后再带着排版结果中确定了的位置重新编译。计数器、状态、query等也会如此解析。某些情况下，Typst甚至可能要迭代不止两次才能解析全部东西。尽管有时确需那么多次，但这往往是因为误用了上下文相关函数（例如@state:caution[误用状态]）。如果Typst试了五次仍未完成解析，会放弃并警告 document did not converge within five attempts。

    非常细心的读者可能会注意到，上面有些函数并未真正用到当前位置。`{counter(heading).get()}` 确实用到了，而 `{counter(heading).at(<intro>)}` 等其实没用到。不过这种情况仍需取得上下文，因为其值尽管在单次编译迭代内保持不变，但_跨越_多次编译迭代可能就变了。假如允许在某模块顶层直接这样调用，那么模块本身及其导出就可能在各次编译迭代中变化，并不可取。
    // 翻译时把`_within_`变通到`_跨越_`了。
  ],
)
