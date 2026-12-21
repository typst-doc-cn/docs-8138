#import "/i18n-scope.typ": *
#let live-item-data = resolve-lines((
  "FormElem": (
    31,
    [
      #babel(
        en: [
          A form with interactive and fillable fields.

          Form fields provide a way for users to interact with your document. For
          example, a user can fill in a textbox with their name or indicate their
          dietary restrictions using checkboxes. Typst supports many field types
          across both PDF and HTML, such as @form.button[buttons],
          @form.checkbox[checkboxes], @form.radio-group[radio buttons],
          @form.textbox[textboxes], @form.choice[dropdowns], and
          @form.choice[listboxes]. When exporting to PDF, @form.signature[signature
            fields] are also supported. For a hands-on explanation of all the ways you
          can use and customize form fields in Typst, check out the @guides:forms[Form
            Guide].

          All form fields in a Typst document must be enclosed within a @form element.
          You can have multiple forms in the same document. This is particularly
          relevant when your form can be @form.target[submitted], as all fields in a
          given form are submitted together.
        ],
      )

      = #babel(en: [Example]) <example>
      #babel(
        en: [
          The example below demonstrates creating a simple form with various form
          fields. However, this example and the other ones on this page are not
          interactive.
        ],
      )

      ```example
      #form[
        #form.label(<name>)[Name:]
        #form.textbox() <name>

        Food preferences:
        #grid(
          columns: 2,
          gutter: 0.4em,
          align: horizon,
          [#form.checkbox() <meat>],
          form.label(<meat>)[Meat],
          [#form.checkbox() <vegetarian>],
          form.label(<vegetarian>)[Vegetarian],
          [#form.checkbox() <vegan>],
          form.label(<vegan>)[Vegan],
          [#form.checkbox() <lactose>],
          form.label(<lactose>)[Lactose-free],
          [#form.checkbox() <gluten>],
          form.label(<gluten>)[Gluten-free],
        )
      ]
      ```

      = #babel(en: [Accessibility]) <accessibility>
      #babel(
        en: [
          Form fields need extra information to be properly consumed by users of
          Assistive Technology (AT). You can describe a form field with the
          @form.label element, which is visible to sighted users and announced for
          users of AT. We strongly recommend that all fields have an associated
          @form.label.

          There is one exception: @form.radio-group[Radio groups] cannot be described
          with a @form.label and must instead use the group's
          @form.radio-group.title[`title`] argument.

          When exporting to @pdf.standard:pdf-ua[PDF/UA], @pdf.standard:pdf-a[
            PDF/A-1a, PDF/A-2a, or PDF/A-3a], all fields, except for @form.button, and
          radio groups must have a description via a @form.label or
          @form.radio-group.title[`title`], respectively. Typst will emit an error if
          any description is missing.
        ],
      )

      = #babel(en: [Compatibility]) <compatibility>
      #babel(
        en: [
          Not all PDF readers have full support for all interactive forms features.
          The following compatibility table shows which features are available in each
          reader we tested, and when exporting to HTML. While testing, we used these
          PDF readers:
          - Adobe Acrobat Reader (version 2026.3.22110)
          - Pdfium (Chrome 158)
          - PDF.js (Firefox 161)
          - Foxit Reader (version 2026.2.1.39815)
          - Poppler (version 26.11.0; Okular 26.08.3 & GNOME Papers 51.1)
          - Apple Quartz (Preview, Safari; macOS Golden Gate 27.2.1)
        ],
      )

      #let yes = text(font: "Twitter Color Emoji", emoji.checkmark)
      #let partial = text(font: "Twitter Color Emoji", emoji.warning)
      #let no = text(font: "Twitter Color Emoji", emoji.crossmark)

      #docs-table(
        table.header[][Acrobat][Pdfium][PDF.js][Foxit][Poppler][Apple][HTML],
        [@form.target[Submission] in FDF],
        yes,
        yes,
        no,
        [#yes#footnote[
            Foxit Reader incorrectly sends a
            `Content-Type: application/x-www-form-urlencoded` header for FDF and
            PDF. When submitting in XFDF, it correctly sends
            `Content-Type: application/vnd.adobe.xfdf`.] <foxit-submission>
        ],
        no,
        no,
        no,

        [@form.target[Submission] in XFDF or PDF],
        yes,
        no,
        no,
        [#yes#footnote(<foxit-submission>)],
        no,
        no,
        no,

        [@form.target[Submission] in URL encoded],
        yes,
        no,
        no,
        yes,
        no,
        no,
        yes,

        [@form.target[Submission] in multipart or plain text],
        no,
        no,
        no,
        no,
        no,
        no,
        yes,

        [Handle @form.target[submission] response],
        yes,
        no,
        no,
        yes,
        no,
        no,
        yes,

        [@form.button.action[Reset fields] button],
        yes,
        yes,
        yes,
        yes,
        [#partial#footnote[Okular resets fields when a reset button is clicked,
            but GNOME Papers does not.]],
        no,
        yes,

        [@form.widget.state[Hover/down appearances]],
        [#yes#footnote[Acrobat overlays its own controls on top of checkboxes and
            radio buttons, so hover/down appearances might not be used in some
            circumstances.]],
        [#partial#footnote[Hover/down states are supported on checkboxes and
            radio buttons, but not on regular buttons.] <btn-hover>],
        no,
        [#partial#footnote(<btn-hover>)],
        no,
        [#partial#footnote[Hover is not supported at all, and down only partially
            works in checkboxes and radio buttons.]],
        no,

        [Text styles in textboxes and choice fields],
        yes,
        yes,
        yes,
        yes,
        yes,
        no,
        no,

        [Horizontal alignment in textboxes and choice fields],
        yes,
        no,
        no,
        yes,
        yes,
        no,
        no,

        [@form.choice[Listbox] fields],
        yes,
        yes,
        yes,
        yes,
        yes,
        [#no#footnote[Listboxes become invisible when clicked, and are therefore
            unusable.]],
        no,

        [@form.textbox.kind[Fixed-width textboxes]],
        yes,
        yes,
        yes,
        yes,
        yes,
        [#partial#footnote[Characters are left-aligned instead of center-aligned
            within their cell.]],
        no,

        [@form.textbox.placeholder[Placeholder in textboxes]],
        no,
        no,
        no,
        no,
        no,
        no,
        yes,

        [@form.signature[Signature fields]],
        yes,
        no,
        no,
        yes,
        yes,
        [#partial#footnote[Visual signatures only. Cryptographic signatures not
            supported.]],
        no,
      )

      #babel(
        en: [
          Everything else is fully supported in all readers and in HTML.
        ],
      )
    ],
  ),
  "FormElem::body": (
    156,
    babel(
      en: [
        The fields belonging to this form, along with any surrounding content.

        It is not possible to have nested forms. Therefore, the body of a form
        must not contain another form.
      ],
    ),
  ),
  "FormElem::target": (
    7,
    [
      #babel(
        en: [
          Where to submit this form when a @form.button with a
          @form.button.action[submit action] is pressed. Only the fields within
          this form are submitted.

          Can either be a URL as a string, or a dictionary with the following
          fields:
          - `url` (required): The URL where the form data is to be submitted. Can
            also be a relative path when exporting to HTML.
          - `content-type` (optional, default `{auto}`): The format to submit form
            data in. Can be one of the formats in the table below. When set to
            `{auto}`, `{"fdf"}` is used for PDF export and `{"url-encoded"}` is
            used for HTML export.
            #docs-table(
              table.header[Variant][Details],
              [`{"url-encoded"}`],
              [URL-encoded form data (`application/x-www-form-urlencoded`), as
                specified in
                #link("https://url.spec.whatwg.org/#application/x-www-form-urlencoded")[Section 5 of the WHATWG URL Living Standard].],
              [`{"multipart"}`],
              [Multipart form data (`multipart/form-data`), as specified in
                #link("https://www.rfc-editor.org/info/rfc7578/")[RFC 7578].],
              [`{"plain"}`],
              [Human-readable plain-text, as specified in
                #link("https://html.spec.whatwg.org/multipage/form-control-infrastructure.html#plain-text-form-data")[ Section 4.10.22.9 of the WHATWG HTML Living Standard].],
              [`{"fdf"}`],
              [_Forms Data Format_, as specified in Section 12.7.8 of the
                #link("https://pdfa.org/resource/iso-32000-2/")[
                  PDF 2.0 (ISO 32000-2:2020) specification].],
              [`{"xfdf"}`],
              [_XML-based Forms Data Format_, as specified by
                #link("https://pdfa.org/resource/iso-19444-xfdf/")[
                  ISO 19444-1:2019].],
              [`{"pdf"}`],
              [The PDF file itself, with the form fields filled out.],
            )
          - `method` (optional, default `{"post"}`): The HTTP method to use when
            submitting form data. Can be one of `{"post"}` or `{"get"}`. Only
            `{"post"}` is supported in paged export.

          We highly recommend explicitly setting each form field's name when you
          expect the form to be submitted. Otherwise, some fields won't be
          submitted at all in HTML and will have auto-generated names in PDF.
          Auto-generated names may differ across Typst versions.
        ],
      )

      ```typ
      #form(
        target: (
          url: "https://example.com/submission",
          content-type: "multipart",
          method: "post",
        )
      )[..]
      ```
    ],
  ),
  "FormButton": (
    205,
    [
      #babel(
        en: [
          An interactive button.

          A button can perform an action when clicked, such as resetting all fields in
          a form to their default values, or submitting the form. In HTML, you may
          also add your own click listener via JavaScript.
        ],
      )

      ```example
      >>> #form[
      #form.button(action: "reset")[Reset Fields]
      >>> ]
      ```

      === #babel(en: [Styling]) <button-styling>
      #babel(
        en: [
          Buttons can be styled by a show rule targeting @form.widget. The button's
          default show rule contains three widgets, depending on the
          @form.widget.state[interactivity state] of the button.
        ],
      )

      ```example
      >>> #form[
      #show form.button: it => {
        show form.widget: ellipse(
          fill: aqua,
          it.body,
        )
        it
      }
      #form.button[Click me!]
      >>> ]
      ```

      #babel(
        en: [
          The table below shows the available selectors you can use to style the
          @form.widget[widgets] of buttons:
        ],
      )

      #docs-table(
        table.header[State][Selector],
        [_Any_],
        `{form.widget}`,
        [Normal],
        `{form.widget.where(state: "normal")}`,
        [Hovered],
        `{form.widget.where(state: "hovered")}`,
        [Down],
        `{form.widget.where(state: "down")}`,
      )

      #babel(
        en: [
          Alternatively, you can use show-set rules to style the existing @rect that
          encloses the button:
        ],
      )

      ```example
      >>> #form[
      #show form.button: set rect(
        fill: aqua,
        stroke: blue,
        radius: 5pt,
      )
      #form.button[Click me!]
      >>> ]
      ```
    ],
  ),
  "FormButton::body": (
    56,
    babel(
      en: [
        The label of this button.
      ],
    ),
  ),
  "FormButton::name": (
    4,
    babel(
      en: [
        The name of this field.

        If `{auto}`, will be automatically generated as `{"field-<n>"}` when
        exporting to PDF.
      ],
    ),
  ),
  "FormButton::action": (
    6,
    babel(
      en: [
        The action that is triggered when this button is clicked, if any.

        When set to `{"submit"}`, the surrounding form must have a
        @form.target[target].

        In HTML, you can set this to `{none}` and then use custom JavaScript to
        set your own click listener that performs another action instead.
      ],
    ),
  ),
  "FormButton::disabled": (
    9,
    babel(
      en: [
        Whether this button is disabled. When `{true}`, interacting with it does
        not trigger any action.
      ],
    ),
  ),
  "FormButton::width": (
    4,
    babel(
      en: [
        The button's width.

        When `{auto}`, the button will expand with its content.
      ],
    ),
  ),
  "FormButton::height": (
    5,
    babel(
      en: [
        The button's height.

        When `{auto}`, the button will expand with its content.
      ],
    ),
  ),
  "FormCheckbox": (
    49,
    [
      #babel(
        en: [
          An interactive checkbox.

          A checkbox can be used for binary choices, for example "yes" and "no".
          Checkboxes are toggled on and off when clicked.
        ],
      )

      ```example
      >>> #form[
      #form.checkbox(checked: false)
      #form.checkbox(checked: true)
      >>> ]
      ```

      === #babel(en: [Styling]) <checkbox-styling>
      #babel(
        en: [
          Like @form.button:button-styling[buttons], checkboxes can be styled through
          a show rule targeting @form.widget. The checkbox's default show rule
          contains 6 widgets, depending on whether it is checked and the
          @form.widget.state[interactivity state] it is in.

          The table below shows some of the available selectors you can use to style
          the @form.widget[widgets] of checkboxes:
        ],
      )

      #docs-table(
        table.header[Checked][State][Selector],
        [No],
        [_Any_],
        `{form.widget.where(checked: false)}`,
        [No],
        [Normal],
        `{form.widget.where(checked: false, state: "normal")}`,
        [No],
        [Hovered],
        `{form.widget.where(checked: false, state: "hovered")}`,
        [No],
        [Down],
        `{form.widget.where(checked: false, state: "down")}`,
        [Yes],
        [_Any_],
        `{form.widget.where(checked: true)}`,
        [Yes],
        [Normal],
        `{form.widget.where(checked: true, state: "normal")}`,
        [Yes],
        [Hovered],
        `{form.widget.where(checked: true, state: "hovered")}`,
        [Yes],
        [Down],
        `{form.widget.where(checked: true, state: "down")}`,
      )

      #babel(
        en: [
          By default, the checkmark symbol in the checked widgets uses the font
          `DejaVu Sans Mono` to ensure a consistent appearance regardless of available
          fonts. You can change this behavior by replacing the contents of the widget
          using a show rule, or by explicitly setting the font of the symbol through a
          show-set rule, as demonstrated below:
        ],
      )

      ```example
      >>> #form[
      #table(
        columns: 2,
        [DejaVu Sans Mono], form.checkbox(checked: true),
        [New Computer Modern Math], {
          show form.checkbox: it => {
            show sym.checkmark: set text(font: "New Computer Modern Math")
            it
          }
          form.checkbox(checked: true)
        },
      )
      >>> ]
      ```
    ],
  ),
  "FormCheckbox::name": (
    56,
    babel(
      en: [
        The name of this field.

        If `{auto}`, will be automatically generated as `{"field-<n>"}` when
        exporting to PDF.
      ],
    ),
  ),
  "FormCheckbox::checked": (
    6,
    babel(
      en: [
        Whether this checkbox is checked by default.
      ],
    ),
  ),
  "FormCheckbox::required": (
    3,
    babel(
      en: [
        Whether this checkbox is required and must be checked.
      ],
    ),
  ),
  "FormCheckbox::disabled": (
    3,
    babel(
      en: [
        Whether this checkbox is read-only. When `{true}`, clicking on it does
        not toggle it.
      ],
    ),
  ),
  "FormCheckbox::width": (
    4,
    babel(
      en: [
        The checkbox's width.

        When `{auto}`, the width defaults to `{0.8em}` when exporting to a paged
        format, and is unset when exporting to HTML.
      ],
    ),
  ),
  "FormCheckbox::height": (
    6,
    babel(
      en: [
        The checkbox's height.

        When `{auto}`, the height defaults to `{0.8em}` when exporting to a paged
        format, and is unset when exporting to HTML.
      ],
    ),
  ),
  "FormRadioGroup": (
    25,
    [
      #babel(
        en: [
          A group of radio buttons.

          Radio groups can be used for exclusive choices. In a group of radio buttons,
          at most one button can be selected at a time, that is, when selecting one
          option, all other options are automatically unselected.
        ],
      )

      ```example
      >>> #form[
      #form.radio-group(
        title: [Best typesetting software?],
        selected: <typst>,
        grid(
          columns: 2,
          gutter: 0.4em,
          align: horizon,
          [#form.radio() <typst>],
          form.label(<typst>)[Typst],
          [#form.radio() <latex>],
          form.label(<latex>)[LaTeX],
          [#form.radio() <indd>],
          form.label(<indd>)[InDesign],
        )
      )
      >>> ]
      ```
    ],
  ),
  "FormRadioGroup::body": (
    27,
    babel(
      en: [
        The radio buttons belonging to this group, along with any surrounding
        content.
      ],
    ),
  ),
  "FormRadioGroup::name": (
    5,
    babel(
      en: [
        The name of this field.

        If `{auto}`, will be automatically generated as `{"field-<n>"}` when
        exporting to both PDF and HTML.
      ],
    ),
  ),
  "FormRadioGroup::selected": (
    6,
    babel(
      en: [
        A label pointing to the radio button that is selected by default.
      ],
    ),
  ),
  "FormRadioGroup::required": (
    3,
    babel(
      en: [
        Whether this radio group is required and one of the options must be
        selected.
      ],
    ),
  ),
  "FormRadioGroup::title": (
    4,
    babel(
      en: [
        The title of this radio group.

        In PDF, this is also used as the @form:accessibility[alternative
          description] for this field. In HTML, this becomes the `<legend>`
        element of the `<fieldset>`.
      ],
    ),
  ),
  "FormRadioGroup::disabled": (
    7,
    babel(
      en: [
        Whether this radio group is read-only. When `{true}`, clicking on one of
        its buttons does not change the selected option.
      ],
    ),
  ),
  "FormRadioButton": (
    103,
    [
      #babel(
        en: [
          An interactive radio button.

          Must appear inside of a @form.radio-group[radio group].
        ],
      )

      === #babel(en: [Styling]) <radio-styling>
      #babel(
        en: [
          Like regular @form.button:button-styling[buttons], radio buttons can be
          styled through a show rule targeting @form.widget. The radio button's
          default show rule contains 6 widgets, depending on whether it is selected
          and the @form.widget.state[interactivity state] it is in.

          The table below shows some of the available selectors you can use to style
          the @form.widget[widgets] of radio buttons:
        ],
      )

      #docs-table(
        table.header[Selected][State][Selector],
        [No],
        [_Any_],
        `{form.widget.where(checked: false)}`,
        [No],
        [Normal],
        `{form.widget.where(checked: false, state: "normal")}`,
        [No],
        [Hovered],
        `{form.widget.where(checked: false, state: "hovered")}`,
        [No],
        [Down],
        `{form.widget.where(checked: false, state: "down")}`,
        [Yes],
        [_Any_],
        `{form.widget.where(checked: true)}`,
        [Yes],
        [Normal],
        `{form.widget.where(checked: true, state: "normal")}`,
        [Yes],
        [Hovered],
        `{form.widget.where(checked: true, state: "hovered")}`,
        [Yes],
        [Down],
        `{form.widget.where(checked: true, state: "down")}`,
      )

      #babel(
        en: [
          Unlike regular buttons, the radio buttons' default show rule uses @circle
          instead of @rect, so you should target `circle` in the show rules you write.
        ],
      )
    ],
  ),
  "FormRadioButton::value": (
    29,
    babel(
      en: [
        The value of the radio group when this option is selected.

        If `{auto}`, it is automatically generated on PDF export as
        `{"option-<n>"}`.
      ],
    ),
  ),
  "FormRadioButton::width": (
    6,
    babel(
      en: [
        The radio button's width.

        When `{auto}`, the width defaults to `{0.8em}` when exporting to a paged
        format, and is unset when exporting to HTML.
      ],
    ),
  ),
  "FormRadioButton::height": (
    6,
    babel(
      en: [
        The radio button's height.

        When `{auto}`, the height defaults to `{0.8em}` when exporting to a paged
        format, and is unset when exporting to HTML.
      ],
    ),
  ),
  "FormTextbox": (
    75,
    [
      #babel(
        en: [
          A free-form text input.

          A textbox can be used when you want the user to input arbitrary text into a
          field, and it comes in three variants:

          - *Single-line,* where the value cannot contain line breaks;
          - *Multi-line,* where the value can span more than one line, ideal for long
            descriptions; and
          - *Fixed-width,* where the textbox is divided into sections of equal width
            that take a single character each, ideal for text that is always the same
            length.
        ],
      )

      ```example
      >>> #form[
      >>> #set form.textbox(width: 100%)
      // Single-line
      #form.label(<name>)[Name:]
      #form.textbox() <name>

      // Multi-line
      #form.label(<about>)[About:]
      #form.textbox(kind: "multi-line") <about>

      // Fixed-width
      #form.label(<id>)[ID number:]
      #form.textbox(
        kind: "fixed-width",
        max-length: 9,
      ) <id>
      >>> ]
      ```

      === #babel(en: [Styling]) <textbox-styling>
      #babel(
        en: [
          By default, Typst encloses the textbox in a @rect, and sets its
          @rect.stroke[stroke] depending on the @form.textbox.kind[textbox's variant].
          You can customize this rectangle through a show-set rule:
        ],
      )

      ```example
      >>> #form[
      >>> #set form.textbox(width: 100%)
      #show form.textbox: set rect(stroke: (bottom: 1pt + blue))
      #form.textbox()
      >>> ]
      ```

      #babel(
        en: [
          In the case of fixed-width textboxes, Typst additionally draws vertical
          separators between the characters. These lines are drawn with the
          rectangle's stroke, when all sides have the same stroke. If you change the
          rectangle's stroke in such a way that it is no longer uniform on all sides,
          Typst will not draw these vertical separators.

          Furthermore, when exporting to PDF, Typst will emit styling to inform the
          PDF reader which @text.font[font], @text.size[text size], @text.fill[text
            color], @text.weight[text weight], @text.style[text style], and @alignment[
            horizontal alignment] to use. However, please note that not all PDF readers
          respect all styles, and so your document should not depend on this for
          readability.

          To set which styles Typst will emit for textboxes, you can use a show-set
          rule as such:
        ],
      )

      ```typ
      #show form.textbox: set text(size: 12pt, weight: "bold")
      ```

      #babel(
        en: [
          Finally, the textbox contains only one @form.widget, which can be styled
          through a show rule.
        ],
      )

      === #babel(en: [Compatibility]) <textbox-compatibility>
      #babel(
        en: [
          Typst will not embed the current font in the emitted PDF, but instead choose
          a replacement font out of the standard PDF fonts, depending on whether your
          font is sans-serif, serif, or monospace. Since Typst relies on standard PDF
          fonts, textboxes can only be used on PDF 1.4 through 1.7, and Typst will
          throw an error when exporting to PDF 2.0.
        ],
      )
    ],
  ),
  "FormTextbox::name": (
    76,
    babel(
      en: [
        The name of this field.

        If `{auto}`, will be automatically generated as `{"field-<n>"}` when
        exporting to PDF.
      ],
    ),
  ),
  "FormTextbox::value": (
    6,
    babel(
      en: [
        The default value of this field.
      ],
    ),
  ),
  "FormTextbox::kind": (
    3,
    babel(
      en: [
        The kind of this textbox.
      ],
    ),
  ),
  "FormTextbox::required": (
    3,
    babel(
      en: [
        Whether it is mandatory to fill out this field (i.e., it cannot be
        empty).
      ],
    ),
  ),
  "FormTextbox::max_length": (
    4,
    babel(
      en: [
        The max length, in characters, of the value of this field.
      ],
    ),
  ),
  "FormTextbox::placeholder": (
    3,
    babel(
      en: [
        The placeholder text to show when the textbox is empty.

        Only supported in HTML export.
      ],
    ),
  ),
  "FormTextbox::disabled": (
    5,
    babel(
      en: [
        Whether this textbox field is read-only. When `{true}`, it is not
        possible to change the text in the textbox.
      ],
    ),
  ),
  "FormTextbox::spellcheck": (
    4,
    babel(
      en: [
        Whether the spellchecker should be enabled when filling out this field.

        When set to `{auto}`, it is enabled in PDF export, and respects the
        browser defaults in HTML. In HTML export, this also controls text auto
        correction.
      ],
    ),
  ),
  "FormTextbox::width": (
    7,
    babel(
      en: [
        The field's width.

        When `{auto}`, the width defaults to:
        - `{18em}` if this is a single-line or fixed-width field and when
          exporting to a paged format;
        - `{100%}` if this is a multi-line field and when exporting to a paged
          format; or
        - unset when exporting to HTML.
      ],
    ),
  ),
  "FormTextbox::height": (
    10,
    babel(
      en: [
        The field's height.

        When `{auto}`, the height defaults to:
        - sizing according to the current font and text size if this is a
          single-line field and when exporting to a paged format;
        - `{5em}` if this is a multi-line field and when exporting to a paged
          format; or
        - unset when exporting to HTML.
      ],
    ),
  ),
  "FormChoice": (
    74,
    [
      #babel(
        en: [
          A dropdown or listbox field.

          Choice fields can be used when a user is expected to select from a
          pre-defined list of options. This field comes in two variants: A dropdown,
          where only one option can be selected at a time, or a listbox where
          selecting multiple options is allowed.
        ],
      )

      ```example
      >>> #form[
      #let options = (
        "Chocolate", "Vanilla",
        "Raspberry", "Strawberry",
      )

      // Dropdown
      #form.choice(
        options: options,
        value: "Chocolate",
      )

      // Listbox
      #form.choice(
        options: options,
        multiple: true,
        value: ("Chocolate", "Raspberry"),
      )
      >>> ]
      ```

      === #babel(en: [Styling]) <choice-styling>
      #babel(
        en: [
          PDF does not provide sufficient control over how readers will present choice
          fields to the user. Typst provides default styles in a best-effort basis,
          but most of these styles will be discarded when the user interacts with the
          choice field.

          Regardless, all of the @form.textbox:textbox-styling[styling considerations
            for textboxes] also apply to choice fields, including PDF 2.0 limitations.
          Likewise, choice fields only have one @form.widget in their default show
          rule.
        ],
      )
    ],
  ),
  "FormChoice::name": (
    41,
    babel(
      en: [
        The name of this field.

        If `{auto}`, will be automatically generated as `{"field-<n>"}` when
        exporting to PDF.
      ],
    ),
  ),
  "FormChoice::multiple": (
    6,
    babel(
      en: [
        Whether this field allows multiple options to be selected at the same
        time.

        - When `{false}`, this field is displayed as a dropdown.
        - When `{true}`, this field is displayed as a listbox.
      ],
    ),
  ),
  "FormChoice::options": (
    7,
    [
      #babel(
        en: [
          The available options on this field.

          - If given a dictionary, the keys correspond to the value of each option,
            while the values correspond to the user-facing display name as a
            string (or `{auto}` to use the value as the display name).
          - If given an array, its elements are treated as both the value of the
            option and its display name.
        ],
      )

      #example(
        title: "Give an array of strings",
        ```
        >>> #form[
        #form.choice(
          options: ("red-car", "blue-car"),
          value: "red-car",
        )
        >>> ]
        ```,
      )

      #example(
        title: "Give a dictionary mapping to a display name",
        ```
        >>> #form[
        #form.choice(
          options: (
            "red-car": "Red Car",
            "blue-car": "Blue Car",
          ),
          value: "red-car",
        )
        >>> ]
        ```,
      )

      #babel(
        en: [
          In HTML, when @form.choice.value[`value`] is unset, the browser will
          automatically select the first option. If you do not want any option to
          be selected, add an option with an empty string (`{""}`) as its value as
          the first element of this array or dictionary. You can set
          @form.choice.required[`required`] to `{true}` to prevent this empty
          option from being submitted.
        ],
      )
    ],
  ),
  "FormChoice::value": (
    43,
    babel(
      en: [
        The default value of this field.

        Can be an array of strings if @form.choice.multiple[`multiple`] is
        `{true}`. All entries must be present in @form.choice.options[`options`].
      ],
    ),
  ),
  "FormChoice::required": (
    6,
    babel(
      en: [
        Whether it is mandatory to fill out this field (i.e., it cannot be
        empty).
      ],
    ),
  ),
  "FormChoice::disabled": (
    4,
    babel(
      en: [
        Whether this choice field is read-only. When `{true}`, the selected
        option(s) cannot be changed.
      ],
    ),
  ),
  "FormChoice::width": (
    4,
    babel(
      en: [
        The field's width.

        When `{auto}`, the width defaults to `{10em}` when exporting to a paged
        format, and is unset when exporting to HTML.
      ],
    ),
  ),
  "FormChoice::height": (
    6,
    babel(
      en: [
        The field's height.

        When `{auto}`, the height defaults to:
        - sizing according to the current font and text size if this is a
          dropdown and when exporting to a paged format;
        - sizing according to the number of options if this is a listbox and
          when exporting to a paged format; or
        - unset when exporting to HTML.
      ],
    ),
  ),
  "FormSignature": (
    160,
    [
      #babel(
        en: [
          A signature field.

          When used within a PDF file, this field allows the user to place a visual
          signature where this field is and, in some cases, to cryptographically sign
          the present document.

          This form field is not supported in HTML and some PDF readers. See the
          @form:compatibility[Compatibility section] for more details.
        ],
      )

      ```example
      >>> #form[
      #form.signature()
      >>> ]
      ```

      === #babel(en: [Styling]) <signature-styling>
      #babel(
        en: [
          Similarly to @form.textbox:textbox-styling[textboxes], signature fields are
          enclosed in a @rect, which can be styled through a show-set rule. For
          example, you can change its @rect.stroke[stroke] and @rect.fill[fill]:
        ],
      )

      ```example
      >>> #form[
      #show form.signature: set rect(
        stroke: 0.5pt,
        fill: black.transparentize(95%),
      )
      #form.signature()
      >>> ]
      ```

      #babel(
        en: [
          Signature fields only contain one @form.widget, which will be replaced by
          the PDF reader upon signing the document. Therefore, this can also be used
          as a placeholder, for example:
        ],
      )

      ```example
      >>> #form[
      #show form.signature: it => {
        show form.widget: align(left + bottom, pad(bottom: 2pt, sym.crossmark))
        it
      }
      #form.signature()
      >>> ]
      ```
    ],
  ),
  "FormSignature::name": (
    45,
    babel(
      en: [
        The name of this field.

        If `{auto}`, will be automatically generated as `{"field-<n>"}`
        when exporting to PDF.
      ],
    ),
  ),
  "FormSignature::width": (
    6,
    babel(
      en: [
        The field's width.
      ],
    ),
  ),
  "FormSignature::height": (
    4,
    babel(
      en: [
        The field's height.
      ],
    ),
  ),
  "FormLabel": (
    27,
    babel(
      en: [
        A label describing a form field.

        In order to create an @form:accessibility[accessible form], all fields must
        have an accompanying label indicating what they represent. While a label can
        be placed anywhere in the document, it is recommended for it to be close to
        the field it describes.

        Furthermore, when exporting to HTML, labels also act as a focus target for
        their linked field. For example, clicking the label of a checkbox will
        toggle that checkbox, and clicking the label of a textbox will place the
        cursor in that textbox.
      ],
    ),
  ),
  "FormLabel::target": (
    13,
    babel(
      en: [
        The form field that this label describes.

        The following elements can be targeted by a form label: @form.button,
        @form.checkbox, @form.radio, @form.textbox, @form.choice, and
        @form.signature. Notably, @form.radio-group[radio groups] cannot and
        their @form.radio-group.title[title] should be used to describe them
        instead.
      ],
    ),
  ),
  "FormLabel::body": (
    10,
    babel(
      en: [
        The description of the linked form field.
      ],
    ),
  ),
  "FormWidget": (
    284,
    [
      #babel(
        en: [
          Fragment element to allow styling of form fields in a specific state.

          This element cannot be constructed manually and is part of the default show
          rule for each form field. See the documentation of each field kind for a
          list of widgets that exist in each element.

          A widget corresponds to the content inside the interactive part of each form
          field. Not all PDF readers will respect the content of widgets and may
          overlay their own interactive elements on top instead. Furthermore, for
          textboxes, choice, and signature fields, the widget is only preserved until
          the form field is interacted with, after which the PDF reader will replace
          its contents with the value the user has inputted.

          You can use this element in @reference:styling:show-rules[show rule]
          selectors to style a form field. For example, to style a checkbox:
        ],
      )

      ```example
      #show form.checkbox: it => {
        show form.widget: set rect(fill: if it.disabled { silver } else { aqua })
        it
      }

      >>> #form[
      #form.checkbox()
      #form.checkbox(disabled: true)
      >>> ]
      ```

      #babel(
        en: [
          Furthermore, you can use a @function.where[`where` selector] to restrict
          the show rule to only certain states when a form field has more than one,
          as is the case with buttons, checkboxes, and radio buttons.
        ],
      )

      ```typ
      #show form.checkbox: it => {
        // Selects all widgets where the checkbox is checked.
        show form.widget.where(checked: true): ...

        // Selects the widget where the checkbox is unchecked
        // and is being hovered with the cursor.
        show form.widget.where(checked: false, state: "hovered"): ...

        it
      }
      ```

      #babel(
        en: [
          Due to how widgets are displayed in PDFs, the content inside of a widget
          is @block.clip[clipped]. When writing show and show-set rules, you might
          have to add enough inset and outset to avoid cutting off the content of the
          widget.

          Further examples and a walk-through can be found in the
          @guides:forms:styling[Styling section of the Forms Guide].
        ],
      )
    ],
  ),
  "FormWidget::checked": (
    54,
    babel(
      en: [
        Whether the form field is checked.

        This is `{none}` if the form field does not have a checked state.
        Only @form.checkbox[checkboxes] and @form.radio[radio buttons] have
        checked states.
      ],
    ),
  ),
  "FormWidget::state": (
    6,
    babel(
      en: [
        The interactivity state the form field is in.

        This is `{none}` if the form field only has the normal state.

        Form fields cannot have hover/down styles that differ from the
        normal state when exporting to @pdf.standard:pdf-a.
      ],
    ),
  ),
))
