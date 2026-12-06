import unittest
from .catalog_compaction_selection import (
    portfolio_columns, portfolio_table_rows,
    select_unchanged_compaction, select_unchanged_portfolio,
)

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
        for bad in [a[2].replace('entry-a', 'entry-moved'), a[2] + a[2], a[2] + '<a id="entry-a"></a>\n', '```md\n' + a[2] + '```\n', '<!--\n' + a[2] + '-->\n', a[2].replace('### Record\n\n', '### Record\n\nNew body.\n\n')]:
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

    def test_root_stable_leading_anchor_replay(self):
        heading = '## Current cross-problem findings\n'
        def record(name, attribute):
            owner = 'entry-current-' + name + '.v1'
            anchor = 'entry-root-' + name
            marker = f'- <a {attribute}="{owner}"></a> '
            proof = f'[Proof](../problems/{name}/im-results/proof.md)'
            body = f'- **{name}**: {proof} ' + ('detail ' * 120) + '\n'
            old = marker + body[2:]
            new = marker + f'**{name}**: {proof} [Full]({S.split("/")[-1]}#{anchor}).\n'
            section = f'<a name="{anchor}"></a>\n### {name}\n\n[Root](README.md#{owner}).\n\n{body}\n'
            return old, new, section, owner
        a, b = record('a', 'id'), record('b', 'name')
        edits = {R: [a[:2], b[:2]]}
        detail = HEADER + a[2] + b[2]
        selected, output, skipped = select_unchanged_compaction(edits, detail, S, {R: heading + a[0] + b[0]}, root_synthesis=True)
        self.assertEqual(selected, edits)
        self.assertEqual(output, detail)
        self.assertEqual(skipped, [])
        duplicate = f'<a name="{a[3]}"></a>\n'
        for bad in (a[0] + duplicate, a[0].replace('detail ', 'changed ', 1), a[0].replace('id=', 'name=')):
            selected, output, skipped = select_unchanged_compaction(edits, detail, S, {R: heading + bad + b[0]}, root_synthesis=True)
            self.assertEqual(selected, {R: [b[:2]]})
            self.assertEqual(output, HEADER + b[2])
            self.assertEqual(len(skipped), 1)


    def test_root_anchored_record_cannot_move_headings(self):
        h = '## Current cross-problem findings'
        other = '## What has been achieved'
        def record(name):
            owner = 'entry-current-' + name
            anchor = 'entry-root-' + name
            proof = f'[Proof](../problems/{name}/im-results/proof.md)'
            body = f'- **{name}**: {proof} ' + ('detail ' * 120) + '\n'
            marker = f'- <a name="{owner}"></a> '
            old = marker + body[2:]
            new = marker + f'**{name}**: {proof} [Full]({S.split("/")[-1]}#{anchor}).\n'
            section = f'<a name="{anchor}"></a>\n### {name}\n\n[Root](README.md#{owner}).\n\n{body}\n'
            return old, new, section
        a, b = record('a'), record('b')
        edits = {R: [a[:2], b[:2]]}
        detail = HEADER + a[2] + b[2]
        heads = {a[0]: h, b[0]: h}
        for fresh in (h + '\n' + b[0] + other + '\n' + a[0],
                      h + '\n<!--\n' + a[0] + '-->\n' + b[0]):
            selected, output, skipped = select_unchanged_compaction(
                edits, detail, S, {R: fresh}, root_synthesis=True, root_headings=heads)
            self.assertEqual(selected, {R: [b[:2]]})
            self.assertEqual(output, HEADER + b[2])
            self.assertEqual(len(skipped), 1)
        with self.assertRaises(ValueError):
            select_unchanged_compaction(edits, detail, S, {R: h + '\n' + a[0] + b[0]},
                                        root_synthesis=True, root_headings={a[0]: h})


class PortfolioSelectionTests(unittest.TestCase):
    def row(self, slug, title=None, summary="Long original summary"):
        return f"| [{title or slug}]({slug}/README.md) | Open | {summary} |\n"

    def table(self, *rows):
        return ("# Portfolio\n\n| Problem | Status | Current result / next obligation |\n"
                "|---|---|---|\n" + "".join(rows))

    def test_select_independent_rows(self):
        a, b, c, d = (self.row(slug) for slug in "abcd")
        pairs = [(old, old.replace("Long original summary", "Short")) for old in (a, b, c, d)]
        guards = {f"problems/{slug}/README.md": slug for slug in "abcd"}
        current = dict(guards)
        current["problems/c/README.md"] = "changed"
        del current["problems/d/README.md"]
        fresh = self.table(a, b.replace("Long original summary", "Concurrent proof"), c, d,
                           self.row("new"))
        selected, skipped = select_unchanged_portfolio(pairs, fresh, guards, current)
        self.assertEqual(selected, pairs[:1])
        self.assertEqual(len(skipped), 3)
        self.assertIn("stale", skipped[0][2])
        self.assertIn("dossier", skipped[1][2])
        self.assertIn("dossier", skipped[2][2])

    def test_shared_dossier_and_crlf(self):
        a = self.row("same", "First question").replace("\n", "\r\n")
        b = self.row("same", "Second question").replace("\n", "\r\n")
        pairs = [(row, row.replace("Long original summary", "Short")) for row in (a, b)]
        guards = {"problems/same/README.md": "sha"}
        selected, skipped = select_unchanged_portfolio(pairs, self.table(a, b), guards, guards)
        self.assertEqual(selected, pairs)
        self.assertFalse(skipped)
        with self.assertRaises(ValueError):
            select_unchanged_portfolio(pairs, self.table(a, b), guards, {})

    def test_duplicate_and_missing_direct_target(self):
        a, b, c = (self.row(slug) for slug in "abc")
        pairs = [(row, row.replace("Long original summary", "Short")) for row in (a, b, c)]
        guards = {f"problems/{slug}/README.md": slug for slug in "abc"}
        fresh = self.table(a, a, b, c)
        selected, skipped = select_unchanged_portfolio(
            pairs, fresh, guards, guards, {b: ["problems/b/proof.md"]})
        self.assertEqual(selected, pairs[2:])
        self.assertIn("ambiguous", skipped[0][2])
        self.assertIn("no longer tracked", skipped[1][2])

    def test_backslash_parity_and_literal_cells(self):
        for count in range(6):
            with self.subTest(backslashes=count):
                inside = self.row("a", summary="math " + "\\" * count + "| x")
                if count % 2:
                    self.assertIn("\\" * count + "| x", portfolio_columns(inside)[3])
                else:
                    with self.assertRaises(ValueError):
                        portfolio_columns(inside)
                closing = self.row("a").rstrip(" |\n") + "\\" * count + "|\n"
                if count % 2:
                    with self.assertRaises(ValueError):
                        portfolio_columns(closing)
                else:
                    self.assertTrue(portfolio_columns(closing)[3].endswith("\\" * count))
        self.assertEqual(portfolio_table_rows(self.table(self.row("a")).splitlines(keepends=True)),
                         [2, 3, 4])

    def test_strict_live_replay_checks_all_records_and_targets(self):
        a, b = self.row("a"), self.row("b")
        pairs = [(row, row.replace("Long original summary", "Short")) for row in (a, b)]
        guards = {"problems/a/README.md": "a", "problems/b/README.md": "b"}
        fresh = self.table(a, b, self.row("unrelated"))
        self.assertEqual(select_unchanged_portfolio(
            pairs, fresh, guards, guards, require_all=True), (pairs, []))
        variants = [
            (fresh, guards, {a: ["problems/a/removed-proof.md"]}),
            (fresh, {**guards, "problems/a/README.md": "changed"}, {}),
            (self.table(b) + "\n~~~md\n" + a + "~~~\n", guards, {}),
            (self.table(a, a, b), guards, {}),
            (fresh.replace("| Open |", "| Changed |", 1), guards, {}),
        ]
        for current, dossiers, missing in variants:
            with self.subTest(current=current, missing=missing), self.assertRaises(ValueError):
                select_unchanged_portfolio(pairs, current, guards, dossiers,
                                           missing, require_all=True)
        invalid = self.table(a, b, self.row("bad", summary="extra " + "\\\\" + "| pipe"))
        with self.assertRaises(ValueError):
            select_unchanged_portfolio(pairs, invalid, guards, guards, require_all=True)

    def test_fail_closed_on_invalid_or_empty_selection(self):
        a = self.row("a")
        pair = (a, a.replace("Long original summary", "Short"))
        guards = {"problems/a/README.md": "sha"}
        for fresh in (self.table(a).replace("|---|---|---|", "|---|---|"),
                      self.table(a) + "\n" + self.row("b"),
                      "~~~\n" + self.table(a) + "~~~\n",
                      self.table(a.replace("Long original summary", "Changed")),
                      self.table(self.row("b")) + "\n~~~\n" + a + "~~~\n",
                      self.table(a, pair[1])):
            with self.subTest(fresh=fresh), self.assertRaises(ValueError):
                select_unchanged_portfolio([pair], fresh, guards, guards)
        with self.assertRaises(ValueError):
            select_unchanged_portfolio([pair], self.table(a), {}, guards)
        with self.assertRaises(ValueError):
            select_unchanged_portfolio([pair, pair], self.table(a), guards, guards)
        with self.assertRaises(ValueError):
            select_unchanged_portfolio(
                [(a, pair[1].replace("| Open |", "| Verified |"))],
                self.table(a), guards, guards)

if __name__ == '__main__':
    unittest.main()
