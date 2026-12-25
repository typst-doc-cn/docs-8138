#import "/i18n-scope.typ": babel
#import "/components/index.typ": docs-category

#show: docs-category.with(
  title: babel(
    en: "Introspection",
    zh-status: "proofread",
    zh: "内省",
  ),
  description: babel(
    en: "Documentation for functionality that enables interactions between different parts of a document.",
    zh-status: "proofread",
    zh: "关于文档各部分之间交互的文档。",
  ),
  category: "introspection",
)

#babel(
  en: [
    Interactions between document parts.

    This category is home to Typst's introspection capabilities: With the `counter` function, you can access and manipulate page, section, figure, and equation counters or create custom ones. Meanwhile, the `query` function lets you search for elements in the document to construct things like a list of figures or headers which show the current chapter title.

    Most of the functions are _contextual._ It is recommended to read the chapter on @reference:context[context] before continuing here.
  ],
  zh-status: "proofread",
  zh: [
    文档各部分之间的交互。

    这部分介绍Typst的内省功能：利用`counter`函数，可获取并修改页面、章节、图表、公式的计数器，也可自己另外定义计数器。而利用`query`函数，可从文档中查询元素，实现图表清单、在页眉显示本章标题等功能。

    本部分的函数大多_与上下文相关_。建议先阅读@reference:context[上下文]那章，读完再回这部分按需学习。
  ],
)
