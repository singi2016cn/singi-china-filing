# China Filing Footer

A Discourse theme component for displaying China website filing information in the
footer.

## Features

- Displays ICP filing information and a public security filing link.
- Supports an optional public security filing badge.
- Supports an optional copyright text.
- Uses the existing `below-footer` outlet and follows Discourse's footer visibility.
- Keeps filing links as ordinary text without an underline.
- Uses the Discourse color palette and a 14px footer font size.
- Includes English and Simplified Chinese translations.
- Accepts only `http:` and `https:` links.

## Install

1. In Discourse, open **Admin → Customize → Themes**.
2. Select **Install → From a git repository**.
3. Enter:

   ```text
   https://github.com/singi2016cn/singi-china-filing
   ```

4. Install it as a theme component.
5. Add the component to the theme used by your site.

## Configure

Open the component's **Settings** page and configure these values:

| Setting | Default | Description |
| --- | --- | --- |
| `show_icp_filing` | `true` | Show the ICP filing item. |
| `icp_number` | Empty | The exact ICP filing number to display. |
| `icp_url` | `https://beian.miit.gov.cn` | The ICP filing inquiry URL. |
| `show_police_filing` | `true` | Show the public security filing item. |
| `police_number` | Empty | The exact public security filing number to display. |
| `police_url` | Public security filing query URL | The public security filing inquiry URL. |
| `show_police_badge` | `true` | Show the built-in public security filing badge before the filing text. |
| `show_copyright` | `false` | Show copyright text. |
| `copyright_text` | Empty | The copyright text to display. |

The component renders an item only when both its display switch and text value are
configured. For example, `icp_number` must contain a value before the ICP item appears.

The public security badge is included in the component repository as
`assets/police-badge.svg`. It is loaded through the theme upload system and is not
downloaded from a third-party website at runtime.

## Filing information

The component only displays the information entered by the administrator. It does not:

- Verify whether a filing number is valid.
- Fetch filing data from government systems.
- Generate filing numbers.
- Replace a site's legal compliance review.

Always confirm the filing numbers and URLs with the responsible website operator and
the applicable government authority.

## Development

This repository uses the official Discourse theme component scaffold.

Install dependencies:

```bash
pnpm install
```

Run lint:

```bash
pnpm lint
```

Run the theme system tests from the Discourse repository root:

```bash
bin/system_rspec themes/singi-china-filing/spec/system/china_filing_footer_spec.rb
```

The system test visits `/latest` without a `preview_theme_id`, verifies the filing
items and badge loading, and checks that disabling `show_police_badge` hides the badge.

## License

See the repository's [LICENSE](LICENSE).
