"""Complete revision-pinned direct problem-tree navigation for the reading edition.

This is generated metadata, not a second registry or a mathematical status audit.
"""
from __future__ import annotations

import html
import json
import re
import subprocess
from pathlib import Path
from urllib.parse import quote

SHA = re.compile(r"[0-9a-f]{40}\Z")
MODES = {"040000": "tree", "100644": "blob", "100755": "blob",
         "120000": "blob", "160000": "commit"}
GITHUB = "https://github.com/FlareZ123/sniper"


def read_problem_tree(root: Path, revision: str) -> tuple[str, list[dict]]:
    """Use Git objects, not a working-tree walk or capped Contents API listing."""
    if not SHA.fullmatch(revision):
        raise ValueError("Full lowercase commit SHA required")
    def git(*args: str) -> bytes:
        return subprocess.check_output(["git", *args], cwd=root)
    if git("cat-file", "-t", revision).strip() != b"commit":
        raise ValueError("Expected a commit object")
    tree = git("rev-parse", "--verify", revision + ":problems").decode("ascii").strip()
    if not SHA.fullmatch(tree) or git("cat-file", "-t", tree).strip() != b"tree":
        raise ValueError("Expected a tracked problems tree")
    raw = git("ls-tree", "-z", tree)
    if raw and not raw.endswith(b"\0"):
        raise ValueError("Incomplete NUL-delimited tree listing")
    entries, seen = [], set()
    for record in raw.split(b"\0")[:-1]:
        metadata, name_bytes = record.split(b"\t", 1)
        mode, kind, sha = metadata.decode("ascii").split(" ")
        name = name_bytes.decode("utf-8")  # Fail explicitly on non-UTF-8 Git paths.
        if (not name or name in (".", "..") or "/" in name or name in seen
                or not SHA.fullmatch(sha) or MODES.get(mode) != kind):
            raise ValueError("Invalid or repeated direct tree entry")
        seen.add(name)
        entries.append(dict(name=name, mode=mode, type=kind, sha=sha))
    return tree, sorted(entries, key=lambda e: e["name"])


def render_problem_tree(revision: str, tree: str, entries: list[dict],
                        problem_rows: dict, problem_page) -> str:
    """Searchable exact direct children, with optional links to literal portfolio views."""
    esc = html.escape
    count = len(entries)
    directories = {e["name"] for e in entries if e["type"] == "tree"}
    unmatched = sorted(set(problem_rows) - directories)
    parts = [
        '<p>Complete direct Git-tree listing of <code>problems/</code> at the pinned revision. '
        'It is independent of the GitHub Contents API’s 1,000-entry limit and includes '
        'directories with no matching literal portfolio navigator entry. Those may be '
        'supporting material, aliases, unregistered dossiers or parser exceptions; '
        'this view makes no mathematical or registration verdict.</p>',
        '<p>Direct entries: ' + str(count) + '; directories: ' + str(len(directories)) +
        '; tree object: <code>' + esc(tree) + '</code>. '
        '<a href="problem-directory-tree.json">Exact direct-tree metadata (JSON)</a>.</p>',
        '<p><a href="problem-navigator.html">Portfolio-based problem navigator</a> '
        'uses literal title links and linked catalog evidence instead.</p>',
    ]
    if unmatched:
        parts.append('<details><summary>Portfolio navigator names not matching a direct '
                     'directory in this tree (' + str(len(unmatched)) + ')</summary><ul>')
        for name in unmatched:
            parts.append('<li><a href="' + esc(problem_page(name), quote=True) + '">' +
                         esc(name) + '</a></li>')
        parts.append('</ul><p>Inspect the original portfolio row; no proof or registration '
                     'conclusion follows from this mismatch.</p></details>')
    parts.extend(['<label for="query">Search exact directory or file names, kinds, and hashes</label><br>',
                  '<input id="query" type="search" autocomplete="off">',
                  '<p id="matches" class="meta" aria-live="polite"></p>',
                  '<div class="problem-index">'])
    for entry in entries:
        name, kind, sha = entry["name"], entry["type"], entry["sha"]
        route = "tree" if kind == "tree" else "blob"
        href = f"{GITHUB}/{route}/{revision}/problems/{quote(name, safe='')}"
        extra = ''
        if kind == "tree":
            if name in problem_rows:
                extra = '<p><a href="' + esc(problem_page(name), quote=True) + '">Linked portfolio evidence view</a></p>'
            else:
                extra = '<p>No matching literal portfolio navigator entry.</p>'
        if kind == "commit":  # A gitlink is not a blob in this repository.
            label = esc(name)
        else:
            label = '<a href="' + esc(href, quote=True) + '">' + esc(name) + '</a>'
        parts.append('<article data-record><h2>' + label + '</h2><small>' + esc(kind) +
                     ' · ' + esc(entry["mode"]) + ' · ' + esc(sha) + '</small>' + extra + '</article>')
    parts.append('</div>')
    return "\n".join(parts)


def write_problem_tree(destination: Path, revision: str, tree: str, entries: list[dict],
                       problem_rows: dict, problem_page, page) -> None:
    metadata = {"revision": revision, "path": "problems", "tree": tree, "entries": entries}
    (destination / "problem-directory-tree.json").write_text(
        json.dumps(metadata, ensure_ascii=True, indent=2) + "\n", encoding="utf-8")
    (destination / "problem-directory.html").write_text(
        page("Complete problem-directory tree", render_problem_tree(
            revision, tree, entries, problem_rows, problem_page)), encoding="utf-8")
