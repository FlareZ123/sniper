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
    for m in links:
        if m not in local or re.search(r'review|priority|source|audit|certificate|\.lean(?:#|$)', m.group(0), re.I):
            keep.add(m.group(0))
    for p in PIN.finditer(line):
        previous = [m for m in links if m.start() <= p.start()]
        following = [m for m in links if m.start() > p.start()]
        for m in previous[-1:] + following[:1]:
            keep.add(m.group(0))
    return keep


def validate_root_record(before, index, old, new, detail_section, detail_anchor):
    """Validate scope, exact heading/backlink and direct evidence preservation."""
    require(0 <= index < len(before) and before[index] == old, 'Root record/index mismatch')
    require(old.startswith('- ') and new.startswith('- '), 'Only root bullet records may change')
    require('catalog-details-' not in old, 'Do not nest an existing root detail account')
    require(not re.search(r'<a\s+(?:name|id)=', old), 'Do not relocate a root anchor')
    owner = next((line.rstrip('\r\n') for line in reversed(before[:index]) if line.startswith('## ')), None)
    require(owner in SECTIONS, 'Root record outside supported synthesis sections')
    require(re.fullmatch(r'entry-root-[A-Za-z0-9_-]+', detail_anchor), 'Expected root-owned detail anchor')
    require('(README.md#' + SECTIONS[owner] + ')' in detail_section, 'Missing exact owning-section backlink')
    title = TITLE.match(old)
    require(title is None or new.startswith(title.group(0)), 'Root record title changed')
    new_links = list(LINK.finditer(new))
    require(len(new_links) == new.count(']('), 'Complex new root inline link')
    require(protected_links(old) <= {m.group(0) for m in new_links}, 'Protected root evidence link removed')
    require(set(PIN.findall(old)) <= set(PIN.findall(new)), 'Root exact pin removed')
    return SECTIONS[owner]
