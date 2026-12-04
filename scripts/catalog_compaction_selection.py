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
            match = re.fullmatch(r'\[[^\]\n]+\]\(' + re.escape(basename) + r'#([A-Za-z0-9_-]+)\)\.?', back)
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
