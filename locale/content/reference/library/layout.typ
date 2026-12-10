#import "/i18n-scope.typ": babel
#import "/components/index.typ": docs-category

#show: docs-category.with(
  title: babel(
    en: "Layout",
    zh-status: "proofread",
    zh: "布局",
  ),
  description: babel(
    en: "Documentation for layout functionality that enables to precisely define how elements should be arranged on a page.",
    zh-status: "proofread",
    zh: "关于布局功能的文档，利用这些功能可精确控制元素在页面上如何排布。",
  ),
  category: "layout",
)

#babel(
  en: [
    Arranging elements on the page in different ways.

    By combining layout functions, you can create complex and automatic layouts.
  ],
  zh-status: "proofread",
  zh: [
    在页面上按各种方式排布元素。

    组合使用这些布局函数，可以实现复杂而自动化的布局。
  ],
)
