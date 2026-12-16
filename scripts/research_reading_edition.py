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

from problem_directory_inventory import read_problem_tree, write_problem_tree
from research_lookup import read_pinned_blobs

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
RESULT_RECORD = re.compile(r"results/records/[a-z0-9][a-z0-9-]*\.md")
SHARD = re.compile(r"results/catalog-details-[0-9]{8}-[a-z0-9-]+\.md\Z")
ANCHOR = re.compile(r'<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"></a>')
LINK = re.compile(r"\[([^\]\n]+)\]\(([^()\s]+)\)")
INLINE = re.compile(r"\*\*([^*\n]+)\*\*|\x60([^\x60\n]+)\x60")
ESC = html.escape
PORTFOLIO = "problems/README.md"
PROBLEM_PATH = re.compile(r"problems/([A-Za-z0-9][A-Za-z0-9._-]*)(?:/.*)?\Z")
CSS = """
:root{color-scheme:light dark;--muted:#667085;--border:#a1a1aa55}
*{box-sizing:border-box}body{font:16px/1.6 system-ui,sans-serif;max-width:1220px;margin:auto;padding:1.5rem;color:CanvasText;background:Canvas}
a{color:LinkText;overflow-wrap:anywhere}nav{display:flex;flex-wrap:wrap;gap:.45rem 1rem;margin:1rem 0;padding-bottom:1rem;border-bottom:1px solid var(--border)}
h1{font-size:clamp(1.7rem,4vw,2.4rem);line-height:1.2}h2{font-size:1.2rem;line-height:1.4;margin:.2rem 0 .7rem}
small,.meta{font-size:.84rem;color:var(--muted);overflow-wrap:anywhere}input{font:inherit;width:min(100%,42rem);padding:.7rem;border:1px solid var(--border);border-radius:.5rem;background:Canvas;color:CanvasText}
article{border:1px solid var(--border);border-radius:.5rem;margin:.75rem 0;padding:1rem;overflow-wrap:anywhere;scroll-margin-top:1rem}
article:target{outline:2px solid LinkText}p{margin:.5rem 0;white-space:pre-wrap}pre{white-space:pre-wrap;overflow-wrap:anywhere}code{font-size:.9em}
details{margin:.65rem 0;border:1px solid var(--border);border-radius:.5rem;padding:.7rem}summary{cursor:pointer;overflow-wrap:anywhere}summary::marker{color:LinkText}
.problem-index article{padding:.65rem .85rem;margin:.5rem 0}.problem-index h2{margin:0}.problem-index p{margin:.15rem 0}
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
    if "results/records" in names:
        candidates = git("ls-tree", "-r", "-z", "--name-only", revision, "results/records").decode().split("\0")
        paths = ["results/README.md", PORTFOLIO, *sorted(p for p in candidates if RESULT_RECORD.fullmatch(p))]
    else:
        paths = [*CANONICAL, *sorted(p for p in names if SHARD.fullmatch(p))]
    # Historical snapshots may precede the two companion indexes. Preserve
    # exact original bytes; an absent optional companion is not a corrupt blob.
    optional = tuple(path for path in CANONICAL[4:6] if path in paths)
    return revision, read_pinned_blobs(revision, paths, repo=ROOT, optional=optional)


def original_url(rev: str, path: str, fragment: str = "") -> str:
    return GITHUB + "/blob/" + rev + "/" + quote(path, safe="/") + ("#" + quote(fragment, safe="._-") if fragment else "")


def filename(path: str) -> str:
    return path.replace("/", "--").removesuffix(".md") + ".html"


def portfolio_cells(line: str) -> list[str] | None:
    cells = re.split(r"(?<!\\)\|", line)
    if not (line.startswith("|") and len(cells) == 5 and not cells[0].strip() and not cells[-1].strip()):
        return None
    values = [c.strip() for c in cells[1:4]]
    if values == ["Problem", "Status", "Current result / next obligation"]:
        return None
    if all(re.fullmatch(r":?-{3,}:?", c) for c in values):
        return None
    return values


def relative_link(source: str, target: str) -> tuple[str, str] | None:
    """Resolve a literal repository-relative Markdown link, not an external URL."""
    try:
        u = urlsplit(target)
    except ValueError:
        return None
    if u.scheme or u.netloc or u.query or target.startswith("/"):
        return None
    rel, fragment = unquote(u.path), unquote(u.fragment)
    if any(ord(c) < 32 or ord(c) == 127 or c == "\\" for c in target + rel + fragment):
        return None
    path = posixpath.normpath(posixpath.join(posixpath.dirname(source), rel)) if rel else source
    if path == ".." or path.startswith(("../", "/")):
        return None
    return path, fragment


def problem_page(slug: str) -> str:
    return "problem--" + slug + ".html"


def primary_problem(cells: list[str]) -> tuple[str, str] | None:
    """Use only the title cell's unambiguous problem-directory/README link."""
    found = {}
    for link in LINK.finditer(cells[0]):
        resolved = relative_link(PORTFOLIO, link.group(2))
        if not resolved:
            continue
        path, fragment = resolved
        match = PROBLEM_PATH.fullmatch(path)
        if match and not fragment:
            slug = match.group(1)
            if path in ("problems/" + slug, "problems/" + slug + "/README.md"):
                found.setdefault(slug, link.group(1))
    return next(iter(found.items())) if len(found) == 1 else None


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
    def __init__(self, revision: str, documents: dict[str, bytes], problem_tree=None):
        self.problem_tree = problem_tree
        self.revision = revision
        self.raw = documents
        self.documents = {p: b.decode("utf-8") for p, b in documents.items()}
        self.anchors = {p: collections.Counter(ANCHOR.findall(s)) for p, s in self.documents.items()}
        self.emitted = set()
        self.problem_rows = {}
        self.problem_records = {}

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
        parts = ['<article data-record id="record-line-' + str(lines[0][0]) + '">',
                 self.anchor_markup(path, lines), self.source_link(path, lines[0][0]), self.record_body(path, lines), "</article>"]
        return "\n".join(parts)

    def record_body(self, path: str, lines: list[tuple[int, str]]) -> str:
        # Also reused in the derivative problem view, without duplicate anchor IDs.
        parts = []
        for _, line in lines:
            line = ANCHOR.sub("", line)
            if not line.strip():
                continue
            h = re.match(r"^#{1,6}\s+(.*)", line)
            if h:
                parts.append("<h2>" + self.inline(path, h.group(1)) + "</h2>")
            else:
                parts.append("<p>" + self.inline(path, line) + "</p>")
        return "\n".join(parts)

    def portfolio(self, path: str, text: str) -> str:
        # Do not infer or normalize status; show the source's exact three cells.
        # Non-table and malformed rows remain visible instead of being dropped.
        parts = []
        in_table = False
        for n, line in enumerate(text.splitlines(), 1):
            if not line.strip():
                continue
            values = portfolio_cells(line)
            # Structural table header and separator are not research records.
            cells = re.split(r"(?<!\\)\|", line)
            if values is None and line.startswith("|") and len(cells) == 5 and not cells[0].strip() and not cells[-1].strip():
                continue
            if values is not None:
                if not in_table:
                    parts.append('<div class="table-wrap"><table><thead><tr><th>Problem</th><th>Status</th><th>Current result / next obligation</th></tr></thead><tbody>')
                    in_table = True
                row = [self.inline(path, c) for c in values]
                row[0] += "<br>" + self.source_link(path, n)
                primary = primary_problem(values)
                if primary and primary[0] in self.problem_rows:
                    row[0] += '<br><a href="' + problem_page(primary[0]) + '">Problem evidence view</a>'
                parts.append('<tr data-record>' + "".join("<td>" + c + "</td>" for c in row) + "</tr>")
            else:
                if in_table:
                    parts.append("</tbody></table></div>")
                    in_table = False
                parts.append(self.article(path, [(n, line)]))
        if in_table:
            parts.append("</tbody></table></div>")
        return "\n".join(parts)

    def prepare_problem_navigation(self) -> None:
        """Index only literal links; never assign topics, statuses or verdicts."""
        self.problem_rows = collections.defaultdict(list)
        self.problem_records = collections.defaultdict(list)
        backlinks = collections.defaultdict(set)
        for n, line in enumerate(self.documents.get(PORTFOLIO, "").splitlines(), 1):
            cells = portfolio_cells(line)
            primary = primary_problem(cells) if cells is not None else None
            if not primary:
                continue
            slug, title = primary
            self.problem_rows[slug].append((n, title, cells))
            # Some catalog records are linked from the row but have no local
            # problem link themselves. Retain the exact unique-anchor association.
            for link in LINK.finditer(line):
                resolved = relative_link(PORTFOLIO, link.group(2))
                if resolved:
                    path, fragment = resolved
                    if path != PORTFOLIO and self.anchors.get(path, {}).get(fragment) == 1:
                        backlinks[path, fragment].add(slug)
        for path, text in self.documents.items():
            if path == PORTFOLIO:
                continue
            for group in self.records(text):
                slugs = set()
                for _, line in group:
                    for anchor in ANCHOR.findall(line):
                        slugs.update(backlinks.get((path, anchor), ()))
                    for link in LINK.finditer(line):
                        resolved = relative_link(path, link.group(2))
                        match = PROBLEM_PATH.fullmatch(resolved[0]) if resolved else None
                        if match and match.group(1) in self.problem_rows:
                            slugs.add(match.group(1))
                for slug in slugs:
                    self.problem_records[slug].append((path, group))

    def search_control(self, label: str) -> str:
        return ('<label for="query">' + ESC(label) + '</label><br>'
                '<input id="query" type="search" autocomplete="off">'
                '<p id="matches" class="meta" aria-live="polite"></p>')

    def generate_problem_navigation(self, destination: Path) -> None:
        intro = ('<p>Browse registered portfolio titles and literal status cells. Each problem page '
                 'joins its original portfolio row to catalog records that link to its directory '
                 'or are linked by a unique explicit anchor from that row. These are navigation '
                 'associations, not proof classifications, endorsements, or exhaustive literature searches. '
                 'Rows without an unambiguous title link remain in the full portfolio.</p>')
        index = [intro, self.search_control("Search problem titles, slugs and existing status wording"),
                 '<div class="problem-index">']
        labels = dict(zip(CANONICAL, LABELS))
        for slug, rows in sorted(self.problem_rows.items(), key=lambda item: (item[1][0][1].casefold(), item[0])):
            title = rows[0][1]
            link = '<a href="' + problem_page(slug) + '">'
            index.append('<article data-record><h2>' + link + ESC(title) + '</a></h2>'
                         '<small>' + ESC(slug) + '</small>' +
                         ''.join('<p>' + self.inline(PORTFOLIO, cells[1]) + '</p>' for _, _, cells in rows) +
                         '</article>')
            body = ['<p><a href="problem-navigator.html">All registered problems</a> · '
                    '<a href="' + ESC(original_url(self.revision, "problems/" + slug), quote=True) +
                    '">Problem directory at pinned revision</a></p>',
                    '<h2>Original portfolio record</h2>']
            for n, _, cells in rows:
                body.append('<article>' + self.source_link(PORTFOLIO, n) +
                            '<p><strong>Problem:</strong> ' + self.inline(PORTFOLIO, cells[0]) + '</p>' +
                            '<p><strong>Status:</strong> ' + self.inline(PORTFOLIO, cells[1]) + '</p>' +
                            '<p><strong>Current result / next obligation:</strong> ' +
                            self.inline(PORTFOLIO, cells[2]) + '</p></article>')
            body.append('<h2>Linked catalog records</h2><p class="meta">Expand the exact source records '
                        'in place, or follow their line links. A record may link several different problems.</p>')
            current = None
            for path, group in self.problem_records.get(slug, ()):
                if path != current:
                    current = path
                    body.append('<h3><a href="' + filename(path) + '">' +
                                ESC(labels.get(path, path.rsplit("/", 1)[-1])) + '</a></h3>')
                first = next((ANCHOR.sub("", line).strip() for _, line in group
                              if ANCHOR.sub("", line).strip()), "")
                preview = first[:160] + ("…" if len(first) > 160 else "")
                n = group[0][0]
                body.append('<details><summary>Line ' + str(n) + ': ' + ESC(preview) + '</summary>'
                            '<p><a href="' + filename(path) + '#record-line-' + str(n) +
                            '">Record in catalog</a> · ' + self.source_link(path, n) + '</p>' +
                            self.record_body(path, group) + '</details>')
            if current is None:
                body.append('<p>No matching literal catalog links were found in this edition. '
                            'This does not establish that the problem has no research or evidence.</p>')
            (destination / problem_page(slug)).write_text(self.page(title, "".join(body)), encoding="utf-8")
        index.append('</div>')
        (destination / "problem-navigator.html").write_text(
            self.page("Problem evidence navigator", "".join(index)), encoding="utf-8")

    def nav(self) -> str:
        items = ['<a href="index.html">Edition home</a>',
                 '<a href="problem-navigator.html">Problem navigator</a>']
        if self.problem_tree is not None:
            items.append('<a href="problem-directory.html">Complete directory tree</a>')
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
        self.prepare_problem_navigation()
        if self.problem_tree is not None:
            tree, entries = self.problem_tree
            write_problem_tree(destination, self.revision, tree, entries,
                               self.problem_rows, problem_page, self.page)
        home = ['<p>Open a catalog and search its existing wording. All mathematical claims, status labels and the verified solution count remain those of the canonical source. This edition does not reassess or count them.</p>',
                '<p>Every page includes the exact original Markdown and links to the immutable source. Simple Markdown links, bold and code are rendered; advanced syntax may remain literal. Source files are authoritative.</p>',
                '<h2>Browse by problem</h2><p><a href="problem-navigator.html">Problem evidence navigator</a> — '
                'find a registered problem and expand its linked portfolio and catalog records together, '
                'without loading the giant canonical catalogs.</p>',
                '<h2>Canonical research indexes</h2><ul>']
        for path, label in zip(CANONICAL, LABELS):
            if path in self.documents:
                home.append('<li><a href="' + filename(path) + '">' + ESC(label) + '</a></li>')
        home.append('</ul>')
        if self.problem_tree is not None:
            home.append('<h2>Complete tracked directory inventory</h2><p>'
                        '<a href="problem-directory.html">Browse every direct problems/ entry</a> '
                        'even beyond the GitHub Contents API limit; includes exact Git object metadata '
                        'and links to matching portfolio views.</p>')
        if any(RESULT_RECORD.fullmatch(path) for path in self.documents):
            home.append('<h2>Result records</h2><ul>')
            for path, text in self.documents.items():
                if RESULT_RECORD.fullmatch(path):
                    title = text.split("\n", 1)[0].removeprefix("# ")
                    home.append('<li><a href="' + filename(path) + '">' + ESC(title) + '</a></li>')
        else:
            home.append('<h2>Linked detailed accounts</h2><ul>')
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
        self.generate_problem_navigation(destination)
        print(f"Problem navigator: {len(self.problem_rows)} distinct linked directory names; "
              f"{sum(map(len, self.problem_records.values()))} problem-to-record links (navigation only)")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rev", default="HEAD", help="committed revision to read")
    parser.add_argument("--output", required=True, type=Path, help="new output directory (must not exist)")
    args = parser.parse_args()
    revision, documents = read_snapshot(args.rev)
    Edition(revision, documents, read_problem_tree(ROOT, revision)).generate(args.output)
    print(f"Reading edition: {len(documents)} source documents at {revision}; open {args.output / 'index.html'}")


if __name__ == "__main__":
    main()
