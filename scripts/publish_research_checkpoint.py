"""Replay a prepared single-parent research commit; never execute its contents.

Optional publication fallback. No mathematical review or new lease is implied.
"""
import collections
from dataclasses import dataclass
import datetime as dt
import difflib
import json
import os
import re
import subprocess
import time

if __package__:
    from . import result_records
else:
    import result_records

INDEXES = frozenset({"problems/README.md", "results/README.md",
    "results/complete-solutions.md", "results/candidate-solutions.md",
    "results/partial-results.md", "results/extended-synthesis.md",
    "results/current-findings-detail.md"})
CATALOG_RECORD_INDEXES = frozenset({"results/candidate-solutions.md", "results/partial-results.md"})
RECORD_INDEXES = frozenset({"problems/README.md", "results/README.md"}) | CATALOG_RECORD_INDEXES
ROOT = "results/README.md"
LEDGER = "results/complete-solutions.md"
LEDGER_HEADER = "# Detailed research catalog — complete solutions\n\n".encode()
COUNT = re.compile(rb"(?m)^\*\*(0|[1-9][0-9]*) internally verified complete original-problem solutions\*\*([^\r\n]*)(\r?\n|$)")
LEDGER_ENTRY = re.compile(rb'(?m)^<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"></a>\n(?:\n)?### [^\n]+\n')
SELF = ("scripts/publish_research_checkpoint.py",
        ".github/workflows/publish-research-checkpoint.yml")
SHA = re.compile(r"[0-9a-f]{40}")
ANCHOR = re.compile(rb'<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"></a>')
MODES = {"100644", "100755"}
PATCH_MANIFEST = ".checkpoint-patches.json"
PATCH_MANIFEST_LIMIT = 1024 * 1024
PATCH_INDEX_LIMIT = 64 * 1024 * 1024
PATCH_EDIT_LIMIT = 64


def require(ok, message):
    if not ok:
        raise ValueError(message)


def git(*args, data=None, check=True):
    p = subprocess.run(["git", *args], input=data, capture_output=True)
    if check and p.returncode:
        raise RuntimeError(f"git {args[0]}: {p.stderr.decode(errors='replace')}")
    return p


def out(*args):
    return git(*args).stdout.decode("utf-8").strip()


def safe_path(path):
    require(isinstance(path, str) and re.fullmatch(r"[A-Za-z0-9_.-]+(?:/[A-Za-z0-9_.-]+)*", path)
            and all(s.lower() not in {".", "..", ".git"} for s in path.split("/")),
            f"Invalid path: {path!r}")
    return path


def obj(ref, path):
    p = git("rev-parse", "--verify", f"{ref}:{path}", check=False)
    return p.stdout.decode().strip() if p.returncode == 0 else None


def mode(ref, path):
    raw = git("ls-tree", "-z", ref, "--", path).stdout
    if not raw:
        return None
    entry = raw.rstrip(b"\0")
    require(b"\0" not in entry and entry.split(b"\t", 1)[1].decode() == path,
            "Ambiguous tree entry: " + path)
    return entry.split(b" ", 1)[0].decode()


def read(ref, path):
    return git("show", f"{ref}:{path}").stdout


def write_checked_tree(replacement_blobs):
    """Keep immutable inherited entries lazy; materialize every staged replacement.

    read-tree supplies the complete pinned base/transport tree. The ordinary
    write-tree existence scan in a partial clone fetches *all* its missing
    blobs, including unrelated research. Only the replacement blobs need
    local validation here. The exact changed-path/object checks and non-force
    push still follow; inherited objects already belong to the pinned tree.
    """
    blobs = sorted({sha for sha in replacement_blobs if sha is not None})
    require(all(SHA.fullmatch(sha) for sha in blobs), "Invalid staged blob SHA")
    if blobs:
        actual = git("cat-file", "--batch-check=%(objectname) %(objecttype)",
                     data=("\n".join(blobs) + "\n").encode("ascii")).stdout.splitlines()
        expected = [f"{sha} blob".encode("ascii") for sha in blobs]
        require(actual == expected, "Missing or non-blob staged replacement")
    return out("write-tree", "--missing-ok")


def allowed(path, agent, status):
    safe_path(path)
    if ".lease.json" in path.split("/") or path == f"agents/{agent}/{PATCH_MANIFEST}":
        return False
    if path in INDEXES:
        return status == "M"
    if result_records.RECORD_PATH.fullmatch(path):
        return True
    if re.fullmatch(r"problems/[a-z0-9][a-z0-9-]*/.+", path):
        return True
    if re.fullmatch(r"results/catalog-details-[0-9]{8}-[a-z0-9-]+\.md", path):
        return True
    if path.startswith("agents/" + agent + "/"):
        return True
    # Messages are new files only; nobody else's mailbox is edited/deleted.
    return status == "A" and bool(re.fullmatch(
        r"communications/(?:broadcast/[0-9]{4}/[0-9]{2}/[0-9]{2}/[0-9]{2}|agent[1-9][0-9]*)/[^/]+\.md", path))


def diff_paths(parent, prepared):
    parts = git("diff", "--name-status", "--no-renames", "-z", parent, prepared).stdout.split(b"\0")
    require(parts.pop() == b"" and len(parts) % 2 == 0, "Malformed prepared diff")
    return [(parts[i].decode(), parts[i+1].decode()) for i in range(0, len(parts), 2)]


def anchor_counts(data):
    return collections.Counter(ANCHOR.findall(data))


def replay_hunks(data, hunks, path):
    # Locate all exact original full-line contexts in the *unmodified* input.
    # Replacements may not cause a later hunk to match newly inserted text.
    edits = []
    last = 0
    for old, new, at_start, at_end in hunks:
        pos = data.find(old)
        require(pos >= last and data.find(old, pos + 1) < 0 and pos >= 0,
                "Changed, moved or ambiguous index context: " + path)
        end = pos + len(old)
        require((pos == 0 or data[pos-1:pos] == b"\n") and
                (old.endswith(b"\n") or end == len(data)) and
                (not at_start or pos == 0) and (not at_end or end == len(data)),
                "Index context no longer at original boundary: " + path)
        edits.append((pos, end, new))
        last = end
    result = data
    for pos, end, new in reversed(edits):
        result = result[:pos] + new + result[end:]
    before, after = anchor_counts(data), anchor_counts(result)
    require(all(n <= max(1, before[a]) for a, n in after.items()),
            "Duplicate explicit catalog anchor introduced: " + path)
    return result


def make_hunks(old, new, path):
    # Exact UTF-8 bytes; no whitespace normalization, fuzzy patch or count bump.
    old.decode("utf-8")
    new.decode("utf-8")
    a, b = old.splitlines(keepends=True), new.splitlines(keepends=True)
    hunks = []
    for group in difflib.SequenceMatcher(None, a, b, autojunk=False).get_grouped_opcodes(2):
        _, i, _, k, _ = group[0]
        _, _, j, _, l = group[-1]
        left, right = b"".join(a[i:j]), b"".join(b[k:l])
        require(left.strip() and left != right, "Empty or invalid index context: " + path)
        hunks.append((left, right, i == 0, j == len(a)))
    require(hunks and replay_hunks(old, hunks, path) == new,
            "Prepared index diff cannot be reconstructed exactly: " + path)
    return hunks



@dataclass(frozen=True)
class RecordReplay:
    edits: tuple


def record_lines(data, path, *, legacy_bad_rows=None):
    """Return record identities; optionally collect legacy bad pipe counts.

    Only prepared-parent/reconstruction reads may opt into legacy collection.
    The live destination always requires a valid contiguous portfolio table.
    Even legacy rows must have identifiable, canonical first links.
    """
    data.decode("utf-8")
    lines = data.splitlines(keepends=True)
    plain = [line.rstrip(b"\r\n") for line in lines]
    records = {}
    if path == "problems/README.md":
        header = b"| Problem | Status | Current result / next obligation |"
        headers = [i for i, line in enumerate(plain) if line == header]
        require(len(headers) == 1, "Expected one portfolio table header")
        h = headers[0]
        require(h + 1 < len(plain) and re.fullmatch(rb"\|(?:\s*:?-{3,}:?\s*\|){3}\s*", plain[h+1]),
                "Missing portfolio table separator")
        i = h + 2
        while i < len(plain) and plain[i].startswith(b"|"):
            row = plain[i]
            first = re.match(rb"^\|\s*\[[^\]]+\]\(([^()\s]+)\)", row)
            label = first.group(1).decode("utf-8", errors="replace")[:160] if first else "(missing first link)"
            require(row.endswith(b"|") and first is not None,
                    f"Malformed portfolio row at line {i+1}: {label}")
            delimiters = [m.end()-1 for m in re.finditer(rb"(\\*)\|", row)
                          if len(m.group(1)) % 2 == 0]
            pipes = len(delimiters)
            if pipes != 4:
                require(legacy_bad_rows is not None,
                        f"Malformed portfolio row at line {i+1}: {label}; {pipes} unescaped pipes, expected 4")
                legacy_bad_rows.add(i)
            else:
                require(delimiters[-1] == len(row)-1 and first.end() <= delimiters[1],
                        f"Malformed portfolio row at line {i+1}: {label}; misplaced table delimiter")
            target = first.group(1).split(b"#", 1)[0].split(b"?", 1)[0]
            require(re.fullmatch(rb"[a-z0-9][a-z0-9-]*/[^\s]+", target)
                    and all(p not in {b"", b".", b".."} for p in target.split(b"/")),
                    f"Noncanonical portfolio problem link at line {i+1}: {label}; expected a problem-relative file path")
            records[i] = first.group(0)
            i += 1
        detached = next((j for j in range(i, len(plain)) if plain[j].startswith(b"|")), None)
        if detached is not None:
            nonblank = next((j for j in range(i, detached) if not re.fullmatch(rb"[ \t]*", plain[j])), None)
            detail = "blank-only gap" if nonblank is None else (
                f"nonblank interruption at line {nonblank+1}: "
                f"{plain[nonblank][:160].decode('utf-8', errors='replace')!r}")
            raise ValueError(f"Empty or detached portfolio table: interruption at lines {i+1}..{detached}; "
                             f"first detached row at line {detached+1}; {detail}")
        require(records, "Empty or detached portfolio table: no rows after separator")
    elif path == "results/README.md":
        # Only standalone top-level bold-led bullets, never a partial paragraph,
        # a count line, a multi-line block or a heading. A section move fails.
        require(not any(line.lstrip().startswith((bytes([96])*3, b"~~~")) for line in plain),
                "Fenced index content not supported by complete-record replay")
        heading = re.compile(rb"^#{1,6} ")
        bullet = re.compile(rb"^- \*\*(.+?)\*\*")
        anchored = re.compile(rb'^- (<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"></a>) \*\*(.+?)\*\*')
        counts = anchor_counts(data)
        next_nonblank = None
        ends = set()
        for i in range(len(plain) - 1, -1, -1):
            if next_nonblank is None or next_nonblank.startswith(b"- ") or heading.match(next_nonblank):
                ends.add(i)
            if plain[i].strip():
                next_nonblank = plain[i]
        section = None
        for i, line in enumerate(plain):
            if heading.match(line):
                section = line
            if section is None or i not in ends:
                continue
            a = anchored.match(line)
            m = bullet.match(line)
            if a and counts[a.group(2)] == 1:
                # The exact explicit tag, not a mutable status heading,
                # identifies this standalone bullet within its section.
                records[i] = (section, a.group(1))
            elif m:
                records[i] = (section, m.group(0))
    else:
        raise ValueError("Unsupported complete-record replay index: " + path)
    return lines, records


def replay_records(data, plan, path, *, reconstruct_legacy=False):
    # A legacy exception is used solely to reconstruct the prepared bytes.
    # Fresh main always uses the strict parser; a malformed live table is not
    # published around. Legacy rows still participate in identity uniqueness.
    legacy = set() if reconstruct_legacy else None
    lines, records = record_lines(data, path, legacy_bad_rows=legacy)
    positions = collections.defaultdict(list)
    for pos, key in records.items():
        positions[key].append(pos)
    last = -1
    for key, old, new in plan.edits:
        matches = positions[key]
        require(len(matches) == 1 and matches[0] > last and lines[matches[0]] == old,
                "Changed, moved or ambiguous complete index record: " + path)
        last = matches[0]
        require(legacy is None or last not in legacy, "Malformed prepared target row")
        lines[last] = new
    result = b"".join(lines)
    after_legacy = set() if reconstruct_legacy else None
    after_lines, after_records = record_lines(result, path, legacy_bad_rows=after_legacy)
    require(after_records == records and len(after_lines) == len(lines) and after_legacy == legacy,
            "Complete-record replay changed index structure: " + path)
    before, after = anchor_counts(data), anchor_counts(result)
    require(all(n <= max(1, before[a]) for a, n in after.items()),
            "Duplicate explicit catalog anchor introduced: " + path)
    return result


def make_record_replay(old, new, path):
    """Select only pure same-identity complete-record replacements."""
    legacy_a, legacy_b = set(), set()
    try:
        a, ak = record_lines(old, path, legacy_bad_rows=legacy_a)
        b, bk = record_lines(new, path, legacy_bad_rows=legacy_b)
    except (ValueError, UnicodeError):
        return None
    if len(a) != len(b) or ak != bk or legacy_a != legacy_b:
        return None
    counts = collections.Counter(ak.values())
    edits = []
    for i, (left, right) in enumerate(zip(a, b)):
        if left == right:
            continue
        if i in legacy_a or i not in ak or counts[ak[i]] != 1:
            return None
        if path == "results/README.md" and ak[i][1].startswith(b"<a ") and anchor_counts(left) != anchor_counts(right):
            return None
        edits.append((ak[i], left, right))
    if not edits:
        return None
    plan = RecordReplay(tuple(edits))
    require(replay_records(old, plan, path, reconstruct_legacy=True) == new,
            "Prepared complete-record replay cannot be reconstructed: " + path)
    return plan





@dataclass(frozen=True)
class RootHeadingReplay:
    edits: tuple


# The root synthesis also contains simple level-two accounts instead of
# bold-led bullets. A whole heading account, never an individual paragraph,
# is the guarded record. The restricted grammar excludes lists, nested
# headings, wrapped prose and unlabelled continuations.
ROOT_SECTION_HEADING = re.compile(rb"(?m)^#{1,6} [^\n]+\n")
ROOT_SECTION_LABEL = re.compile(
    rb"(?:\[[^\]\n]+\]\([^()\n]+\)|\*\*[^*\n]+\*\*)(?:[ \t:.,;]|$)")


def root_heading_sections(data):
    data.decode("utf-8")
    require(b"\r" not in data and data.startswith(b"# ") and
            not re.search(rb"(?m)^[ \t]*(?:\x60{3}|~{3})", data) and
            b"<!--" not in data, "Unsupported root heading-account syntax")
    headings = list(ROOT_SECTION_HEADING.finditer(data))
    require(sum(h.group().startswith(b"# ") for h in headings) == 1,
            "Expected one root title")
    counts = collections.Counter(h.group() for h in headings)
    records = {}
    for i, h in enumerate(headings):
        key = h.group()
        if (not key.startswith(b"## ") or counts[key] != 1 or
                h.start() < 2 or data[h.start()-2:h.start()] != b"\n\n"):
            continue
        following = headings[i+1] if i+1 < len(headings) else None
        # A nested heading belongs to this account and is not supported.
        if following and not following.group().startswith(b"## "):
            continue
        stop = following.start() if following else len(data)
        raw = data[h.end():stop]
        if (not raw.startswith(b"\n") or not raw.endswith(b"\n") or
                (following and not raw.endswith(b"\n\n"))):
            continue
        body = raw[1:].rstrip(b"\n")
        paragraphs = body.split(b"\n\n")
        if (not body or COUNT.search(body) or any(
                b"\n" in p or not ROOT_SECTION_LABEL.match(p)
                for p in paragraphs)):
            continue
        # Leave the live blank-line separator outside the guarded span.
        records[key] = (h.start(), h.end()+1+len(body))
    return records


def replay_root_heading_sections(data, plan):
    records = root_heading_sections(data)
    edits = []
    last = -1
    for key, old, new in plan.edits:
        span = records.get(key)
        require(span is not None and span[0] > last and
                data[span[0]:span[1]] == old,
                "Changed, moved or ambiguous root heading account")
        last = span[1]
        edits.append((*span, new))
    result = data
    for start, end, new in reversed(edits):
        result = result[:start] + new + result[end:]
    after = root_heading_sections(result)
    require(all(key in after and result[after[key][0]:after[key][1]] == new
                for key, _, new in plan.edits),
            "Root heading replay changed account structure")
    require(anchor_counts(result) == anchor_counts(data),
            "Root heading replay changed explicit catalog anchors")
    return result


def make_root_heading_replay(old, new):
    """Select only exact whole-account replacements with stable headings."""
    try:
        a, b = root_heading_sections(old), root_heading_sections(new)
        edits = []
        for key, (start, end) in a.items():
            if key not in b:
                continue
            left = old[start:end]
            i, j = b[key]
            right = new[i:j]
            if left != right:
                if anchor_counts(left) != anchor_counts(right):
                    return None
                edits.append((key, left, right))
        if not edits:
            return None
        plan = RootHeadingReplay(tuple(edits))
        return plan if replay_root_heading_sections(old, plan) == new else None
    except (ValueError, UnicodeError):
        return None


@dataclass(frozen=True)
class PortfolioAppendReplay:
    rows: tuple
    slugs: tuple


def portfolio_slug(row):
    # record_lines has already established the canonical first link.
    first = re.match(rb"^\|\s*\[[^\]]+\]\(([^()\s]+)\)", row)
    return first.group(1).split(b"/", 1)[0]


def replay_portfolio_append(data, plan):
    path = "problems/README.md"
    lines, records = record_lines(data, path)
    end = max(records) + 1
    existing = {portfolio_slug(lines[i]) for i in records}
    require(not existing.intersection(plan.slugs),
            "Prepared new portfolio slug already registered; reconcile instead of appending")
    require(lines[end-1].endswith(b"\n"), "Live portfolio table has no final row terminator")
    result = b"".join(lines[:end] + list(plan.rows) + lines[end:])
    record_lines(result, path)
    before, after = anchor_counts(data), anchor_counts(result)
    require(all(n <= max(1, before[a]) for a, n in after.items()),
            "Duplicate explicit catalog anchor introduced: " + path)
    return result


def make_portfolio_append(old, new):
    """Only append complete, previously unregistered distinct-slug rows."""
    path = "problems/README.md"
    try:
        a, ak = record_lines(old, path)
        b, bk = record_lines(new, path)
    except (ValueError, UnicodeError):
        return None
    end, count = max(ak) + 1, len(bk) - len(ak)
    if count <= 0 or a[:end] != b[:end] or a[end:] != b[end+count:]:
        return None
    if not a[end-1].endswith(b"\n") or set(bk) != set(ak) | set(range(end, end+count)):
        return None
    rows = tuple(b[end:end+count])
    if not all(row.endswith(b"\n") for row in rows):
        return None
    slugs = tuple(portfolio_slug(row) for row in rows)
    if len(set(slugs)) != len(slugs) or set(slugs) & {portfolio_slug(a[i]) for i in ak}:
        return None
    plan = PortfolioAppendReplay(rows, slugs)
    try:
        require(replay_portfolio_append(old, plan) == new,
                "Prepared portfolio append cannot be reconstructed exactly")
    except (ValueError, UnicodeError):
        return None
    return plan


# The unfinished-work portfolio introduced a shared numeric summary. Unlike
# arbitrary prose, these two counters are derived from the open dossier rows
# and the result-record scoreboard, respectively.
COMPACT_COUNT = re.compile(
    rb"(?m)^\*\*(0|[1-9][0-9]*) open research dossiers \xc2\xb7 "
    rb"(0|[1-9][0-9]*) complete candidates awaiting verification\.\*\*(?= |$)"
)


@dataclass(frozen=True)
class CompactPortfolioReplay:
    edits: tuple
    insertions: tuple
    candidate_delta: int


def compact_portfolio(data):
    """Recognize the current one-row-per-dossier format, not a legacy catalog."""
    lines, records = record_lines(data, "problems/README.md")
    start, end = min(records), max(records) + 1
    matches = list(COMPACT_COUNT.finditer(b"".join(lines[:start])))
    require(len(matches) == 1 and len(list(COMPACT_COUNT.finditer(data))) == 1,
            "Expected one compact portfolio count line")
    order, rows = [], {}
    for i in range(start, end):
        row = lines[i]
        m = re.match(rb"^\|\s*\[[^\]]+\]\(([a-z0-9][a-z0-9-]*)/README\.md\)", row)
        label = records[i].decode("utf-8", errors="replace")[:160]
        require(m is not None and row.endswith(b"\n"),
                f"Noncanonical compact portfolio row at line {i+1}: {label}; expected slug/README.md and newline")
        slug = m.group(1)
        if slug in rows:
            raise ValueError(f"Duplicate compact portfolio dossier {slug.decode()} at line {i+1}; "
                             f"first at line {start + order.index(slug) + 1}")
        order.append(slug)
        rows[slug] = row
    return b"".join(lines[:start]), order, rows, b"".join(lines[end:]), matches[0]


def validate_portfolio_output(before, after):
    """Apply the current compact format to every portfolio publication route.

    A legacy multi-question table without the compact count header retains
    its historical grammar. A compact destination cannot evade the stricter
    check by deleting that header. Only validate the resulting bytes so an
    explicitly guarded exact repair of a malformed live index remains possible.
    """
    if COMPACT_COUNT.search(before) or COMPACT_COUNT.search(after):
        compact_portfolio(after)
    else:
        record_lines(after, "problems/README.md")


def compact_open_count(rows):
    count = 0
    for row in rows.values():
        pipes = [m.end()-1 for m in re.finditer(rb"(\\*)\|", row)
                 if len(m.group(1)) % 2 == 0]
        if row[pipes[1]+1:pipes[2]].strip() == b"Open for research":
            count += 1
    return count


def set_compact_counts(prefix, count, opened, candidate):
    require(opened >= 0 and candidate >= 0, "Compact portfolio counters would become negative")
    for field, value in ((2, candidate), (1, opened)):
        i, j = count.span(field)
        prefix = prefix[:i] + str(value).encode("ascii") + prefix[j:]
    return prefix


def compact_rows(data, plan):
    prefix, order, rows, suffix, counts = compact_portfolio(data)
    for slug, old, new in plan.edits:
        require(rows.get(slug) == old, "Changed or missing compact portfolio row: " + slug.decode())
        if new is None:
            del rows[slug]
            order.remove(slug)
        else:
            rows[slug] = new
    for slug, row, anchor in plan.insertions:
        require(slug not in rows, "Compact portfolio dossier already registered: " + slug.decode())
        require(anchor is None or anchor in rows, "Compact portfolio insertion anchor disappeared")
        pos = len(order) if anchor is None else order.index(anchor)
        order.insert(pos, slug)
        rows[slug] = row
    require(bool(order), "Cannot replay an empty compact portfolio")
    return prefix, order, rows, suffix, counts


def make_compact_portfolio_replay(old, new, touched, candidate_delta, prepared_candidate):
    """Exact pure row edits/insertions/removals plus validated derived counters.

    A dossier may be newly visible in this unfinished index even when its
    directory predates the registration. Every edited slug must have a touched
    problem tree, so the existing whole-dossier guard protects its evidence.
    The insertion anchor is a unique live dossier identity, not adjacent prose.
    """
    try:
        a, ak, ar, az, ac = compact_portfolio(old)
        b, bk, br, bz, bc = compact_portfolio(new)
    except (ValueError, UnicodeError):
        return None
    if az != bz or set_compact_counts(a, ac, 0, 0) != set_compact_counts(b, bc, 0, 0):
        return None
    if [k for k in ak if k in br] != [k for k in bk if k in ar]:
        return None
    edits = tuple((k, ar[k], br.get(k)) for k in ak if ar[k] != br.get(k))
    insertions = []
    anchor = None
    for k in reversed(bk):
        if k in ar:
            anchor = k
        else:
            insertions.append((k, br[k], anchor))
    insertions.reverse()
    if not edits and not insertions:
        return None
    if not ({e[0] for e in edits} | {e[0] for e in insertions}) <= touched:
        return None
    open_delta = compact_open_count(br) - compact_open_count(ar)
    opened, candidate = int(bc.group(1)), int(bc.group(2))
    # These two counters are derived metadata, not mathematical evidence.
    # A writer may have copied the parent header verbatim. Accept that exact
    # value as well as a correct delta/absolute total, but not an arbitrary
    # changed number. The reconstruction below still checks every prepared byte;
    # live replay derives both counts from rows and the validated scoreboard.
    parent_open, parent_candidate = int(ac.group(1)), int(ac.group(2))
    if opened not in (parent_open, parent_open + open_delta, compact_open_count(br)):
        return None
    if candidate not in (parent_candidate, parent_candidate + candidate_delta, prepared_candidate):
        return None
    plan = CompactPortfolioReplay(edits, tuple(insertions), candidate_delta)
    prefix, order, rows, suffix, counts = compact_rows(old, plan)
    require(set_compact_counts(prefix, counts, opened, candidate)
            + b"".join(rows[k] for k in order) + suffix == new,
            "Prepared compact portfolio cannot be reconstructed exactly")
    return plan


def replay_compact_portfolio(data, plan, scoreboard):
    prefix, order, rows, suffix, counts = compact_rows(data, plan)
    _, pending, _ = result_records.counter_matches(scoreboard)
    candidate = int(pending.group(2)) + plan.candidate_delta
    revised = (set_compact_counts(prefix, counts, compact_open_count(rows), candidate)
               + b"".join(rows[k] for k in order) + suffix)
    compact_portfolio(revised)
    before, after = anchor_counts(data), anchor_counts(revised)
    require(all(n <= max(1, before[a]) for a, n in after.items()),
            "Duplicate explicit catalog anchor introduced: problems/README.md")
    return revised



@dataclass(frozen=True)
class CatalogRecordReplay:
    edits: tuple


# The catalogs contain mixed legacy layouts, including inline anchors,
# multi-paragraph accounts and aliases. Only a standalone anchor + heading
# + ordinary single-line paragraphs with explicit follow-up labels is eligible.
CATALOG_RECORD = re.compile(
    rb'(?m)^<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"></a>\n'
    rb'(?:\n)?#{2,3} [^\n]+\n\n')
CATALOG_BOUNDARY = re.compile(
    rb'(?m)^(?:- )?<a (?:name|id)="entry-[A-Za-z0-9._-]+"></a>(?:\n| )')
CATALOG_FOLLOWUP = re.compile(rb'(?:\*\*[^*\n]+\*\*|\[[^\]\n]+\]\([^()\n]+\))(?:[ \t:.,;]|$)')
CATALOG_HEADERS = {
    "results/candidate-solutions.md":
        "# Detailed research catalog — candidate solutions awaiting review\n".encode(),
    "results/partial-results.md":
        "# Detailed research catalog — significant partial results\n".encode(),
}


def catalog_records(data, path):
    data.decode("utf-8")
    require(data.startswith(CATALOG_HEADERS[path]) and b"\r" not in data,
            "Unsupported catalog header or line endings: " + path)
    require(not re.search(rb"(?m)^[ \t]*(?:\x60{3}|~{3})", data),
            "Fenced catalog content not supported by record replay: " + path)
    counts = anchor_counts(data)
    records = {}
    for m in CATALOG_RECORD.finditer(data):
        # No alias or other adjacent nonblank line before the target anchor.
        if counts[m.group(1)] != 1 or data[m.start()-2:m.start()] != b"\n\n":
            continue
        boundary = CATALOG_BOUNDARY.search(data, m.end())
        stop = boundary.start() if boundary else len(data)
        raw = data[m.end():stop]
        body = raw.rstrip(b"\n")
        end = m.end() + len(body)
        if boundary and stop - end < 2:
            continue
        paragraphs = re.split(rb"\n{2,}", body)
        if (ANCHOR.search(body) or any(not p.strip() or b"\n" in p or
                p.startswith((b"#", b"- ", b"* ", b"<a ", b">", b" ", b"\t"))
                for p in paragraphs)):
            continue
        # Additional paragraphs must visibly begin with a bold or linked
        # label. Unlabeled prose, wrapped lines, aliases and subheadings
        # remain strict-context-only. Guard the whole record, not a paragraph.
        if any(not CATALOG_FOLLOWUP.match(p) for p in paragraphs[1:]):
            continue
        key = (m.group(1), m.group(0))
        records[key] = (m.start(), end)
    return records


def replay_catalog_records(data, plan, path):
    records = catalog_records(data, path)
    edits = []
    last = -1
    for key, old, new in plan.edits:
        span = records.get(key)
        require(span is not None and span[0] > last and data[span[0]:span[1]] == old,
                "Changed, moved or ambiguous standalone catalog record: " + path)
        last = span[1]
        edits.append((*span, new))
    result = data
    for start, end, new in reversed(edits):
        result = result[:start] + new + result[end:]
    after = catalog_records(result, path)
    require(all(key in after and result[after[key][0]:after[key][1]] == new
                for key, _, new in plan.edits),
            "Catalog replay changed record structure: " + path)
    before_counts, after_counts = anchor_counts(data), anchor_counts(result)
    require(all(n <= max(1, before_counts[a]) for a, n in after_counts.items()),
            "Duplicate explicit catalog anchor introduced: " + path)
    return result


def make_catalog_replay(old, new, path):
    try:
        a, b = catalog_records(old, path), catalog_records(new, path)
        edits = []
        for key, (start, end) in a.items():
            if key not in b:
                continue
            left = old[start:end]
            i, j = b[key]
            right = new[i:j]
            if left != right:
                edits.append((key, left, right))
        if not edits:
            return None
        plan = CatalogRecordReplay(tuple(edits))
        # No changes outside complete same-identity records, including
        # headings, inter-record separators, record insertions/deletions or ordering.
        return plan if replay_catalog_records(old, plan, path) == new else None
    except (ValueError, UnicodeError):
        return None


@dataclass(frozen=True)
class CatalogPrependReplay:
    inserted: bytes
    entries: tuple
    slugs: tuple


def replay_catalog_prepend(data, plan, path):
    header = CATALOG_HEADERS[path] + b"\n"
    require(data.startswith(header) and CATALOG_BOUNDARY.match(data, len(header)),
            "Live catalog front changed or has no anchored boundary: " + path)
    counts = anchor_counts(data)
    for (anchor, _), _span in plan.entries:
        require(not counts[anchor], "Prepared catalog anchor already exists: " + anchor.decode())
    for slug in plan.slugs:
        require(b"/problems/" + slug + b"/" not in data,
                "Prepared catalog problem already mentioned; reconcile: " + slug.decode())
    result = header + plan.inserted + data[len(header):]
    parsed = catalog_records(result, path)
    require(all(parsed.get(key) == span for key, span in plan.entries),
            "Catalog prepend changed standalone record boundaries: " + path)
    return result


def make_catalog_prepend(old, new, path):
    """Only pure front insertions of distinct, previously unmentioned dossiers."""
    header = CATALOG_HEADERS[path] + b"\n"
    tail = old[len(header):]
    if (not old.startswith(header) or not new.startswith(header) or not tail
            or not new.endswith(tail) or len(new) <= len(old)):
        return None
    inserted = new[len(header):len(new)-len(tail)]
    block = header + inserted
    try:
        entries = tuple(sorted(catalog_records(block, path).items(), key=lambda item: item[1]))
        if not entries or entries[0][1][0] != len(header):
            return None
        if anchor_counts(inserted) != collections.Counter(key[0] for key, _ in entries):
            return None
        slugs = []
        for i, (_, (start, end)) in enumerate(entries):
            stop = entries[i+1][1][0] if i+1 < len(entries) else len(block)
            separator = block[end:stop]
            if len(separator) < 2 or separator.strip(b"\n"):
                return None
            record = block[start:end]
            linked = set(re.findall(rb"\]\(\.\./problems/([a-z0-9][a-z0-9-]*)/[^()\s]+\)", record))
            mentioned = set(re.findall(rb"/problems/([a-z0-9][a-z0-9-]*)/", record))
            if len(linked) != 1 or linked != mentioned:
                return None
            slugs.append(next(iter(linked)))
        if len(set(slugs)) != len(slugs):
            return None
        plan = CatalogPrependReplay(inserted, entries, tuple(slugs))
        return plan if replay_catalog_prepend(old, plan, path) == new else None
    except (ValueError, UnicodeError):
        return None


@dataclass(frozen=True)
class PromotionRootReplay:
    old_count: int
    delta: int
    suffix: bytes
    body: object


@dataclass(frozen=True)
class LedgerPrependReplay:
    inserted: bytes
    anchors: tuple


def count_line(data):
    matches = list(COUNT.finditer(data))
    require(len(matches) == 1, "Expected one authoritative verified count line")
    m = matches[0]
    return m, int(m.group(1)), m.group(2) + m.group(3)


def set_count(data, match, count):
    a, b = match.span(1)
    return data[:a] + str(count).encode() + data[b:]


def promotion_options(value, replay):
    require(isinstance(value, dict) and set(value) == {"count_delta", "ledger_anchors"},
            "Promotion replay needs explicit count_delta and ledger_anchors")
    delta, anchors = value["count_delta"], value["ledger_anchors"]
    require(type(delta) is int and delta > 0 and isinstance(anchors, list) and anchors
            and all(isinstance(a, str) and re.fullmatch(r"entry-[A-Za-z0-9._-]+", a) for a in anchors)
            and len(anchors) == len(set(anchors)), "Invalid explicit promotion options")
    require({ROOT, LEDGER} <= set(replay), "Promotion replay requires both root and ledger opt-in")
    return delta, tuple(a.encode() for a in anchors)


def make_promotion_root(old, new, delta, record_mode=False):
    _, before, suffix = count_line(old)
    m, after, new_suffix = count_line(new)
    require(after == before + delta and suffix == new_suffix,
            "Prepared count delta or count-line suffix does not match explicit promotion")
    neutral = set_count(new, m, before)
    require(old != neutral, "Prepared promotion must also update root synthesis")
    body = make_record_replay(old, neutral, ROOT) if record_mode else None
    if body is None and record_mode:
        body = make_root_heading_replay(old, neutral)
    if body is None:
        body = make_hunks(old, neutral, ROOT)
    plan = PromotionRootReplay(before, delta, suffix, body)
    require(replay_promotion_root(old, plan) == new,
            "Prepared root promotion cannot be reconstructed exactly")
    return plan


def replay_promotion_root(data, plan):
    m, count, suffix = count_line(data)
    require(suffix == plan.suffix and count >= plan.old_count,
            "Live count metadata changed or count decreased; reconcile promotion")
    neutral = set_count(data, m, plan.old_count)
    body = plan.body
    if isinstance(body, RootHeadingReplay):
        revised = replay_root_heading_sections(neutral, body)
    elif isinstance(body, RecordReplay):
        revised = replay_records(neutral, body, ROOT)
    else:
        revised = replay_hunks(neutral, body, ROOT)
    m, count_after, suffix_after = count_line(revised)
    require(count_after == plan.old_count and suffix_after == plan.suffix,
            "Root replay unexpectedly modified authoritative count line")
    return set_count(revised, m, count + plan.delta)


def make_ledger_prepend(old, new, anchors):
    old.decode("utf-8")
    new.decode("utf-8")
    require(old.startswith(LEDGER_HEADER) and new.startswith(LEDGER_HEADER),
            "Prepared ledger header changed")
    tail = old[len(LEDGER_HEADER):]
    require(bool(tail) and new.endswith(tail) and len(new) > len(old),
            "Promotion ledger must only prepend complete new records")
    inserted = new[len(LEDGER_HEADER):len(new)-len(tail)]
    records = list(LEDGER_ENTRY.finditer(inserted))
    require(bool(records) and records[0].start() == 0 and inserted.endswith(b"\n\n")
            and tuple(m.group(1) for m in records) == anchors
            and anchor_counts(inserted) == collections.Counter(anchors),
            "Prepared ledger entries do not match explicit unique anchors")
    for i, m in enumerate(records):
        end = records[i+1].start() if i+1 < len(records) else len(inserted)
        require(inserted[m.end():end].strip() and inserted[:end].endswith(b"\n\n"),
                "Empty or incomplete prepared ledger record")
    plan = LedgerPrependReplay(inserted, anchors)
    require(replay_ledger_prepend(old, plan) == new,
            "Prepared ledger promotion cannot be reconstructed exactly")
    return plan


def replay_ledger_prepend(data, plan):
    data.decode("utf-8")
    require(data.startswith(LEDGER_HEADER), "Live ledger header changed")
    current = anchor_counts(data)
    require(not any(current[a] for a in plan.anchors),
            "Promotion ledger anchor already exists; reconcile instead of counting again")
    return LEDGER_HEADER + plan.inserted + data[len(LEDGER_HEADER):]



def check_lease(ref, agent, lease):
    path = f"agents/{agent}/.lease.json"
    require(mode(ref, path) == "100644" and json.loads(read(ref, path)) == lease,
            "Identity lease lost or changed")
    stamp = dt.datetime.fromisoformat(lease["claimed_at"].replace("Z", "+00:00"))
    require(stamp.tzinfo is not None, "Lease timestamp must be timezone aware")
    age = (dt.datetime.now(dt.timezone.utc) - stamp).total_seconds()
    require(0 <= age < 6000, "Lease is future-dated or at least 100 minutes old")



def apply_literal_index_patches(data, edits):
    """Apply exact full-LF-line spans to one pinned UTF-8 blob, never fuzzily."""
    require(isinstance(data, bytes) and 0 < len(data) <= PATCH_INDEX_LIMIT
            and b"\0" not in data and not data.startswith(b"version https://git-lfs.github.com/spec/v1"),
            "Expected bounded ordinary index bytes")
    data.decode("utf-8")
    require(isinstance(edits, list) and 1 <= len(edits) <= PATCH_EDIT_LIMIT,
            "Expected 1-64 literal index edits")
    spans = []
    for edit in edits:
        require(isinstance(edit, dict) and set(edit) == {"old", "new"}
                and all(isinstance(edit[k], str) for k in ("old", "new")),
                "Each literal edit needs exact old/new strings")
        old, new = (edit[k].encode("utf-8") for k in ("old", "new"))
        require(old and old != new and b"\0" not in old and b"\0" not in new,
                "Empty old span, no-op or NUL in literal edit")
        # A match must begin at BOF or after LF, and end at EOF or after LF.
        # Count only full-line matches, not occurrences inside a longer line.
        found = None
        pos = data.find(old)
        while pos >= 0:
            end = pos + len(old)
            if (pos == 0 or data[pos-1:pos] == b"\n") and (end == len(data) or old.endswith(b"\n")):
                require(found is None, "Ambiguous literal old span")
                found = (pos, end)
            pos = data.find(old, pos + 1)
        require(found is not None, "Literal old span absent or not at full-line boundaries")
        start, end = found
        require(not new or end == len(data) or new.endswith(b"\n"),
                "Literal replacement would join an unchanged following line")
        spans.append((start, end, new))
    parts, cursor = [], 0
    for start, end, new in sorted(spans, key=lambda span: span[0]):
        require(start >= cursor, "Overlapping literal index edits")
        parts.extend((data[cursor:start], new))
        cursor = end
    parts.append(data[cursor:])
    revised = b"".join(parts)
    require(0 < len(revised) <= PATCH_INDEX_LIMIT and revised != data,
            "Empty, oversized or unchanged reconstructed index")
    return revised


def parse_index_patch_manifest(raw):
    """Strict bounded JSON transport schema; every target is an existing canonical index."""
    require(isinstance(raw, bytes) and 0 < len(raw) <= PATCH_MANIFEST_LIMIT,
            "Patch manifest must be at most 1 MiB")
    def unique_object(pairs):
        result = {}
        for key, value in pairs:
            require(key not in result, "Duplicate patch manifest JSON key")
            result[key] = value
        return result
    doc = json.loads(raw.decode("utf-8"), object_pairs_hook=unique_object)
    require(isinstance(doc, dict) and set(doc) == {"version", "indexes"}
            and type(doc["version"]) is int and doc["version"] == 1
            and isinstance(doc["indexes"], list) and 1 <= len(doc["indexes"]) <= len(INDEXES),
            "Expected version-1 canonical index patch manifest")
    paths, count = set(), 0
    for item in doc["indexes"]:
        require(isinstance(item, dict) and {"path", "base_blob", "edits"} <= set(item)
                and set(item) <= {"path", "base_blob", "edits", "expected_blob"},
                "Invalid index patch record fields")
        path = item["path"]
        require(isinstance(path, str) and path in INDEXES and path not in paths,
                "Duplicate or noncanonical patch target")
        paths.add(path)
        for key in ("base_blob", "expected_blob"):
            if key in item:
                require(isinstance(item[key], str) and SHA.fullmatch(item[key]),
                        "Expected exact patch blob SHA: " + key)
        edits = item["edits"]
        require(isinstance(edits, list) and bool(edits), "Empty or invalid literal edit list")
        count += len(edits)
        require(count <= PATCH_EDIT_LIMIT, "Too many literal edits in patch manifest")
    return doc["indexes"]


def expand_index_patch_commit(parent, transport, agent, message):
    """Reconstruct a local prepared commit; never check out, execute or publish transport data."""
    manifest = f"agents/{agent}/{PATCH_MANIFEST}"
    require(re.fullmatch(r"agent[1-9][0-9]*", agent)
            and mode(parent, manifest) is None and mode(transport, manifest) == "100644",
            "Expected a new ordinary identity-local patch manifest")
    raw_changes = diff_paths(parent, transport)
    require(("A", manifest) in raw_changes and 1 <= len(raw_changes) <= 101,
            "Missing newly added patch manifest or oversized transport diff")
    manifest_sha = obj(transport, manifest)
    require(int(out("cat-file", "-s", manifest_sha)) <= PATCH_MANIFEST_LIMIT,
            "Patch manifest must be at most 1 MiB")
    items = parse_index_patch_manifest(read(transport, manifest))
    planned = {}
    changed_paths = {path for _, path in raw_changes}
    for item in items:
        path, base = item["path"], item["base_blob"]
        require(path not in changed_paths and mode(parent, path) == mode(transport, path) == "100644"
                and obj(parent, path) == obj(transport, path) == base,
                "Patch base blob/mode mismatch or direct edit also present: " + path)
        require(int(out("cat-file", "-s", base)) <= PATCH_INDEX_LIMIT,
                "Index exceeds 64 MiB patch reconstruction limit: " + path)
        revised = apply_literal_index_patches(read(parent, path), item["edits"])
        blob = git("hash-object", "-w", "--stdin", data=revised).stdout.decode().strip()
        require(blob != base and (item.get("expected_blob", blob) == blob),
                "Reconstructed index blob mismatch: " + path)
        planned[path] = blob
        print("PATCH_INDEX", path, base, blob, len(revised), flush=True)
    # Start with the exact transport tree, remove only its inert manifest and
    # replace only the requested canonical blobs. Ordinary proof bytes remain
    # untouched. The normal prepare()/build_tree() still check the final diff.
    git("read-tree", transport)
    git("update-index", "--force-remove", "--", manifest)
    for path, blob in planned.items():
        git("update-index", "--add", "--cacheinfo", f"100644,{blob},{path}")
    # All other entries are inherited from the immutable transport tree;
    # build_tree will validate each actual replacement before publication.
    tree = write_checked_tree(planned.values())
    expanded = out("commit-tree", tree, "-p", parent, "-m", message)
    expected = (set(raw_changes) - {("A", manifest)}) | {("M", path) for path in planned}
    require(set(diff_paths(parent, expanded)) == expected and obj(expanded, manifest) is None
            and all(obj(expanded, path) == blob for path, blob in planned.items())
            and all(obj(expanded, path) == obj(transport, path)
                    and mode(expanded, path) == mode(transport, path)
                    for _, path in raw_changes if path != manifest),
            "Unexpected expanded prepared change set")
    print("PATCH_TRANSPORT", transport, "EXPANDED", expanded, flush=True)
    return expanded


@dataclass(frozen=True)
class ResultsCountUpdate:
    verified: int
    candidate: int


def prepare_record_layout(parent, prepared, changes, replay, record_replay, promotion):
    """On the new layout, accept only exact record files and derived counters."""
    require(promotion is None, "Legacy promotion_replay is retired; prepare one result record and its count change")
    require((set(replay) | set(record_replay)) <= {"problems/README.md"},
            "Only the problem portfolio supports context replay; result records use exact blobs")
    verified = candidate = 0
    paths = {path for _, path in changes}
    for _, path in changes:
        if not path.startswith("results/") or path == ROOT:
            continue
        require(result_records.RECORD_PATH.fullmatch(path), "Retired or unsupported results path: " + path)
        require(all(mode(rev, path) in (None, "100644") for rev in (parent, prepared)),
                "Result records must be ordinary nonexecutable Markdown files: " + path)
        before, after = [read(rev, path) if obj(rev, path) else None for rev in (parent, prepared)]
        dossier, dv, dc = result_records.transition(before, after, path)
        require(bool(dossier) and obj(prepared, dossier + "/README.md") is not None,
                "Record must point to an existing problem dossier: " + path)
        if dv or dc:
            require(any(touched.startswith(dossier + "/") for touched in paths),
                    "Change the dossier and record status in the same commit: " + path)
        verified += dv
        candidate += dc
    require((ROOT in paths) == bool(verified or candidate),
            "Change the scoreboard exactly when the prepared record totals change")
    if ROOT not in paths:
        return None
    original = read(parent, ROOT)
    require(read(prepared, ROOT) == result_records.adjust_counts(original, verified, candidate),
            "Results README must change only the counters, matching the record status changes")
    return ResultsCountUpdate(verified, candidate)


def prepare(parent, prepared, agent, replay, guards, record_replay=(), promotion=None, *, records_layout=None):
    require(set(record_replay) <= (set(replay) & RECORD_INDEXES),
            "Record replay must be a supported subset of replay indexes")
    changes = diff_paths(parent, prepared)
    require(1 <= len(changes) <= 100, "Expected 1-100 prepared file changes")
    if records_layout is None:
        records_layout = obj(parent, "results/records") is not None
    scoreboard = (prepare_record_layout(parent, prepared, changes, replay, record_replay, promotion)
                  if records_layout else None)
    promotion_spec = promotion_options(promotion, replay) if promotion is not None else None
    require(len({p for _, p in changes}) == len(changes), "Duplicate prepared paths")
    require(set(replay) <= {p for _, p in changes}, "Replay index not in prepared diff")
    specs = {}
    guards = dict(guards)
    for status, path in changes:
        require(status in {"A", "M", "D"} and allowed(path, agent, status),
                "Unsupported prepared change: " + status + " " + path)
        old, new = obj(parent, path), obj(prepared, path)
        m0, m1 = mode(parent, path), mode(prepared, path)
        require((m0 is None or m0 in MODES) and (m1 is None or m1 in MODES),
                "Only ordinary files may be replayed: " + path)
        require((old is None) == (status == "A") and (new is None) == (status == "D"),
                "Prepared diff/object mismatch: " + path)
        hunks = scoreboard if path == ROOT else None
        if path in replay:
            require(m0 == m1 == "100644", "Canonical replay requires ordinary text index")
            original, revised = read(parent, path), read(prepared, path)
            if promotion_spec and path == ROOT:
                hunks = make_promotion_root(original, revised, promotion_spec[0], path in record_replay)
            elif promotion_spec and path == LEDGER:
                hunks = make_ledger_prepend(original, revised, promotion_spec[1])
            elif path in record_replay:
                if records_layout and path == "problems/README.md":
                    touched = {p.split("/")[1].encode() for _, p in changes
                               if p.startswith("problems/") and p != path}
                    try:
                        _, pending, _ = result_records.counter_matches(read(prepared, ROOT))
                        hunks = make_compact_portfolio_replay(
                            original, revised, touched, scoreboard.candidate if scoreboard else 0,
                            int(pending.group(2)))
                    except (ValueError, UnicodeError):
                        hunks = None
                if hunks is None:
                    hunks = (make_catalog_replay(original, revised, path) if path in CATALOG_RECORD_INDEXES
                             else make_record_replay(original, revised, path))
                if hunks is None and path == ROOT:
                    hunks = make_root_heading_replay(original, revised)
                if hunks is None and path == "problems/README.md":
                    append = make_portfolio_append(original, revised)
                    if append is not None and all(
                            obj(parent, "problems/" + slug.decode()) is None
                            and mode(prepared, "problems/" + slug.decode()) == "040000"
                            for slug in append.slugs):
                        # Each directory is created by this exact prepared diff,
                        # so the existing touched-tree guards also protect its
                        # absence on fresh main. No inferred problem identity.
                        hunks = append
                if hunks is None and path in CATALOG_RECORD_INDEXES:
                    prepend = make_catalog_prepend(original, revised, path)
                    if prepend is not None and all(any(
                            status in {"A", "M"} and changed.startswith("problems/" + slug.decode() + "/")
                            for status, changed in changes) for slug in prepend.slugs):
                        # Every inserted record's own dossier participates in the
                        # normal touched-problem tree guard below. No new lock.
                        hunks = prepend
                replay_mode = ("compact portfolio rows and derived counts" if isinstance(hunks, CompactPortfolioReplay)
                               else "distinct-slug append" if isinstance(hunks, PortfolioAppendReplay)
                               else "distinct-dossier catalog prepend" if isinstance(hunks, CatalogPrependReplay)
                               else "whole-heading account" if isinstance(hunks, RootHeadingReplay)
                               else "complete-record" if hunks else "strict-context fallback")
                print("Index replay mode:", path, replay_mode, flush=True)
            if hunks is None:
                hunks = make_hunks(original, revised, path)
        specs[path] = (old, new, m0, m1, hunks)
        if path.startswith("problems/") and path != "problems/README.md":
            root = "/".join(path.split("/")[:2])
            expected = obj(parent, root)
            require(root not in guards or guards[root] == expected, "Problem tree guard mismatch: " + root)
            guards[root] = expected
        if records_layout and result_records.RECORD_PATH.fullmatch(path):
            blob = git("cat-file", "blob", new or old).stdout
            dossier, _ = result_records.record(blob, path)
            expected = obj(parent, dossier)
            require(dossier not in guards or guards[dossier] == expected,
                    "Problem tree guard mismatch: " + dossier)
            guards[dossier] = expected
    # A caller may explicitly pin the old object it is replacing (or
    # absence when adding). Do not discard that pin: validate it on both
    # parent and live main, even for an opt-in replay index. This is at
    # least as strict as the ordinary exact write precondition.
    # In particular, a full-file read pin on a replay index intentionally
    # forbids replay over ANY concurrent modification of that index.
    for path, sha in guards.items():
        safe_path(path)
        require(sha is None or isinstance(sha, str) and SHA.fullmatch(sha), "Invalid guard SHA: " + path)
        require(obj(parent, path) == sha, "Prepared parent dependency mismatch: " + path)
    return specs, guards


def report_dependency_conflict(parent, prepared, head, path):
    """Print at most 12 literal leaf changes; never authorize guard replay."""
    parts = git("--literal-pathspecs", "diff-tree", "--no-commit-id", "-r", "--raw",
                "--no-abbrev", "--no-renames", "-z", parent, head, "--", path).stdout.split(b"\0")
    if parts.pop() != b"" or len(parts) % 2:
        raise ValueError("Malformed conflict delta")
    count = len(parts) // 2
    limit = 12
    print("CHECKPOINT_CONFLICT " + json.dumps({"path": path, "parent": parent,
          "prepared": prepared, "live": head, "leaf_changes": count,
          "shown": min(count, limit), "guard_still_fails": True}), flush=True)
    def entry(mode, sha):
        return None if mode == "000000" else {"mode": mode, "sha": sha}
    for i in range(0, min(len(parts), 2 * limit), 2):
        oldmode, newmode, oldsha, newsha, status = parts[i].decode("ascii").removeprefix(":").split()
        name = parts[i+1].decode("utf-8", errors="surrogateescape")
        old, live = entry(oldmode, oldsha), entry(newmode, newsha)
        raw = git("--literal-pathspecs", "ls-tree", "-z", "--full-tree", prepared, "--", name).stdout
        intended = None
        if raw:
            header, sep, matched = raw[:-1].partition(b"\t")
            if not sep or matched != parts[i+1] or not raw.endswith(b"\0") or raw.count(b"\0") != 1:
                raise ValueError("Ambiguous prepared conflict entry")
            pmode, _, psha = header.decode("ascii").split()
            intended = entry(pmode, psha)
        relation = ("unchanged-at-path" if old == intended else
                    "same-as-prepared-at-path" if live == intended else "different-at-path")
        print("CHECKPOINT_CONFLICT_ENTRY " + json.dumps({"path": name, "status": status,
              "parent": old, "live": live, "prepared": intended, "relation": relation}), flush=True)


def checked_conflict(ok, message, path, head, diagnostic_revisions):
    if not ok and diagnostic_revisions is not None:
        try:
            report_dependency_conflict(*diagnostic_revisions, head, path)
        except Exception as exc:
            # Diagnostic failure must not mask or weaken the original guard.
            print("CHECKPOINT_CONFLICT_UNAVAILABLE " + type(exc).__name__, flush=True)
    require(ok, message)


def build_tree(head, specs, guards, *, diagnostic_revisions=None):
    for path, expected in guards.items():
        current = obj(head, path)
        checked_conflict(current == expected,
                         f"Read dependency changed: {path} (expected {expected}, live {current}, at {head})",
                         path, head, diagnostic_revisions)
    staged = {}
    git("read-tree", head)
    for path, (old, new, m0, m1, hunks) in specs.items():
        checked_conflict(mode(head, path) == m0, "File mode or presence changed: " + path,
                         path, head, diagnostic_revisions)
        if hunks is None:
            checked_conflict(obj(head, path) == old, "Related file changed: " + path,
                             path, head, diagnostic_revisions)
            if path == "problems/README.md":
                validate_portfolio_output(read(head, path), git("cat-file", "blob", new).stdout)
        else:
            current = read(head, path)
            if isinstance(hunks, ResultsCountUpdate):
                revised = result_records.adjust_counts(current, hunks.verified, hunks.candidate)
            elif isinstance(hunks, PromotionRootReplay):
                revised = replay_promotion_root(current, hunks)
            elif isinstance(hunks, LedgerPrependReplay):
                revised = replay_ledger_prepend(current, hunks)
            elif isinstance(hunks, RootHeadingReplay):
                revised = replay_root_heading_sections(current, hunks)
            elif isinstance(hunks, CatalogRecordReplay):
                revised = replay_catalog_records(current, hunks, path)
            elif isinstance(hunks, CatalogPrependReplay):
                revised = replay_catalog_prepend(current, hunks, path)
            elif isinstance(hunks, CompactPortfolioReplay):
                revised = replay_compact_portfolio(current, hunks, read(head, ROOT))
            elif isinstance(hunks, PortfolioAppendReplay):
                revised = replay_portfolio_append(current, hunks)
            else:
                revised = replay_records(current, hunks, path) if isinstance(hunks, RecordReplay) else replay_hunks(current, hunks, path)
            # Every replay route must preserve the compact destination grammar.
            # A context fallback must not bypass unique dossier identity.
            if path == "problems/README.md":
                validate_portfolio_output(current, revised)
            new = git("hash-object", "-w", "--stdin", data=revised).stdout.decode().strip()
        if new is None:
            git("update-index", "--force-remove", "--", path)
        else:
            git("update-index", "--add", "--cacheinfo", f"{m1},{new},{path}")
        staged[path] = new
    tree = write_checked_tree(staged.values())
    actual = set(git("diff-tree", "--no-commit-id", "--name-only", "--no-renames", "-r", "-z", head, tree).stdout.decode().rstrip("\0").split("\0"))
    require(actual == set(staged), "Unexpected or empty staged change set")
    require(all(obj(tree, p) == s for p, s in staged.items()), "Staged object mismatch")
    return tree



def retryable_push_rejection(push, commit, head, observed):
    """Classify a single, explicit porcelain rejection of our main update.

    GitHub can reject at ref-lock time after advertising the old head. Only
    accept the exact stale-expected-head diagnostic, not arbitrary remote
    rejections or transport failures. Reachability must be checked first.
    """
    if push.returncode == 0 or observed == head:
        return False
    rows = [line.split("\t") for line in push.stdout.decode(errors="replace").splitlines()
            if line.startswith("!\t")]
    if len(rows) != 1 or len(rows[0]) != 3 or rows[0][1] != commit + ":refs/heads/main":
        return False
    reason = rows[0][2]
    if reason in {"[rejected] (fetch first)", "[rejected] (non-fast-forward)"}:
        return True
    race = re.fullmatch(
        r"\[remote rejected\] \(cannot lock ref 'refs/heads/main': is at "
        r"([0-9a-f]{40}) but expected ([0-9a-f]{40})\)", reason)
    return bool(race and race.group(2) == head and race.group(1) != head)

def main():
    prepared, agent = os.environ["PREPARED"], os.environ["AGENT"]
    require(SHA.fullmatch(prepared) and re.fullmatch(r"agent[1-9][0-9]*", agent), "Invalid prepared SHA or agent")
    lease = {"run_id": os.environ["RUN_ID"], "claimed_at": os.environ["CLAIMED_AT"]}
    require(bool(lease["run_id"]), "Empty run ID")
    replay = json.loads(os.environ["REPLAY_INDEXES"])
    record_replay = json.loads(os.environ.get("RECORD_REPLAY_INDEXES", "[]"))
    guards = json.loads(os.environ["READ_DEPENDENCIES"])
    promotion = json.loads(os.environ.get("PROMOTION_REPLAY", "null"))
    require(isinstance(replay, list) and all(isinstance(p, str) and p in INDEXES for p in replay)
            and len(set(replay)) == len(replay) and isinstance(guards, dict) and len(guards) <= 100,
            "Invalid replay indexes or read dependencies")
    require(isinstance(record_replay, list) and all(isinstance(p, str) and p in RECORD_INDEXES for p in record_replay)
            and len(set(record_replay)) == len(record_replay) and set(record_replay) <= set(replay),
            "Invalid record replay indexes")
    trusted = out("rev-parse", "HEAD")
    trusted_paths = (*SELF, "scripts/result_records.py") if obj(trusted, "results/records") is not None else SELF
    trusted_blobs = {p: obj(trusted, p) for p in trusted_paths}
    require(all(trusted_blobs.values()), "Missing trusted publication infrastructure")
    git("fetch", "--depth=2", "origin", prepared)
    require(out("rev-parse", "FETCH_HEAD") == prepared, "Prepared fetch mismatch")
    parents = out("show", "-s", "--format=%P", prepared).split()
    require(len(parents) == 1, "Prepared commit must have one parent")
    parent = parents[0]
    check_lease(parent, agent, lease)
    message = out("show", "-s", "--format=%s", prepared)
    require(message.startswith(f"Agent {agent[5:]}: "), "Prepared title must use claimed agent prefix")
    git("config", "user.name", "github-actions[bot]")
    git("config", "user.email", "41898282+github-actions[bot]@users.noreply.github.com")
    expand_patches = os.environ.get("EXPAND_INDEX_PATCHES", "false").lower()
    require(expand_patches in {"true", "false"}, "Invalid expand_index_patches input")
    if expand_patches == "true":
        prepared = expand_index_patch_commit(parent, prepared, agent, message)
        # A transport file must never be tracked on the live publication branch.
        manifest = f"agents/{agent}/{PATCH_MANIFEST}"
        require(guards.get(manifest) is None, "Patch transport manifest must be absent from main")
        guards[manifest] = None
    records_layout = (obj(trusted, "results/records") is not None
                      or obj(parent, "results/records") is not None)
    if records_layout:
        require(obj(parent, "results/records") is not None,
                "Rebuild this pre-migration checkpoint against the result-record layout")
    specs, guards = prepare(parent, prepared, agent, replay, guards, record_replay=record_replay,
                            promotion=promotion, records_layout=records_layout)
    for attempt in range(1, 21):
        git("fetch", "--depth=32", "origin", "main")
        head = out("rev-parse", "FETCH_HEAD")
        print("CHECKING_MAIN", head, "PREPARED_PARENT", parent, flush=True)
        check_lease(head, agent, lease)
        require(all(obj(head, p) == s for p, s in trusted_blobs.items()), "Publication infrastructure changed")
        tree = build_tree(head, specs, guards, diagnostic_revisions=(parent, prepared))
        commit = out("commit-tree", tree, "-p", head, "-m", message)
        print("PREPARED", commit, "against", head, flush=True)
        push = git("push", "--porcelain", "origin", commit + ":refs/heads/main", check=False)
        report = (push.stdout + push.stderr).decode(errors="replace")
        print(report, flush=True)
        git("fetch", "--depth=32", "origin", "main")
        observed = out("rev-parse", "FETCH_HEAD")
        if git("merge-base", "--is-ancestor", commit, observed, check=False).returncode == 0:
            print("PUBLISHED", commit, "observed", observed, flush=True)
            return
        # Explicit non-fast-forward or stale ref-lock rejection only, after
        # fetching main and checking reachability. All guards are re-run above.
        require(retryable_push_rejection(push, commit, head, observed),
                "Publication not confirmed; inspect attempted commit before retrying: " + commit)
        time.sleep(min(2, attempt / 4))
    raise RuntimeError("Non-force push contention exhausted; prepared commit remains intact")


if __name__ == "__main__":
    main()
