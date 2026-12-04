import unittest
from .catalog_compaction_selection import select_unchanged_compaction

S = 'results/catalog-details-20261204-fixture.md'
P = 'results/partial-results.md'
C = 'results/candidate-solutions.md'
R = 'results/README.md'
HEADER = '# Detail\n\n'


def fixture(path, name, inline=False):
    owner = 'entry-' + name
    anchor = 'entry-overflow-' + name
    proof = f'[Proof](../problems/{name}/im-results/proof.md)'
    marker = f'<a name="{owner}"></a>'
    prefix = '- ' + marker + ' ' if inline else ''
    old = prefix + proof + ' ' + ('exact ' * 150) + '\n'
    new = prefix + proof + f' [Full]({S.split("/")[-1]}#{anchor}).\n'
    block = old if inline else marker + '\n### Record\n\n' + old
    section = f'<a name="{anchor}"></a>\n### Record\n\n[Canonical]({path.split("/")[-1]}#{owner}).\n\n{old}\n'
    # The canonical anchor is never copied into the detail body.
    section = section.replace(prefix, '', 1) if inline else section
    return old, new, block, section


class SelectionTests(unittest.TestCase):
    def test_partial_replay(self):
        a, b, c = fixture(P, 'a'), fixture(P, 'b', True), fixture(C, 'c')
        detail = HEADER + a[3] + b[3] + c[3]
        edits = {P: [a[:2], b[:2]], C: [c[:2]]}
        fresh = {P: a[2] + b[2].replace('exact ', 'new ', 1), C: c[2]}
        selected, output, skipped = select_unchanged_compaction(edits, detail, S, fresh)
        self.assertEqual(selected, {P: [a[:2]], C: [c[:2]]})
        self.assertEqual(output, HEADER + a[3] + c[3])
        self.assertEqual(skipped[0][:2], (P, 'entry-overflow-b'))
        self.assertEqual(len(skipped), 1)

    def test_stale_moved_duplicate_fenced(self):
        a, b = fixture(P, 'a'), fixture(P, 'b')
        edits = {P: [a[:2], b[:2]]}
        detail = HEADER + a[3] + b[3]
        for bad in [a[2].replace('entry-a', 'entry-moved'), a[2] + a[2], a[2] + '<a id="entry-a"></a>\n', '```md\n' + a[2] + '```\n', a[2].replace('### Record\n\n', '### Record\n\nNew body.\n\n')]:
            with self.subTest(bad=bad[:80]):
                selected, output, skipped = select_unchanged_compaction(edits, detail, S, {P: bad + b[2]})
                self.assertEqual(selected, {P: [b[:2]]})
                self.assertEqual(output, HEADER + b[3])
                self.assertEqual(len(skipped), 1)

    def test_fail_closed(self):
        a, b = fixture(P, 'a'), fixture(P, 'b')
        edits, fresh = {P: [a[:2]]}, {P: a[2]}
        for detail in [HEADER + a[3] + a[3], HEADER + a[3] + b[3], HEADER + a[3].replace('partial-results.md#entry-a', 'partial-results.md#entry-x') + '[x](#entry-overflow-b)', HEADER + a[3] + f'[x]({S.split("/")[-1]}#entry-overflow-b)', HEADER + a[3] + '<a href="https://example.test/x#entry-overflow-a">x</a>', HEADER + a[3].replace('[Canonical]', 'No backlink')]:
            with self.subTest(detail=detail[-100:]), self.assertRaises(ValueError):
                select_unchanged_compaction(edits, detail, S, fresh)
        with self.assertRaises(ValueError):
            select_unchanged_compaction(edits, HEADER + a[3], S, {P: 'stale'})

    def test_inline_crlf_and_untouched_companion(self):
        a = fixture(P, 'a', True)
        old, new, block, section = (part.replace('\n', '\r\n') for part in a)
        fresh = {P: block + 'Unrelated.\r\n'}
        edits, output, skipped = select_unchanged_compaction({P: [(old, new)]}, HEADER.replace('\n', '\r\n') + section, S, fresh)
        self.assertEqual(edits, {P: [(old, new)]})
        self.assertEqual(output, HEADER.replace('\n', '\r\n') + section)
        self.assertEqual(skipped, [])

    def test_root_section_and_preserved_bytes(self):
        def root(name, owner):
            proof = f'[Proof](../problems/{name}/im-results/proof.md)'
            old = f'- **{name}**: {proof} ' + ('detail ' * 120) + '\n'
            anchor = 'entry-root-' + name
            new = f'- **{name}**: {proof} [Full]({S.split("/")[-1]}#{anchor}).\n'
            section = f'<a name="{anchor}"></a>\n### {name}\n\n[Root](README.md#{owner}).\n\n{old}\n'
            return old, new, section
        a = root('a', 'current-cross-problem-findings')
        b = root('b', 'what-has-been-achieved')
        fresh = {R: '## What has been achieved\n' + a[0] + b[0]}
        selected, output, skipped = select_unchanged_compaction({R: [a[:2], b[:2]]}, HEADER + a[2] + b[2], S, fresh, root_synthesis=True)
        self.assertEqual(selected, {R: [b[:2]]})
        self.assertEqual(output, HEADER + b[2])
        self.assertEqual(len(skipped), 1)


if __name__ == '__main__':
    unittest.main()
