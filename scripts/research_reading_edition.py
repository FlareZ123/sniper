#!/usr/bin/env python3
"""Build a read-only, offline reading edition of the committed research indexes.

No classification, network dependency, repository write or solution recount.
The original UTF-8 Markdown is included verbatim; HTML is a navigation view.
"""
from __future__ import annotations

import argparse
import collections
import html
import posixpath
import re
import subprocess
from pathlib import Path
from urllib.parse import quote, unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
GITHUB = "https://github.com/FlareZ123/sniper"
CANONICAL = (
    "results/README.md",
    "results/complete-solutions.md",
    "results/candidate-solutions.md",
    "results/partial-results.md",
    "results/extended-synthesis.md",
    "results/current-findings-detail.md",
    "problems/README.md",
)
LABELS = (
    "Current results synthesis", "Complete solutions", "Candidates",
    "Partial results", "Extended synthesis", "Detailed current findings",
    "Open problem portfolio",
)
SHARD = re.compile(r"results/catalog-details-[0-9]{8}-[a-z0-9-]+\.md\Z")
ANCHOR = re.compile(r'<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"></a>')
LINK = re.compile(r"\[([^\]\n]+)\]\(([^()\s]+)\)")
INLINE = re.compile(r"\*\*([^*\n]+)\*\*|\x60([^\x60\n]+)\x60")
ESC = html.escape
CSS = """
:root{color-scheme:light dark;--muted:#667085;--border:#a1a1aa55}
*{box-sizing:border-box}body{font:16px/1.6 system-ui,sans-serif;max-width:1220px;margin:auto;padding:1.5rem;color:CanvasText;background:Canvas}
a{color:LinkText;overflow-wrap:anywhere}nav{display:flex;flex-wrap:wrap;gap:.45rem 1rem;margin:1rem 0;padding-bottom:1rem;border-bottom:1px solid var(--border)}
h1{font-size:clamp(1.7rem,4vw,2.4rem);line-height:1.2}h2{font-size:1.2rem;line-height:1.4;margin:.2rem 0 .7rem}
small,.meta{font-size:.84rem;color:var(--muted);overflow-wrap:anywhere}input{font:inherit;width:min(100%,42rem);padding:.7rem;border:1px solid var(--border);border-radius:.5rem;background:Canvas;color:CanvasText}
article{border:1px solid var(--border);border-radius:.5rem;margin:.75rem 0;padding:1rem;overflow-wrap:anywhere;scroll-margin-top:1rem}
article:target{outline:2px solid LinkText}p{margin:.5rem 0;white-space:pre-wrap}pre{white-space:pre-wrap;overflow-wrap:anywhere}code{font-size:.9em}
article[hidden]{display:none}table{border-collapse:collapse;width:100%;table-layout:fixed}td,th{border-bottom:1px solid var(--border);padding:.6rem;vertical-align:top;text-align:left;overflow-wrap:anywhere}
th:first-child{width:24%}th:nth-child(2){width:23%}tr[hidden]{display:none}.table-wrap{overflow:auto}
@media(max-width:700px){table,tbody,tr,td{display:block;width:100%}thead{display:none}td{border:0;padding:.3rem 0}tr{border-bottom:1px solid var(--border);padding:.6rem 0}td:nth-child(2):before{content:"Status: ";font-weight:bold}td:nth-child(3):before{content:"Current result / next obligation: ";font-weight:bold}}
"""
JS = """
const search=document.getElementById('query');
if(search){
  const blocks=[...document.querySelectorAll('[data-record]')];
  const hay=blocks.map(b=>b.textContent.toLowerCase());
  function filter(){
    const terms=search.value.toLowerCase().trim().split(/\\s+/).filter(Boolean);
    let shown=0;
    blocks.forEach((b,i)=>{b.hidden=!terms.every(t=>hay[i].includes(t));if(!b.hidden)shown++;});
    document.getElementById('matches').textContent=shown+' of '+blocks.length+' displayed records (not solution counts)';
  }
  search.addEventListener('input',filter);
  window.addEventListener('hashchange',()=>{search.value='';filter();});
  filter();
}
"""


def git(*args: str) -> bytes:
    return subprocess.check_output(["git", *args], cwd=ROOT)


def read_snapshot(rev: str) -> tuple[str, dict[str, bytes]]:
    revision = git("rev-parse", "--verify", "--end-of-options", rev + "^{commit}").decode().strip()
    if not re.fullmatch(r"[a-f0-9]{40}", revision):
        raise ValueError("Expected full Git commit SHA")
    names = git("ls-tree", "-z", "--name-only", revision, "results/").decode().split("\0")
    paths = [*CANONICAL, *sorted(p for p in names if SHARD.fullmatch(p))]
    documents = {}
    for path in paths:
        # Historical snapshots may precede the two companion indexes.
        try:
            documents[path] = git("show", revision + ":" + path)
        except subprocess.CalledProcessError:
            if path not in CANONICAL[4:6]:
                raise
    return revision, documents


def original_url(rev: str, path: str, fragment: str = "") -> str:
    return GITHUB + "/blob/" + rev + "/" + quote(path, safe="/") + ("#" + quote(fragment, safe="._-") if fragment else "")


def filename(path: str) -> str:
    return path.replace("/", "--").removesuffix(".md") + ".html"


def inline_plain(text: str) -> str:
    out, start = [], 0
    for m in INLINE.finditer(text):
        out.append(ESC(text[start:m.start()]))
        tag = "strong" if m.group(1) is not None else "code"
        out.append("<" + tag + ">" + ESC(m.group(1) or m.group(2)) + "</" + tag + ">")
        start = m.end()
    out.append(ESC(text[start:]))
    return "".join(out)


class Edition:
    def __init__(self, revision: str, documents: dict[str, bytes]):
        self.revision = revision
        self.raw = documents
        self.documents = {p: b.decode("utf-8") for p, b in documents.items()}
        self.anchors = {p: collections.Counter(ANCHOR.findall(s)) for p, s in self.documents.items()}
        self.emitted = set()

    def href(self, source: str, target: str) -> str | None:
        # Raw HTML, scripts and protocol-relative URLs never become executable.
        if any(ord(c) < 32 or ord(c) == 127 for c in target):
            return None
        try:
            u = urlsplit(target)
        except ValueError:
            return None
        if u.scheme:
            return target if u.scheme.lower() in ("http", "https") and u.netloc else None
        if u.netloc or target.startswith("/") or "\\" in target:
            return None
        rel = unquote(u.path)
        if "\\" in rel or any(ord(c) < 32 or ord(c) == 127 for c in rel):
            return None
        path = posixpath.normpath(posixpath.join(posixpath.dirname(source), rel)) if rel else source
        if path == ".." or path.startswith("../") or path.startswith("/"):
            return None
        fragment = unquote(u.fragment)
        if path in self.documents and not u.query and (not fragment or self.anchors[path][fragment] == 1):
            return filename(path) + ("#" + quote(fragment, safe="._-") if fragment else "")
        result = original_url(self.revision, path)
        if u.query:
            result += "?" + quote(u.query, safe="=&%")
        if fragment:
            result += "#" + quote(fragment, safe="._-")
        return result

    def inline(self, source: str, line: str) -> str:
        # Render only simple inline links, bold and code. All other syntax remains
        # literal; the full raw source is included in the edition.
        line = ANCHOR.sub("", line)
        out, start = [], 0
        for m in LINK.finditer(line):
            out.append(inline_plain(line[start:m.start()]))
            href = self.href(source, m.group(2))
            if href:
                out.append('<a href="' + ESC(href, quote=True) + '">' + inline_plain(m.group(1)) + '</a>')
            else:
                out.append(ESC(m.group(0)))
            start = m.end()
        out.append(inline_plain(line[start:]))
        return "".join(out)

    def anchor_markup(self, path: str, lines: list[tuple[int, str]]) -> str:
        ids = []
        for _, line in lines:
            for a in ANCHOR.findall(line):
                key = (path, a)
                if self.anchors[path][a] == 1 and key not in self.emitted:
                    self.emitted.add(key)
                    ids.append('<span id="' + ESC(a, quote=True) + '"></span>')
        return "".join(ids)

    def source_link(self, path: str, line: int) -> str:
        return '<a class="meta" href="' + ESC(original_url(self.revision, path, "L" + str(line)), quote=True) + '">Source line ' + str(line) + '</a>'

    def records(self, text: str):
        group = []
        for number, line in enumerate(text.splitlines(), 1):
            boundary = (ANCHOR.search(line) or re.match(r"^#{1,6}\s", line) or line.startswith("- **"))
            # A standalone anchor belongs to the heading immediately following it.
            waiting = bool(group) and all(not ANCHOR.sub("", s).strip() for _, s in group)
            if group and not waiting and (boundary or len(group) >= 24):
                if any(s.strip() for _, s in group):
                    yield group
                group = []
            group.append((number, line))
        if any(s.strip() for _, s in group):
            yield group

    def article(self, path: str, lines: list[tuple[int, str]]) -> str:
        parts = ['<article data-record>', self.anchor_markup(path, lines), self.source_link(path, lines[0][0])]
        for _, line in lines:
            line = ANCHOR.sub("", line)
            if not line.strip():
                continue
            h = re.match(r"^#{1,6}\s+(.*)", line)
            if h:
                parts.append("<h2>" + self.inline(path, h.group(1)) + "</h2>")
            else:
                parts.append("<p>" + self.inline(path, line) + "</p>")
        parts.append("</article>")
        return "\n".join(parts)

    def portfolio(self, path: str, text: str) -> str:
        # Do not infer or normalize status; show the source's exact three cells.
        # Non-table and malformed rows remain visible instead of being dropped.
        parts = []
        in_table = False
        for n, line in enumerate(text.splitlines(), 1):
            if not line.strip():
                continue
            cells = re.split(r"(?<!\\)\|", line)
            valid = line.startswith("|") and len(cells) == 5 and not cells[0].strip() and not cells[-1].strip()
            if valid:
                values = [c.strip() for c in cells[1:4]]
                if values == ["Problem", "Status", "Current result / next obligation"]:
                    continue
                if all(re.fullmatch(r":?-{3,}:?", c) for c in values):
                    continue
                if not in_table:
                    parts.append('<div class="table-wrap"><table><thead><tr><th>Problem</th><th>Status</th><th>Current result / next obligation</th></tr></thead><tbody>')
                    in_table = True
                row = [self.inline(path, c) for c in values]
                row[0] += "<br>" + self.source_link(path, n)
                parts.append('<tr data-record>' + "".join("<td>" + c + "</td>" for c in row) + "</tr>")
            else:
                if in_table:
                    parts.append("</tbody></table></div>")
                    in_table = False
                parts.append(self.article(path, [(n, line)]))
        if in_table:
            parts.append("</tbody></table></div>")
        return "\n".join(parts)

    def nav(self) -> str:
        items = ['<a href="index.html">Edition home</a>']
        for path, label in zip(CANONICAL, LABELS):
            if path in self.documents:
                items.append('<a href="' + filename(path) + '">' + ESC(label) + '</a>')
        return "<nav>" + "".join(items) + "</nav>"

    def page(self, title: str, body: str) -> str:
        return ('<!doctype html><html lang="en"><head><meta charset="utf-8">'
                '<meta name="viewport" content="width=device-width, initial-scale=1">'
                '<title>' + ESC(title) + ' | Sniper research edition</title><style>' + CSS +
                '</style></head><body>' + self.nav() + '<h1>' + ESC(title) +
                '</h1><p class="meta">Pinned repository revision: <a href="' + GITHUB + '/commit/' +
                self.revision + '">' + self.revision + '</a>. Read-only derivative, not a second authority.</p>' +
                body + '<script>' + JS + '</script></body></html>')

    def generate(self, destination: Path) -> None:
        destination.mkdir(parents=True, exist_ok=False)
        (destination / "raw").mkdir()
        home = ['<p>Open a catalog and search its existing wording. All mathematical claims, status labels and the verified solution count remain those of the canonical source. This edition does not reassess or count them.</p>',
                '<p>Every page includes the exact original Markdown and links to the immutable source. Simple Markdown links, bold and code are rendered; advanced syntax may remain literal. Source files are authoritative.</p>',
                '<h2>Canonical research indexes</h2><ul>']
        for path, label in zip(CANONICAL, LABELS):
            if path in self.documents:
                home.append('<li><a href="' + filename(path) + '">' + ESC(label) + '</a></li>')
        home.append('</ul><h2>Linked detailed accounts</h2><ul>')
        for path in self.documents:
            if SHARD.fullmatch(path):
                home.append('<li><a href="' + filename(path) + '">' + ESC(path.rsplit("/", 1)[-1]) + '</a></li>')
        home.append("</ul>")
        (destination / "index.html").write_text(self.page("Research reading edition", "".join(home)), encoding="utf-8")
        for path, text in self.documents.items():
            rawname = filename(path).removesuffix(".html") + ".md"
            (destination / "raw" / rawname).write_bytes(self.raw[path])
            title = dict(zip(CANONICAL, LABELS)).get(path, path.rsplit("/", 1)[-1])
            top = ('<p><a href="' + ESC(original_url(self.revision, path), quote=True) + '">Original on GitHub</a> · '
                   '<a href="raw/' + rawname + '">Exact Markdown</a></p>'
                   '<label for="query">Search this page (all words)</label><br><input id="query" type="search" autocomplete="off">'
                   '<p id="matches" class="meta" aria-live="polite"></p>')
            content = (self.portfolio(path, text) if path == "problems/README.md" else
                       "\n".join(self.article(path, group) for group in self.records(text)))
            (destination / filename(path)).write_text(self.page(title, top + content), encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rev", default="HEAD", help="committed revision to read")
    parser.add_argument("--output", required=True, type=Path, help="new output directory (must not exist)")
    args = parser.parse_args()
    revision, documents = read_snapshot(args.rev)
    Edition(revision, documents).generate(args.output)
    print(f"Reading edition: {len(documents)} source documents at {revision}; open {args.output / 'index.html'}")


if __name__ == "__main__":
    main()
