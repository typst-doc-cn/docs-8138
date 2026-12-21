#import "/i18n-scope.typ": *
#let live-item-data = resolve-lines((
  "FracElem": (
    11,
    [
      #babel(
        en: [
          A mathematical fraction.
        ],
      )

      = #babel(en: [Example]) <example>
      ```example
      $ 1/2 < (x+1)/2 $
      $ ((x+1)) / 2 = frac(a, b) $
      ```

      = #babel(en: [Syntax]) <syntax>
      #babel(
        en: [
          This function also has dedicated syntax: Use a slash to turn neighbouring
          expressions into a fraction. Multiple atoms can be grouped into a single
          expression using round grouping parentheses. Such parentheses are removed
          from the output, but you can nest multiple to force them.
        ],
      )
    ],
  ),
  "FracElem::num": (
    15,
    babel(
      en: [
        The fraction's numerator.
      ],
    ),
  ),
  "FracElem::denom": (
    4,
    babel(
      en: [
        The fraction's denominator.
      ],
    ),
  ),
  "FracElem::style": (
    4,
    [
      #babel(
        en: [
          How the fraction should be laid out.
        ],
      )

      #example(
        title: "Styles",
        ```
        $ frac(x, y, style: "vertical") $
        $ frac(x, y, style: "skewed") $
        $ frac(x, y, style: "horizontal") $
        ```,
      )

      #example(
        title: "Setting the default",
        ```
        #set math.frac(style: "skewed")
        $ a / b $
        ```,
      )

      #example(
        title: "Handling of grouping parentheses",
        ```
        // Grouping parentheses are removed.
        #set math.frac(style: "vertical")
        $ (a + b) / b $

        // Grouping parentheses are removed.
        #set math.frac(style: "skewed")
        $ (a + b) / b $

        // Grouping parentheses are retained.
        #set math.frac(style: "horizontal")
        $ (a + b) / b $
        ```,
      )

      #example(
        title: "Different styles in inline vs block equations",
        ```
        // This changes the style for inline equations only.
        #show math.equation.where(block: false): set math.frac(style: "horizontal")

        This $(x-y)/z = 3$ is inline math, and this is block math:
        $ (x-y)/z = 3 $
        ```,
      )

      #example(
        title: "Use LaTeX-like convention",
        ```
        // Change the default style.
        #set math.frac(style: "horizontal")
        // Define a shorthand with the original style.
        #let frac = math.frac.with(style: "vertical")

        $ p/q = frac(p, q) $

        // The shadowed definition can still be accessed.
        #assert.eq($p/q$, $std.math.frac(p, q)$)
        ```,
      )
    ],
  ),
  "BinomElem": (
    92,
    [
      #babel(
        en: [
          A binomial coefficient.

          To calculate the value of a binomial coefficient, use @calc.binom.

          This uses the same vertical and delimiter spacing as the @math.atop[`atop`]
          element.

          Can also render a multinomial coefficient by passing more than two
          expressions.
        ],
      )

      = #babel(en: [Example]) <example>
      ```example
      >>> #set page(width: auto)
      $ binom(n, k) = n! / (k!(n-k)!) $

      $
        binom(n, k_1,  k_2,  dots.c, k_m)
         = n! / (k_1 ! k_2 ! dots.c  k_m !)
      $
      ```
      #babel(
        en: [
          // FUTURE: Remove the spaces before the factorials once attachment
          // precedence is updated.
        ],
      )
    ],
  ),
  "BinomElem::upper": (
    24,
    babel(
      en: [
        The upper index, the number of items to choose from.
      ],
    ),
  ),
  "BinomElem::lower": (
    4,
    babel(
      en: [
        The lower index, the number of items to choose.

        If multiple expressions are given, renders the multinomial coefficient
        by adding commas between them.
      ],
    ),
  ),
  "AtopElem": (
    17,
    [
      #babel(
        en: [
          Renders one expression on top of another.
        ],
      )

      #let stirling-notation = "https://en.wikipedia.org/wiki/Stirling_number#Notation"

      #babel(
        en: [
          This element is designed to render notations such as
          #link(stirling-notation)[Stirling Numbers] that should have a similar layout
          between two expressions as @math.frac[fractions] or @math.binom[binomials],
          but without a predefined semantic meaning.
        ],
      )

      = #babel(en: [Examples]) <examples>
      #example(
        title: [Using atop directly in math],
        open: true,
        ```
        >>> #set page(width: 120pt)
        $ atop(a, b) $
        ```,
      )

      #example(
        title: [Defining a function for Stirling notation],
        open: true,
        ```
        >>> #set page(width: 120pt)
        #let stirling(n, k, kind: 1) = {
          if kind == 1 {
            math.atop(n, k, delim: "[")
          } else if kind == 2 {
            math.atop(n, k, delim: "{")
          }
        }

        $ c(n,k) = stirling(n, k) \
          S(n,k) = stirling(n, k, kind: #2) $
        ```,
      )
    ],
  ),
  "AtopElem::upper": (
    38,
    babel(
      en: [
        The upper expression.
      ],
    ),
  ),
  "AtopElem::lower": (
    4,
    babel(
      en: [
        The lower expression.
      ],
    ),
  ),
  "AtopElem::delim": (
    4,
    [
      #babel(
        en: [
          The delimiter to use.

          Can be a single character specifying the left delimiter, in which case
          the right delimiter is inferred. Otherwise, can be an array containing a
          left and a right delimiter.
        ],
      )

      #example(
        title: "Basic usage",
        ```
        >>> #set page(width: auto)
        $ atop(1, 2, delim: #("{", ")")) $

        #set math.atop(delim: sym.chevron)
        $ atop(3, 4) $
        ```,
      )

      #babel(
        en: [
          This parameter may produce nicer delimiter spacing than wrapping `atop`
          in an @math.lr[`lr`] element:
        ],
      )

      #example(
        title: "Spacing compared to lr",
        ```
        >>> #set page(width: auto)
        $
          atop(1/2 x, y, delim: #("(", "]"))
          space
          lr(\( atop(1/2 x, y) \])
        $
        ```,
      )
    ],
  ),
))
