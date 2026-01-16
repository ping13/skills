# Blog post conventions (content/)

## Common frontmatter fields

Use the same key casing and order as the closest matching post:

- Title
- Date
- Modified (optional)
- Tags
- Category
- Author
- Slug (optional)
- Summary
- Status or status
- Cover (optional)
- og_image (optional)
- Color (optional, Quick tip)

If the summary is not ready, some drafts use a placeholder like:

Summary: TOBEDONE-AT-THE-END

## Quick tip pattern (example shape)

Quick tips typically include partials and a short callout header. Mirror an
existing Quick tip post for the exact fields and layout.

Typical partials:

{% from 'partials/fancybox.html' import fancybox %}
{% from 'partials/fancybox.html' import fancyboxes %}
{% from 'partials/quicktip.html' import quicktip %}

Typical quicktip block:

{{ quicktip("Title", "/assets/images/PLACEHOLDER.png", "One sentence summary.") }}

## Images and assets

- Use `/assets/images/...` paths if images are already present.
- If images are not available yet, use clear placeholders.
- Use `fancybox` or `fancyboxes` macros when the surrounding post does.

## Notes

- Some Quick tip titles include a leading symbol. Mirror the existing pattern
  in the chosen example if needed.
- Prefer to copy the structure of the closest post rather than inventing a new
  format.
