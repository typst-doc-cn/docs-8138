#import "/i18n-scope.typ": babel
#import "/components/index.typ": docs-category

#show: docs-category.with(
  title: babel(
    en: "Visualize",
    zh-status: "proofread",
    zh: "绘图",
  ),
  description: babel(
    en: "Documentation for drawing and data visualization functionality.",
    zh-status: "proofread",
    zh: "绘图与数据可视化功能的文档。",
  ),
  category: "visualize",
)

#babel(
  en: [
    Drawing and data visualization.

    If you want to create more advanced visualizations, also have a look at the packages on #link("https://typst.app/universe/search/?category=visualization")[Typst Universe]. Popular visualization packages include #link("https://typst.app/universe/package/cetz")[CeTZ] for drawings and #link("https://typst.app/universe/package/lilaq")[Lilaq] for plots.
  ],
  zh-status: "proofread",
  zh: [
    绘图与数据可视化。

    如需画更复杂的图，可前往#link("https://typst.app/universe/search/?category=visualization")[Typst Universe]查找第三方包。例如一般图画可用#link("https://typst.app/universe/package/cetz/")[CeTZ]，而函数图象可用#link("https://typst.app/universe/package/lilaq")[Lilaq]。
    // 翻译时忽略了 popular 一词，因为它没什么信息量，而且是从中文翻译到英文时为符合英语语法而增加的。
    // https://github.com/typst/typst/pull/9119
  ],
)

= Accessibility <accessibility>
All shapes and paths drawn by Typst are automatically marked as @pdf.artifact[artifacts] to make them invisible to Assistive Technology (AT) during PDF export. However, their contents (if any) remain accessible.

If you are using the functions in this category to create an illustration with semantic meaning, make it accessible by wrapping it in a @figure function call. Use its @figure.alt[`alt` parameter] to provide an @guides:accessibility:textual-representations[alternative description].
