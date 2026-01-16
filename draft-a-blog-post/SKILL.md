---
name: draft-a-blog-post
description: Draft a new blog post for a specific blog by mirroring how files in `content/` are structured (frontmatter fields, templating, and formatting). Use when asked to propose, outline, or write a post from a new topic for this site.
---

# Draft a blog post

## Inputs

- Topic and working title.
- Intended post type or closest existing post to mirror (for example: Quick tip, Feature, personal, AI).
- Desired status (draft or published) and date.
- Tags, category, slug, author, summary, and any cover/og image paths.
- Assets (images) with captions and placement notes.
- Key points, outline, and external links to include.
- Call to action or closing note, if any.

## Outputs

- A new Markdown file under `/Users/steve/dev/blog/content/` with frontmatter and a drafted post body.
- Optional placeholders for missing metadata or assets that the author will fill in.

## Preconditions

- Access to `/Users/steve/dev/blog` containing `content/` and `templates/partials`.
- At least one published `.md` post in `/Users/steve/dev/blog/content/` to
  mirror for formatting, frontmatter, and tone.

## Side effects

- Create or update a single Markdown file in `/Users/steve/dev/blog/content/`.
- Do not add or modify images unless explicitly requested.

## Workflow

1. Identify the closest matching published `.md` post in
   `/Users/steve/dev/blog/content/` and read its frontmatter and structure.
2. Use the skill reference files located in this skill folder (not the blog
   repo): `references/blog-post-conventions.md` for field names and patterns,
   and `references/blog-tone-topics-style.md` for voice, topics, and style.
3. Decide the new filename and slug, mirroring the existing naming style for
   that post type.
4. Draft frontmatter fields in the same order and casing as the chosen example.
5. Draft the body:
   - Start with a short hook paragraph.
   - Use clear section headings and a natural flow.
   - Insert image partials or placeholders if the post type expects them.
6. Default to status `draft` and today's date only when not specified.
7. Propose tags and categories when not specified; default author to
   "Stephan Heuel" when not specified.
8. Use placeholders for cover image and summary only when not specified.
9. If required details are missing, ask focused questions rather than guessing.

## Questions to ask when details are missing

- Which published post should I mirror for format, frontmatter order, and tone?

## Style notes

- Follow the formatting conventions found in `/Users/steve/dev/blog/content/`
  (frontmatter keys, casing, and spacing).
- Keep edits ASCII unless the mirrored example already uses non-ASCII in titles
  or text.
- Avoid adding new conventions; mirror what the repository already uses.
