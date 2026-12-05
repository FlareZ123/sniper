"""Select unchanged independent presentation-only compaction records.

The caller must validate the entire prepared commit and its literal evidence
before selection. No writes, mathematical judgments, or research locks.
"""
import re
from pathlib import PurePosixPath

from .root_compaction_guard import validate_root_record

ANCHOR = re.compile(r'<a (?:name|id)="(entry-[A-Za-z0-9_-]+)"></a>')
STANDALONE = re.compile(r'^<a name="(entry-[A-Za-z0-9_-]+)"></a>\r?$', re.M)
HEADING = re.compile(r'^ {0,3}#{1,6} ')
FENCE = re.compile(r'^ {0,3}(`{3,}|~{3,})')
CATALOGS = {'results/candidate-solutions.md', 'results/partial-results.md'}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def visible_lines(lines):
    """Exclude fenced examples; preserve indices and literal line endings."""
    fence = None
    flags = []
    for line in lines:
        m = FENCE.match(line)
        if fence:
            flags.append(False)
            if m and m[1][0] == fence[0] and len(m[1]) >= len(fence) and not line[m.end():].strip():
                fence = None
        elif m:
            fence = m[1]
            flags.append(False)
        else:
            flags.append(True)
    return flags


def catalog_owner(lines, visible, index, owner):
    marker = f'<a name="{owner}"></a>'
    hits = [i for i, line in enumerate(lines) if owner in ANCHOR.findall(line)]
    if len(hits) != 1 or ANCHOR.findall(lines[hits[0]]).count(owner) != 1 or not visible[hits[0]]:
        return False
    i = hits[0]
    if i == index:
        return lines[i].startswith('- ' + marker + ' ')
    if lines[i].strip() != marker or i >= index:
        return False
    i += 1
    while i < len(lines) and not lines[i].strip():
        i += 1
    if i >= len(lines) or not visible[i] or not HEADING.match(lines[i]):
        return False
    i += 1
    while i < len(lines) and not lines[i].strip():
        i += 1
    return i == index and visible[index]


def select_unchanged_compaction(edits, detail, shard, fresh, *, root_synthesis=False):
    """Return (literal edits, pruned shard, skipped records), or fail closed.

    This is an opt-in replay for independently anchored records only. A stale,
    duplicate, moved, or fenced canonical line is never replaced. Each retained
    detail section is copied verbatim, not regenerated from a new summary.
    """
    shard_name = PurePosixPath(shard).name
    require(re.fullmatch(r'catalog-details-[0-9]{8}-[a-z0-9-]+\.md', shard_name),
            'Expected a bounded detail shard name')
    require(len(detail.encode('utf-8')) <= 131072, 'Detail shard too large')
    require(not re.search(r'\]\(\s*<?(?:#|(?:\./)?' + re.escape(shard_name) + r'#)', detail),
            'Inter-section shard links require all-or-nothing publication')
    markers = list(STANDALONE.finditer(detail))
    names = [m[1] for m in markers]
    require(names and names == ANCHOR.findall(detail) and len(names) == len(set(names)),
            'Expected unique standalone detail anchors')
    require(not any('#' + name in detail for name in names),
            'Detail-to-detail anchor references require all-or-nothing publication')
    header = detail[:markers[0].start()]
    sections = {m[1]: detail[m.start():markers[i + 1].start() if i + 1 < len(markers) else len(detail)]
                for i, m in enumerate(markers)}
    require(set(edits) == set(fresh) and bool(edits), 'Missing exact fresh canonical inputs')
    require(set(edits) == {'results/README.md'} if root_synthesis else set(edits) <= CATALOGS,
            'Unsupported replay scope')
    ref_re = re.compile(re.escape(shard_name) + r'#(entry-[A-Za-z0-9_-]+)\)')
    selected, skipped, used, retained = {}, [], set(), set()
    for path, pairs in edits.items():
        basename = PurePosixPath(path).name
        lines = fresh[path].splitlines(keepends=True)
        visible = visible_lines(lines)
        require(bool(pairs), 'Empty prepared edit list')
        for old, new in pairs:
            refs = ref_re.findall(new)
            require(len(refs) == 1 and refs[0] in sections and refs[0] not in used,
                    'Expected one distinct detail section per prepared record')
            anchor = refs[0]
            used.add(anchor)
            section = sections[anchor]
            # The direct reciprocal backlink must be the first substantive
            # line after the section anchor and heading, not a quoted body link.
            body_lines = section.splitlines()[1:]
            back = next((line for line in body_lines if line.strip() and not HEADING.match(line)), '')
            owner_pattern = r'[A-Za-z0-9._-]+' if root_synthesis else r'[A-Za-z0-9_-]+'
            match = re.fullmatch(r'\[[^\]\n]+\]\(' + re.escape(basename) + r'#(' + owner_pattern + r')\)\.?', back)
            require(match is not None, 'Missing leading exact canonical backlink: ' + anchor)
            owner = match[1]
            require(root_synthesis or owner.startswith('entry-'), 'Expected catalog entry backlink')
            hits = [i for i, line in enumerate(lines) if line == old]
            if len(hits) != 1 or fresh[path].count(old) != 1 or not visible[hits[0]]:
                skipped.append((path, anchor, 'stale, ambiguous or fenced line'))
                continue
            ix = hits[0]
            if root_synthesis:
                try:
                    actual = validate_root_record(lines, ix, old, new, section, anchor)
                except ValueError:
                    skipped.append((path, anchor, 'root record no longer in its original section'))
                    continue
                if actual != owner:
                    skipped.append((path, anchor, 'root owner changed'))
                    continue
            elif not catalog_owner(lines, visible, ix, owner):
                skipped.append((path, anchor, 'catalog owner changed or ambiguous'))
                continue
            selected.setdefault(path, []).append((old, new))
            retained.add(anchor)
    require(used == set(sections), 'Prepared shard contains unowned detail sections')
    require(bool(retained), 'No unchanged independent compaction records remain')
    result = header + ''.join(sections[a] for a in names if a in retained)
    require(ANCHOR.findall(result) == [a for a in names if a in retained], 'Pruned anchor order changed')
    return selected, result, skipped


PORTFOLIO = "problems/README.md"
PORTFOLIO_HEADER = "| Problem | Status | Current result / next obligation |"
PORTFOLIO_DIVIDER = "|---|---|---|"


def portfolio_columns(row):
    """Split literal GFM cells: a pipe is escaped iff its backslash run is odd."""
    line = row.rstrip("\r\n")
    bars = [m.end() - 1 for m in re.finditer(r"(\\*)\|", line)
            if len(m.group(1)) % 2 == 0]
    require(len(bars) == 4 and bars[0] == 0 and not line[bars[-1] + 1:].strip(),
            "Expected three-column portfolio row")
    return [line[:bars[0]], *(line[a + 1:b] for a, b in zip(bars, bars[1:])),
            line[bars[-1] + 1:]]


def portfolio_table_rows(lines):
    """Return exact physical indices of the unique visible canonical table."""
    visible = visible_lines(lines)
    headers = [i for i, line in enumerate(lines)
               if visible[i] and line.rstrip("\r\n") == PORTFOLIO_HEADER]
    require(len(headers) == 1, "Expected unique visible portfolio header")
    start = headers[0]
    rows = [i for i, line in enumerate(lines) if visible[i] and line.startswith("|")]
    require(len(rows) >= 3 and rows == list(range(start, start + len(rows))),
            "Expected one contiguous visible portfolio table")
    require(lines[start + 1].rstrip("\r\n") == PORTFOLIO_DIVIDER,
            "Expected canonical portfolio divider")
    for i in rows:
        portfolio_columns(lines[i])
    return rows


def select_unchanged_portfolio(pairs, fresh, dossier_guards, fresh_dossiers,
                               missing_targets=None, *, require_all=False):
    """Select exact, independent rows in the canonical table at fresh HEAD.

    The caller has already checked the complete prepared diff and its
    evidence. Guard each row's own dossier and direct evidence targets.
    In strict mode reject the entire batch if any row cannot be replayed.
    """
    lines = fresh.splitlines(keepends=True)
    rows = portfolio_table_rows(lines)
    body = set(lines[i] for i in rows[2:])
    old_rows = [old for old, _ in pairs]
    new_rows = [new for _, new in pairs]
    require(len(set(old_rows)) == len(old_rows) and
            len(set(new_rows)) == len(new_rows) and
            not set(old_rows).intersection(new_rows),
            "Prepared portfolio rows overlap or are ambiguous")
    selected, skipped = [], []
    for old, new in pairs:
        ac, bc = portfolio_columns(old), portfolio_columns(new)
        require(ac[1:3] == bc[1:3], "Portfolio title or status changed")
        first = re.search(r"\[([^\]\n]+)\]\(([^()\n]+)\)", ac[1])
        slug = re.fullmatch(r"([a-z0-9][a-z0-9-]*)/README\.md", first.group(2)) if first else None
        require(slug is not None, "Expected exact problem README link")
        dossier = "problems/" + slug.group(1) + "/README.md"
        require(bool(dossier_guards.get(dossier)), "Missing prepared dossier guard: " + dossier)
        if fresh_dossiers.get(dossier) != dossier_guards[dossier]:
            reason = "dossier changed or missing"
        elif old not in body or fresh.count(old) != 1:
            reason = "stale, moved or ambiguous row"
        elif new in body or new in fresh:
            reason = "replacement already present"
        elif (missing_targets or {}).get(old):
            reason = "direct evidence path no longer tracked: " + ", ".join(missing_targets[old])
        else:
            selected.append((old, new))
            continue
        skipped.append((PORTFOLIO, ac[1].strip(), reason))
    require(not require_all or not skipped,
            "Strict portfolio replay rejected: " + "; ".join(
                f"{label}: {reason}" for _, label, reason in skipped))
    require(selected, "No independent unchanged portfolio rows remain")
    return selected, skipped
