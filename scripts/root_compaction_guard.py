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


def root_record_heading(before, index, *, heading_owned=False):
    """Return the exact visible owning legacy or isolated heading-owned record."""
    if heading_owned:
        return heading_owned_record_heading(before, index)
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
    if heading_owned_owner(old, new) is not None:
        return validate_heading_owned_root_record(before, index, old, new, detail_section,
                                                  detail_anchor, expected_heading)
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

# First-time heading-owned records use a fresh explicit owner, never a guessed
# Markdown heading fragment. This is intentionally narrower than general Markdown.
NEW_OWNER = re.compile(r'^(?:- )?<a name="(entry-root-owner-[A-Za-z0-9_-]+)"></a> ')
ANCHOR_MARKUP = re.compile(r'<a(?:\s+[\w:.-]+)*(?:\s+[\w:.-]+\s*=|\s*/?>)', re.I)
EXACT_HEADING = re.compile(r'#{2,6} ([^*#\[\]<>\x60\r\n]+)')
SIMPLE_LINK = re.compile(r'\[[^\]\r\n]+\]\(([^()\s]+)\)')
EXACT_PIN = re.compile(r'[0-9a-f]{40}', re.I)


def heading_owned_owner(old, new):
    """Return an introduced reserved owner; existing leading anchors stay legacy."""
    m = NEW_OWNER.match(new)
    return m[1] if m and not ANCHOR_MARKUP.search(old) else None


def simple_sibling(line):
    if not line or line.strip() != line:
        return False
    body = re.sub(r'^- ', '', line)
    body = re.sub(r'^<a (?:name|id)="entry-[A-Za-z0-9._-]+"></a> ', '', body)
    return bool(body) and not re.match(
        r'^(?:#|>|[|<]|[-*+](?: |$)|\d+[.)](?: |$)|\[[^\]]+\]:|\$\$|\\\[|(?:=+|-+)$|(?:[*_-] *){3,}$)', body)


def heading_owned_record_heading(before, index):
    require(0 <= index < len(before), 'Root record index out of range')
    shown = visible_lines(before)
    lines = [line.rstrip('\r\n') for line in before]
    require(shown[index] and simple_sibling(lines[index]), 'Expected visible isolated root paragraph or dash bullet')
    require(index > 0 and lines[index - 1] == '' and
            (index + 1 == len(lines) or lines[index + 1] == ''), 'Root record is not blank-separated')
    owner = next((i for i in range(index - 1, -1, -1) if shown[i] and HEADING.match(lines[i])), None)
    require(owner is not None, 'Missing owning root heading')
    heading = lines[owner]
    hm = EXACT_HEADING.fullmatch(heading)
    require(hm and hm[1].strip() == hm[1], 'Unsupported exact root heading')
    require(sum(v and l == heading for v, l in zip(shown, lines)) == 1, 'Root owning heading is ambiguous')
    for i in range(owner + 1, index):
        require(shown[i] and (lines[i] == '' or
                (lines[i - 1] == '' and simple_sibling(lines[i]))),
                'Root record crosses a hidden, multiline or nonordinary block')
    return heading


def heading_evidence_tokens(line, links, pins):
    """Reproduce the planner's evidence inventory, including adjacent qualifiers."""
    gap = re.compile(r'^[ \t]*(?:[,;:][ \t]*)?(?:\([ \t]*)?(?:(?:exact|pinned|reviewed|author|proof|at|blob|commit)[ \t]+)*\x60?$', re.I)
    tokens, attached = [], set()
    tick = chr(96)
    for link in links:
        end = link.end()
        p = next((p for p in pins if p.start() >= end and gap.fullmatch(line[end:p.start()])), None)
        stop = end
        if p:
            stop = p.end()
            if line[stop:stop + 1] == tick:
                stop += 1
            if line[stop:stop + 1] == ')' and '(' in line[end:p.start()]:
                stop += 1
            attached.add(p.start())
        tokens.append((link.start(), line[link.start():stop]))
    for p in pins:
        if p.start() not in attached and not any(l.start() <= p.start() < l.end() for l in links):
            tokens.append((p.start(), 'Other original hash: ' + tick + p[0] + tick))
    return '; '.join(t for _, t in sorted(tokens))


def validate_heading_owned_root_record(before, index, old, new, detail_section, detail_anchor, expected_heading=None):
    """Guard exactly the first-time heading-owned planner's isolated record shape."""
    require(0 <= index < len(before) and before[index] == old, 'Root record/index mismatch')
    owner = heading_owned_owner(old, new)
    require(owner is not None and not any(owner in line for line in before), 'Root owner already exists or old record anchored')
    require(re.fullmatch(r'entry-root-(?!owner-)[A-Za-z0-9_-]+', detail_anchor), 'Expected unique root detail anchor')
    require(not any(detail_anchor in line for line in before), 'Root detail anchor already referenced')
    heading = heading_owned_record_heading(before, index)
    require(expected_heading is None or heading == expected_heading, 'Root record moved to another heading')
    old_line, new_line = old.rstrip('\r\n'), new.rstrip('\r\n')
    require(old[len(old_line):] == new[len(new_line):], 'Root record line endings changed')
    require(not re.search(r'catalog-details-|current-findings-detail\.md#|<!--|-->', old_line), 'Already-sharded or hidden old record')
    require(old_line.startswith('- ') == new_line.startswith('- '), 'Root paragraph/bullet marker changed')
    rest = new_line[NEW_OWNER.match(new_line).end():]
    require(not ANCHOR_MARKUP.search(rest) and not re.search(r'<!--|-->', rest), 'Unexpected new anchor or comment')
    title = re.match(r'^\*\*[^*\r\n]+\*\*(?:[.:])?', old_line.removeprefix('- '))
    expected_title = title[0] if title else '**' + EXACT_HEADING.fullmatch(heading)[1] + ':**'
    require(rest.startswith(expected_title + ' '), 'Root record title changed')
    require(len(new.encode('utf-8')) < len(old.encode('utf-8')), 'Expected shorter root record')
    old_links, new_links = list(SIMPLE_LINK.finditer(old_line)), list(SIMPLE_LINK.finditer(new_line))
    require(len(old_links) == old_line.count('](') and len(new_links) == new_line.count(']('), 'Complex root link')
    require(old_links and all(not m[1].startswith('#') for m in old_links) and
            any(m[1].startswith('../problems/') and re.search(r'/(?:im-results|results)/', m[1]) for m in old_links),
            'Expected direct result link, no context-sensitive fragment')
    require(len(new_links) == len(old_links) + 1 and
            [m[0] for m in new_links[:-1]] == [m[0] for m in old_links], 'Exact link occurrence or order changed')
    target = r'catalog-details-[0-9]{8}-[a-z0-9-]+\.md#' + re.escape(detail_anchor)
    require(re.fullmatch(target, new_links[-1][1]) and new_line.endswith(new_links[-1][0] + '.'),
            'Expected one terminal exact root detail link')
    require(EXACT_PIN.findall(old_line) == EXACT_PIN.findall(new_line), 'Exact pin occurrence or order changed')
    inventory = ' Direct evidence and exact pins (full original associations in linked account): '
    expected_tail = inventory + heading_evidence_tokens(old_line, old_links, list(EXACT_PIN.finditer(old_line))) + '. ' + new_links[-1][0] + '.'
    require(new_line.endswith(expected_tail), 'Exact evidence inventory or adjacent pin association changed')
    detail = detail_section.splitlines()
    require(detail and detail[0] == f'<a name="{detail_anchor}"></a>' and
            ANCHOR.findall(detail_section) == [detail_anchor], 'Expected one standalone detail anchor')
    # The first nonblank line after any heading must be the reciprocal link;
    # the entire remaining substantive body must be the exact original record.
    back = next((i for i in range(1, len(detail)) if detail[i].strip() and not HEADING.match(detail[i])), None)
    require(back is not None and re.fullmatch(r'\[[^\]\n]+\]\(README\.md#' + re.escape(owner) + r'\)\.?', detail[back]),
            'Missing exact leading root owner backlink')
    require([l for l in detail[back + 1:] if l.strip()] == [old_line], 'Original isolated record not preserved exactly')
    return owner


def validate_root_anchor_transition(old, new, pairs):
    """Existing anchors are unchanged; only validated fresh owners may be added."""
    added = [o for a, b in pairs if (o := heading_owned_owner(a, b)) is not None]
    exact = re.compile(r'<a (?:name|id)="entry-[^"\r\n]+"></a>')
    old_anchors, new_anchors = exact.findall(old), exact.findall(new)
    markers = [f'<a name="{owner}"></a>' for owner in added]
    require(len(added) == len(set(added)) and all(o not in old for o in added) and
            all(new_anchors.count(m) == 1 for m in markers), 'Duplicate or pre-existing introduced root owner')
    require([a for a in new_anchors if a not in markers] == old_anchors, 'Original canonical anchors changed')
