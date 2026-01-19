#!/usr/bin/env python3
"""
Regenerate the skills list in README.md from SKILL.md frontmatter.
Keeps the section between <!-- SKILLS_START --> and <!-- SKILLS_END --> in sync.
"""
from __future__ import annotations

import argparse
import pathlib
import sys
from typing import Dict, List, Tuple, Optional


REPO_ROOT = pathlib.Path(__file__).resolve().parent.parent
README_PATH = REPO_ROOT / "README.md"
SKILL_GLOB = "*/SKILL.md"  # skill directories live one level down
MARKER_START = "<!-- SKILLS_START -->"
MARKER_END = "<!-- SKILLS_END -->"


def _parse_yaml_with_pyyaml(frontmatter: str) -> Optional[Dict[str, str]]:
    try:
        import yaml  # type: ignore
    except Exception:
        return None
    try:
        data = yaml.safe_load(frontmatter)
        return data if isinstance(data, dict) else None
    except Exception:
        return None


def parse_frontmatter(path: pathlib.Path) -> Dict[str, str]:
    """Parse YAML frontmatter; uses PyYAML if available, otherwise a lightweight parser."""
    text = path.read_text(encoding="utf-8")
    parts = text.split("---", 2)
    if len(parts) < 3:
        raise ValueError(f"{path} missing YAML frontmatter delimiters")
    frontmatter = parts[1]

    data = _parse_yaml_with_pyyaml(frontmatter)
    if data:
        return data  # type: ignore[return-value]

    parsed: Dict[str, str] = {}
    metadata: Dict[str, str] = {}
    in_metadata = False
    for raw in frontmatter.splitlines():
        if not raw.strip() or raw.lstrip().startswith("#"):
            continue
        if raw.startswith((" ", "\t")):
            if in_metadata:
                key, sep, value = raw.strip().partition(":")
                if sep:
                    metadata[key.strip()] = value.strip().strip('"').strip("'")
            continue
        in_metadata = False
        key, sep, value = raw.partition(":")
        if not sep:
            continue
        key = key.strip()
        val = value.strip().strip('"').strip("'")
        if key == "metadata":
            in_metadata = True
            continue
        parsed[key] = val
    if metadata:
        parsed["metadata"] = metadata  # type: ignore[assignment]
    return parsed


def collect_skills() -> List[Tuple[str, str]]:
    skills: List[Tuple[str, str, str, str]] = []
    for path in sorted(REPO_ROOT.glob(SKILL_GLOB)):
        data = parse_frontmatter(path)
        name = data.get("name")
        desc = data.get("description", "").strip()
        meta = data.get("metadata", {}) or {}
        author = ""
        version = ""
        if isinstance(meta, dict):
            author = str(meta.get("author", "") or "")
            version = str(meta.get("version", "") or "")
        if not name:
            raise ValueError(f"{path} frontmatter missing name")
        skills.append((name, desc, author, version))
    return skills


def render_section(skills: List[Tuple[str, str, str, str]]) -> str:
    lines = [
        MARKER_START,
        "",
        "Current skills (auto-generated; run `uv run python scripts/update_readme_skills.py` to refresh):",
        "",
        "| Skill | Description | Author | Version |",
        "| --- | --- | --- | --- |",
    ]
    for name, desc, author, version in skills:
        lines.append(f"| `{name}` | {desc} | {author or '—'} | {version or '—'} |")
    lines.extend(["", MARKER_END])
    return "\n".join(lines)


def replace_section(readme: str, section: str) -> str:
    if MARKER_START not in readme or MARKER_END not in readme:
        raise ValueError("README.md missing skills markers")
    before, _, rest = readme.partition(MARKER_START)
    _, _, after = rest.partition(MARKER_END)
    return f"{before}{section}{after}"


def main(check: bool) -> int:
    skills = collect_skills()
    section = render_section(skills)
    readme_text = README_PATH.read_text(encoding="utf-8")
    updated = replace_section(readme_text, section)
    if check:
        if updated != readme_text:
            print("README.md skills section is out of date. Run update_readme_skills.py.", file=sys.stderr)
            return 1
        return 0
    README_PATH.write_text(updated, encoding="utf-8")
    return 0


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Sync README skills list from SKILL frontmatter.")
    parser.add_argument("--check", action="store_true", help="Exit non-zero if README would change.")
    args = parser.parse_args()
    sys.exit(main(check=args.check))
