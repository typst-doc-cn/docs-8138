#import "/i18n-scope.typ": babel, note
#import "/components/index.typ": docs-category, scope

#let math-definitions = dictionary(math)
#let math-items(..keys) = {
  keys.pos().map(k => (k, math-definitions.at(k))).to-dict()
}

#show: docs-category.with(
  title: babel(
    en: "Math",
    zh-status: "proofread",
    zh: "数学",
  ),
  description: babel(
    en: "Documentation for math mode and the `math` module, which together enable high-quality math typesetting.",
    zh-status: "proofread",
    zh: "数学模式与`math`模块的文档，二者共同实现高质量数学排版。",
  ),
  category: "math",
  scope: scope(std, "math"),
  groups: (
    (
      name: "variants",
      title: babel(
        en: "Variants",
        zh-status: "proofread",
        zh: "变体",
      ),
      definitions: math-items("serif", "sans", "frak", "mono", "bb", "cal", "scr"),
      description: "Documentation for functions which allow switching to alternative math typefaces.",
      docs: [
        #babel(
          en: [
            Alternate typefaces within formulas.

            These functions are distinct from the @text function because math fonts contain multiple variants of each letter.

            These functions can be composed with @math:styles[math style functions]. The following shows all possible variants and styles for the default math font.
          ],
          zh-status: "proofread",
          zh: [
            在公式中切换一个字体的各种变体。

            这些函数与@text\函数不同，因为一个数学字体会给每个字母提供多种变体。

            这些函数可与@math:styles[数学样式函数]复合使用。以下展示了默认数学字体支持的所有变体与样式。
          ],
        )

        ```preview
        #set page(height: auto, width: auto, margin: 1em)

        #let fmt(variant) = {
          let grid = grid.with(gutter: 0.5em)

          let body = $variant(e^(i X))$
          let matrix = if variant == math.mono {
            $body$
          } else if variant in (math.frak, math.cal, math.scr) {
            $italic(body) thick bold(italic(body))$
          } else if variant == math.bb {
            grid(columns: 1, $italic(body)$, $upright(body)$)
          } else {
            grid(
              columns: 2,
              $italic(body)$, $bold(italic(body))$,
              $upright(body)$, $bold(upright(body))$,
            )
          }

          ([#variant], matrix)
        }

        #set align(horizon)
        #table(
          columns: 6,
          stroke: (x, y) => if calc.even(x) { (right: 0.5pt + gray) },
          align: (right, left),
          inset: (x: 0.25em, y: 0.25em),
          row-gutter: (0.5em, 1em),
          column-gutter: (0em, 2.5em) * 3,

          ..fmt(math.serif).map(table.cell.with(rowspan: 2)),
          ..fmt(math.cal),
          ..fmt(math.frak).map(table.cell.with(rowspan: 2)),
          ..fmt(math.scr),

          ..fmt(math.sans), ..fmt(math.bb), ..fmt(math.mono),
        )
        ```
      ],
    ),
    (
      name: "styles",
      title: babel(
        en: "Styles",
        zh-status: "proofread",
        zh: "样式",
      ),
      definitions: math-items("upright", "italic", "bold"),
      description: "Documentation for functions which allow switching to alternative math letterforms.",
      docs: [
        #babel(
          en: [
            Alternate letterforms within formulas.

            These functions are distinct from the @text function because math fonts contain multiple styles of each letter.

            As shown below, the @math.bold[`bold`] function can be used together with @math.italic[`italic`] or @math.upright[`upright`]. You may also use @math:variants[math variant functions] for alternative typefaces.
          ],
          zh-status: "proofread",
          zh: [
            // variants 和 styles 两页的函数都是切换 Unicode 码位，而 Typst 0.15.0 的更新日志还把 variants 页的`cal`称作 letterform。
            // 因此这里的 letterform 就变通翻译了。
            // 另可参考 justfont 口袋书：https://learn.justfont.com/pocketbook/basic-terminology/letterform
            在公式中切换一个字体的各种粗细与正斜样式。

            这些函数与@text\函数不同，因为一个数学字体会给每个字母提供多种样式。

            如下例所示，@math.bold[`bold`]函数可与@math.italic[`italic`]或@math.upright[`upright`]复合使用。此外，还可用@math:variants[数学变体函数]切换字体的各种变体。
          ],
        )

        ```preview
        #set page(height: auto, width: auto)
        #table(
          columns: 3,
          stroke: none,
          align: (right, center, center),

          table.hline(y: 1, stroke: 0.5pt + gray),
          table.vline(x: 1, stroke: 0.5pt + gray),

          [], [], [*bold*],
          ..for row in range(2) {
            let header = ([_italic_], [upright]).at(row)
            let body = ($e^(i X)$, $upright(e^(i X))$).at(row)
            (header, $body$, $bold(body)$)
          },
        )
        ```
      ],
    ),
    (
      name: "sizes",
      title: babel(
        en: "Sizes",
        zh-status: "proofread",
        zh: "字号",
      ),
      definitions: math-items("display", "inline", "script", "sscript"),
      description: "Documentation for functions which allow switching to alternative math text sizes.",
      docs: babel(
        en: [
          Forced size styles for expressions within formulas.

          These functions allow manual configuration of the size of equation elements to make them look as in a display/inline equation or as if used in a root or sub/superscripts.
        ],
        zh-status: "proofread",
        zh: [
          在公式中指定一段表达式的字号样式。

          用这些函数能手动控制公式元素的字号，例如强制按照独行公式或行内公式排版，或者强制采用给根指数与上下标设计的字形。
        ],
      ),
    ),
    (
      name: "underover",
      title: babel(
        en: "Under/Over",
        zh-status: "proofread",
        zh: "上下括注under/over",
      ),
      definitions: math-items(
        "underline",
        "overline",
        "underbrace",
        "overbrace",
        "underbracket",
        "overbracket",
        "underparen",
        "overparen",
        "undershell",
        "overshell",
      ),
      description: "Documentation for functions that add delimiters above or below parts of an equation.",
      docs: babel(
        en: [
          Delimiters above or below parts of an equation.

          The braces and brackets further allow you to add an optional annotation below or above themselves.

          These functions are intended specifically for adding delimiters. If you want to place two arbitrary parts of an equation over or under one another, without delimiters, use the @math.attach[`attach`] function instead.
        ],
        zh-status: "proofread",
        zh: [
          // lshort中文版译作「括号」，而这里特别译作「括注」。LaTeX的`\underbrace`就只是括号，用角标才能加注；而Typst的`underbrace()`是连括带注。
          标在公式中一段内容上方或下方的括号或横线。

          对于括号，还能在括号外加上可选的附注。

          注意这些函数都是连括带注。如果只想上下叠放公式中的两段内容，而不想括起来，那么请换用@math.attach[`attach`]函数。
        ],
      ),
    ),
    (
      name: "roots",
      title: babel(
        en: "Roots",
        zh-status: "proofread",
        zh: "根式",
      ),
      definitions: math-items("root", "sqrt"),
      description: "Documentation for functions that typeset mathematical roots.",
      docs: [
        #babel(
          en: [
            Square and non-square roots.
          ],
          zh-status: "proofread",
          zh: [
            平方根及任意次方根。
          ],
        )

        = #babel(en: [Example], zh-status: "proofread", zh: [示例]) <example>
        ```example
        $ sqrt(3 - 2 sqrt(2)) = sqrt(2) - 1 $
        $ root(3, x) $
        ```
      ],
    ),
    (
      name: "attach",
      title: babel(
        en: "Attach",
        zh-status: "proofread",
        zh: "角标attach",
      ),
      definitions: math-items("attach", "scripts", "limits"),
      description: "Documentation for functions that allows to precisely attach sub-, superscripts, and limits to parts of an equation.",
      docs: [
        #babel(
          en: [
            Subscript, superscripts, and limits.

            Attachments can be displayed either as sub/superscripts, or limits. Typst automatically decides which is more suitable depending on the base, but you can also control this manually with the `scripts` and `limits` functions.

            If you want the base to stretch to fit long top and bottom attachments (for example, an arrow with text above it), use the @math.stretch[`stretch`] function.
          ],
          zh-status: "proofread",
          zh: [
            上下标与极限。

            角标有两种形式，既可像常见上下标（sub/superscript）那样写在基干内容的右上方或右下方，又可像极限式（$lim$）的极限过程那样写在基干内容的正下方或正上方。Typst会根据基干内容自动选择更合适的形式，但您也可用`scripts`和`limits`函数手动控制。

            如需让基干内容随着正上方与正下方的角标自然拉长（例如箭头上方标一串字），请结合使用@math.stretch[`stretch`]函数。
          ],
        )

        = #babel(en: [Example], zh-status: "proofread", zh: [示例]) <example>
        ```example
        $ sum_(i=0)^n a_i = 2^(1+i) $
        ```

        = #babel(en: [Syntax], zh-status: "proofread", zh: [语法]) <syntax>
        #babel(
          en: [
            This function also has dedicated syntax for attachments after the base: Use the underscore (`_`) to indicate a subscript i.e. bottom attachment and the hat (`^`) to indicate a superscript i.e. top attachment.
          ],
          zh-status: "proofread",
          zh: [
            对于写在基干内容后的角标，此函数还有专用语法：脱字符（`^`）表示上标，即后文的`t`参数；下划线（`_`）表示下标，即后文的`b`参数。

            #note[
              【译注】头戴小尖帽，脚穿平底鞋。
            ]
          ],
        )
      ],
    ),
    (
      name: "lr",
      title: babel(
        en: "Left/Right",
        zh-status: "proofread",
        zh: "左右成对lr",
      ),
      definitions: math-items("lr", "mid", "abs", "norm", "floor", "ceil", "round"),
      description: "Documentation for functions that enable typesetting of matched, potentially scaled, delimiters.",
      docs: [
        #babel(
          en: [
            Delimiter matching.

            The `lr` function allows you to match two delimiters and scale them with the content they contain. While this also happens automatically for delimiters that match syntactically, `lr` allows you to match two arbitrary delimiters and control their size exactly. Apart from the `lr` function, Typst provides a few more functions that create delimiter pairings for absolute, ceiled, and floored values as well as norms.

            To prevent a delimiter from being matched by Typst, and thus auto-scaled, escape it with a backslash. To instead disable auto-scaling completely, use `{set math.lr(size: 1em)}`.
          ],
          zh-status: "proofread",
          zh: [
            匹配左右括号。

            用`lr`函数匹配两个括号后，括号会随括住的内容自然缩放。语法上成对的括号自动就有这种效果，不过用`lr`函数能把任意两个一般的定界符匹配起来，还能精确控制尺寸。除了`lr`函数，Typst还给几种固定的成对用法提供了专门函数，包括绝对值abs、向上取整ceil、向下取整floor、范数norm等。

            如需避免某个括号被Typst匹配而自动缩放，可用反斜杠将其转义。如需全篇禁用自动缩放，请设置 `{set math.lr(size: 1em)}`。
          ],
        )

        = #babel(en: [Example], zh-status: "proofread", zh: [示例]) <example>
        ```example
        $ [a, b/2] $
        $ lr(]sum_(x=1)^n], size: #50%) x $
        $ abs((x + y) / 2) $
        $ \{ (x / y) \} $
        #set math.lr(size: 1em)
        $ { (a / b), a, b in (0; 1/2] } $
        ```
      ],
    ),
    (
      name: "spaces",
      title: "Spaces",
      definitions: math-items("thin", "med", "thick", "quad", "wide"),
      description: "Documentation for math spaces.",
      docs: [
        Predefined mathematical spaces of various widths.
      ],
    ),
  ),
)

Typst has special @reference:syntax:math[syntax] and library functions to typeset mathematical formulas. Math formulas can be displayed inline with text or as separate blocks. They will be typeset into their own block if they start and end with at least one space (e.g. `[$ x^2 $]`).

= Variables <variables>
In math, single letters are always displayed as is. Multiple letters, however, are interpreted as variables and functions. To display multiple letters verbatim, you can place them into quotes and to access single letter variables, you can use the @reference:scripting:expressions[hash syntax].

```example
$ A = pi r^2 $
$ "area" = pi dot "radius"^2 $
$ cal(A) :=
    { x in RR | x "is natural" } $
#let x = 5
$ #x < 17 $
```

= Symbols <symbols>
Math mode makes a wide selection of @sym[symbols] like `pi`, `dot`, or `RR` available. Many mathematical symbols are available in different variants. You can select between different variants by applying @symbol[modifiers] to the symbol. Typst further recognizes a number of shorthand sequences like `=>` that approximate a symbol. When such a shorthand exists, the symbol's documentation lists it.

```example
$ x < y => x gt.eq.not y $
```

= Line Breaks <line-breaks>
Formulas can also contain line breaks. Each line can contain one or multiple _alignment points_ (`&`) which are then aligned.

```example
$ sum_(k=0)^n k
    &= 1 + ... + n \
    &= (n(n+1)) / 2 $
```

= Function calls <function-calls>
Math mode supports special function calls without the hash prefix. In these "math calls", the argument list works a little differently than in code:

- Within them, Typst is still in "math mode". Thus, you can write math directly into them, but need to use hash syntax to pass code expressions (except for strings, which are available in the math syntax).
- They support positional and named arguments, as well as argument spreading, but don't support trailing content blocks.
- They provide additional syntax for 2-dimensional argument lists. The semicolon (`;`) merges preceding arguments separated by commas into an array argument.

```example
$ frac(a^2, 2) $
$ vec(1, 2, delim: "[") $
$ mat(1, 2; 3, 4) $
$ mat(..#range(1, 5).chunks(2)) $
$ lim_x =
    op("lim", limits: #true)_x $
```

To write a verbatim comma or semicolon in a math call, escape it with a backslash. The colon on the other hand is only recognized in a special way if directly preceded by an identifier, so to display it verbatim in those cases, you can just insert a space before it.

Functions calls preceded by a hash are normal code function calls and not affected by these rules.

= Alignment <alignment>
When equations include multiple _alignment points_ (`&`), this creates blocks of alternatingly right- and left-aligned columns. In the example below, the expression `(3x + y) / 7` is right-aligned and `= 9` is left-aligned. The word "given" is also left-aligned because `&&` creates two alignment points in a row, alternating the alignment twice. `& &` and `&&` behave exactly the same way. Meanwhile, "multiply by 7" is right-aligned because just one `&` precedes it. Each alignment point simply alternates between right-aligned/left-aligned.

```example
$ (3x + y) / 7 &= 9 && "given" \
  3x + y &= 63 & "multiply by 7" \
  3x &= 63 - y && "subtract y" \
  x &= 21 - y/3 & "divide by 3" $
```

= Math fonts <math-fonts>
You can set the math font with a @reference:styling:show-rules[show-set rule] as demonstrated below. Note that only special OpenType math fonts are suitable for typesetting maths.

```example
#show math.equation: set text(font: "Pennstander Math")
$ sum_(i in NN) 1 + i $
```

= Math module <math-module>
All math functions are part of the `math` @reference:scripting:modules[module], which is available by default in equations. Outside of equations, they can be accessed with the `math.` prefix.

= Accessibility <accessibility>
To make math accessible, you must provide alternative descriptions of equations in natural language using the @math.equation.alt[`alt` parameter of `math.equation`]. For more information, see the @guides:accessibility:textual-representations[Textual Representations section of the Accessibility Guide].

```example
#math.equation(
  alt: "d S equals delta q divided by T",
  block: true,
  $ dif S = (delta q) / T $,
)
```

In the future, Typst will automatically make equations without alternative descriptions accessible in HTML and PDF 2.0 export.
