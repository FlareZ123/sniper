"""Conservative structural guard for optional root-owned detail compaction.

Mathematical summaries still require human review. This module never writes.
"""
import re

SECTIONS = {
    '## Current cross-problem findings': 'current-cross-problem-findings',
    '## What has been achieved': 'what-has-been-achieved',
    '## Important continuing research fronts': 'important-continuing-research-fronts',
}
LINK = re.compile(r'\[([^\]\n]+)\]\(([^()\n]+)\)')
PIN = re.compile(r'[0-9a-f]{40}')
TITLE = re.compile(r'^- \*\*[^*\r\n]+\*\*(?:[.:])?')
LEADING = re.compile(r'^- (<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"></a>) ')
ANCHOR = re.compile(r'<a (?:name|id)="(entry-[A-Za-z0-9._-]+)"></a>')

FENCE = re.compile(r'^ {0,3}(\x60{3,}|~{3,})')
HEADING = re.compile(r'^ {0,3}#{1,6} ')


def visible_lines(lines):
    """Conservative Markdown visibility: no fenced or HTML-comment records."""
    fence = None
    comment = False
    flags = []
    for line in lines:
        m = FENCE.match(line)
        if fence:
            flags.append(False)
            if m and m[1][0] == fence[0] and len(m[1]) >= len(fence) and not line[m.end():].strip():
                fence = None
            continue
        if not comment and m:
            fence = m[1]
            flags.append(False)
            continue
        tokens = list(re.finditer(r'<!--|-->', line))
        hidden = comment or bool(tokens)
        for token in tokens:
            comment = token.group() == '<!--'
        flags.append(not hidden)
    return flags


def root_record_heading(before, index):
    """Return the exact visible, unique owning legacy synthesis heading."""
    require(0 <= index < len(before), 'Root record index out of range')
    visible = visible_lines(before)
    require(visible[index], 'Root record is fenced or commented')
    owner = next((before[i].rstrip('\r\n') for i in range(index - 1, -1, -1)
                  if visible[i] and before[i].startswith('## ')), None)
    require(owner in SECTIONS, 'Root record outside supported synthesis sections')
    require(sum(v and line.rstrip('\r\n') == owner for v, line in zip(visible, before)) == 1,
            'Root owning heading is ambiguous')
    return owner


def root_record_body(line):
    """Remove only a canonical leading anchor, never move its definition."""
    leading = LEADING.match(line)
    return '- ' + line[leading.end():] if leading else line


def require(condition, message):
    if not condition:
        raise ValueError(message)


def protected_links(line):
    """Keep direct principal, external/cross-catalog, review and pin-adjacent links."""
    links = list(LINK.finditer(line))
    require(len(links) == line.count(']('), 'Complex root inline links require manual compaction')
    local = [m for m in links if m.group(2).startswith('../problems/')]
    proof = [m for m in local if '/im-results/' in m.group(2) or '/results/' in m.group(2)]
    require(local and proof, 'Root record needs a direct problem-local result link')
    keep = {m.group(0) for m in local[:2] + proof[:1]}
    slug = local[0].group(2).split('/')[2]
    for m in links:
        if (not m.group(2).startswith('../problems/' + slug + '/') or
                re.search(r'proof|review|priority|source|audit|certificate|\.lean(?:#|$)|dossier|original|ledger|independent|critic|accept|counterexample|manuscript|verified|verification|formal|/README\.md(?:#|$)|/resources/',
                          m.group(0), re.I)):
            keep.add(m.group(0))
    for p in PIN.finditer(line):
        previous = [m for m in links if m.start() <= p.start()]
        following = [m for m in links if m.start() > p.start()]
        for m in previous[-1:] + following[:1]:
            keep.add(m.group(0))
    return keep


def validate_root_record(before, index, old, new, detail_section, detail_anchor, expected_heading=None):
    """Validate scope, exact heading/backlink and direct evidence preservation."""
    require(0 <= index < len(before) and before[index] == old, 'Root record/index mismatch')
    require(old.startswith('- ') and new.startswith('- '), 'Only root bullet records may change')
    require('catalog-details-' not in old, 'Do not nest an existing root detail account')
    leading = LEADING.match(old)
    original_body = root_record_body(old)
    require(not re.search(r'<a\s+(?:name|id)=', original_body), 'Do not relocate an embedded root anchor')
    new_leading = LEADING.match(new)
    require((leading.group(0) if leading else None) == (new_leading.group(0) if new_leading else None),
            'Canonical leading anchor changed')
    require(not re.search(r'<a\s+(?:name|id)=', root_record_body(new)), 'Unexpected new embedded root anchor')
    if leading:
        require(sum(ANCHOR.findall(line).count(leading.group(2)) for line in before) == 1,
                'Canonical leading anchor is not unique')
        require(leading.group(2) not in ANCHOR.findall(detail_section), 'Canonical anchor copied into detail')
    owner = root_record_heading(before, index)
    require(expected_heading is None or owner == expected_heading, 'Root record moved to a different heading')
    require(re.fullmatch(r'entry-root-[A-Za-z0-9_-]+', detail_anchor), 'Expected root-owned detail anchor')
    target = leading.group(2) if leading else SECTIONS[owner]
    detail_lines = detail_section.splitlines()
    require(bool(detail_lines) and detail_lines[0] == f'<a name="{detail_anchor}"></a>',
            'Missing standalone root detail anchor')
    back = next((line for line in detail_lines[1:] if line.strip() and not HEADING.match(line)), '')
    require(re.fullmatch(r'\[[^\]\n]+\]\(README\.md#' + re.escape(target) + r'\)\.?', back) is not None,
            'Missing leading exact owning-section or record backlink')
    title = TITLE.match(original_body)
    require(title is None or root_record_body(new).startswith(title.group(0)), 'Root record title changed')
    new_links = list(LINK.finditer(new))
    require(len(new_links) == new.count(']('), 'Complex new root inline link')
    require(protected_links(old) <= {m.group(0) for m in new_links}, 'Protected root evidence link removed')
    require(PIN.findall(old) == PIN.findall(new), 'Root exact pin occurrence or order changed')
    return target
