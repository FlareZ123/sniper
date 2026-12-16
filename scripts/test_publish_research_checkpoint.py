import datetime as dt
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from scripts import publish_research_checkpoint as p


class ExactReplayTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.cwd = os.getcwd()
        os.chdir(self.tmp.name)
        self.addCleanup(self.tmp.cleanup)
        self.addCleanup(os.chdir, self.cwd)
        self.git('init', '-q', '-b', 'main')
        self.git('config', 'user.name', 'Test')
        self.git('config', 'user.email', 'test@example.invalid')
        self.lease = {'run_id': 'test-run', 'claimed_at': dt.datetime.now(dt.timezone.utc).isoformat()}
        self.put('agents/agent1/.lease.json', json.dumps(self.lease))
        self.put('problems/x/proof.md', 'original proof\n')
        self.put('problems/y/proof.md', 'other dependency\n')
        self.put('results/README.md', '# Results\n\n**10 internally verified complete original-problem solutions**\n\nA\nB\nC\nD\nE\nF\nG\nH\nI\nJ\nK\nL\nM\n')
        self.put('results/complete-solutions.md', '# Ledger\n\n<a name="entry-old"></a>\nold\n\nmore\n')
        self.parent = self.commit('base')
        self.index = 'results/README.md'
        self.ledger = 'results/complete-solutions.md'
        self.guards = {'problems/y/proof.md': p.obj(self.parent, 'problems/y/proof.md')}

    def git(self, *args):
        return subprocess.check_output(['git', *args], stderr=subprocess.DEVNULL).decode().strip()

    def put(self, path, text):
        f = Path(path)
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text(text)

    def commit(self, msg):
        self.git('add', '.')
        self.git('commit', '-qm', msg)
        return self.git('rev-parse', 'HEAD')

    def prepare(self):
        self.put('problems/x/review.md', 'independent review bytes\n')
        self.put(self.index, Path(self.index).read_text().replace('G\n', 'G reviewed\n'))
        self.put(self.ledger, Path(self.ledger).read_text().replace('# Ledger\n\n', '# Ledger\n\n<a name="entry-new"></a>\nnew\n\n'))
        prepared = self.commit('Agent 1: prepared test')
        specs, guards = p.prepare(self.parent, prepared, 'agent1', [self.index, self.ledger], self.guards)
        self.git('reset', '--hard', self.parent)
        return prepared, specs, guards

    def test_literal_index_patch_boundaries_and_exact_utf8(self):
        data = "α\r\nA\r\nAA\r\nlast😀".encode()
        edits = [{"old": "A\r\n", "new": "β\r\n"},
                 {"old": "last😀", "new": "new final\n"}]
        self.assertEqual(p.apply_literal_index_patches(data, edits),
                         "α\r\nβ\r\nAA\r\nnew final\n".encode())
        for original, patches in (
            (b"A\nA\n", [{"old": "A\n", "new": "B\n"}]),
            (b"AA\n", [{"old": "A\n", "new": "B\n"}]),
            (b"A\nB\n", [{"old": "A\n", "new": "B"}]),
            (b"A\nB\n", [{"old": "A\nB\n", "new": "C\n"},
                         {"old": "B\n", "new": "D\n"}]),
            (b"A\n", [{"old": "A\n", "new": "A\n"}]),
            (b"A\n", [{"old": "A\n", "new": ""}]),
            (b"A\n", [{"old": "A\n", "new": "N\0\n"}]),
        ):
            with self.subTest(patches=patches), self.assertRaises(ValueError):
                p.apply_literal_index_patches(original, patches)

    def test_patch_manifest_schema_fails_closed(self):
        valid = {"version": 1, "indexes": [{"path": self.index,
                 "base_blob": p.obj(self.parent, self.index),
                 "edits": [{"old": "G\n", "new": "G reviewed\n"}]}]}
        self.assertEqual(p.parse_index_patch_manifest(json.dumps(valid).encode()), valid["indexes"])
        variants = [
            {**valid, "version": True},
            {**valid, "indexes": [valid["indexes"][0]] * 2},
            {**valid, "indexes": [{**valid["indexes"][0], "path": ".github/workflows/x.yml"}]},
            {**valid, "indexes": [{**valid["indexes"][0], "base_blob": "main"}]},
            {**valid, "indexes": [{**valid["indexes"][0], "edits": []}]},
            {**valid, "indexes": [{**valid["indexes"][0], "edits": valid["indexes"][0]["edits"] * 65}]},
        ]
        for invalid in variants:
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                p.parse_index_patch_manifest(json.dumps(invalid).encode())
        with self.assertRaisesRegex(ValueError, "Duplicate"):
            p.parse_index_patch_manifest(b'{"version":1,"version":1,"indexes":[]}')
        with self.assertRaisesRegex(ValueError, "1 MiB"):
            p.parse_index_patch_manifest(b" " * (p.PATCH_MANIFEST_LIMIT + 1))

    def test_patch_commit_removes_transport_and_uses_existing_guards(self):
        manifest = "agents/agent1/" + p.PATCH_MANIFEST
        base_blob = p.obj(self.parent, self.index)
        new_data = p.read(self.parent, self.index).replace(b"G\n", b"G reviewed\n")
        expected = p.git("hash-object", "-w", "--stdin", data=new_data).stdout.decode().strip()
        item = {"path": self.index, "base_blob": base_blob, "expected_blob": expected,
                "edits": [{"old": "G\n", "new": "G reviewed\n"}]}
        self.put(manifest, json.dumps({"version": 1, "indexes": [item]}))
        self.put("problems/x/review.md", "review bytes\n")
        transport = self.commit("Agent 1: patch transport")
        self.assertEqual(p.obj(transport, self.index), base_blob)
        with self.assertRaisesRegex(ValueError, "Unsupported prepared change"):
            p.prepare(self.parent, transport, "agent1", [], {})
        expanded = p.expand_index_patch_commit(self.parent, transport, "agent1",
                                               "Agent 1: patch transport")
        self.assertIsNone(p.obj(expanded, manifest))
        self.assertEqual(p.obj(expanded, self.index), expected)
        self.assertEqual(p.obj(expanded, "problems/x/review.md"),
                         p.obj(transport, "problems/x/review.md"))
        specs, guards = p.prepare(self.parent, expanded, "agent1", [self.index], {manifest: None})
        self.git("reset", "--hard", self.parent)
        # Expansion stages Git objects but does not touch the working tree.
        # Remove the now-untracked transport fixture before simulating main.
        Path(manifest).unlink(missing_ok=True)
        self.put(self.index, Path(self.index).read_text().replace("M\n", "M concurrent\n"))
        live = self.commit("concurrent")
        tree = p.build_tree(live, specs, guards)
        self.assertEqual(p.read(tree, self.index), new_data.replace(b"M\n", b"M concurrent\n"))
        self.assertIsNone(p.obj(tree, manifest))
        self.put(manifest, "unexpected tracked transport on main\n")
        leaked = self.commit("transport leaked on main")
        with self.assertRaisesRegex(ValueError, "Read dependency changed: agents/agent1/"):
            p.build_tree(leaked, specs, guards)
        self.git("reset", "--hard", live)
        self.put("problems/x/proof.md", "changed dependency\n")
        changed = self.commit("changed dependency")
        with self.assertRaisesRegex(ValueError, "Read dependency changed"):
            p.build_tree(changed, specs, guards)

    def test_patch_commit_rejects_direct_overlap_and_wrong_output(self):
        manifest = "agents/agent1/" + p.PATCH_MANIFEST
        item = {"path": self.index, "base_blob": p.obj(self.parent, self.index),
                "edits": [{"old": "G\n", "new": "G reviewed\n"}]}
        self.put(manifest, json.dumps({"version": 1, "indexes": [item]}))
        self.put(self.index, "direct conflicting edit\n")
        transport = self.commit("Agent 1: direct overlap")
        with self.assertRaisesRegex(ValueError, "direct edit"):
            p.expand_index_patch_commit(self.parent, transport, "agent1", "Agent 1: direct overlap")
        self.git("reset", "--hard", self.parent)
        self.put(manifest, json.dumps({"version": 1, "indexes": [{**item, "expected_blob": "0"*40}]}))
        transport = self.commit("Agent 1: wrong output")
        with self.assertRaisesRegex(ValueError, "blob mismatch"):
            p.expand_index_patch_commit(self.parent, transport, "agent1", "Agent 1: wrong output")

    def test_exact_replay_preserves_disjoint_changes_and_proof_bytes(self):
        prepared, specs, guards = self.prepare()
        self.put(self.index, Path(self.index).read_text().replace('M\n', 'M concurrent\n'))
        self.put('problems/z/new.md', 'unrelated proof\n')
        head = self.commit('concurrent')
        tree = p.build_tree(head, specs, guards)
        self.assertIn(b'G reviewed\n', p.read(tree, self.index))
        self.assertIn(b'M concurrent\n', p.read(tree, self.index))
        self.assertEqual(p.obj(tree, 'problems/x/review.md'), p.obj(prepared, 'problems/x/review.md'))
        self.assertEqual(p.obj(tree, 'problems/z/new.md'), p.obj(head, 'problems/z/new.md'))
        self.assertEqual(p.read(tree, self.ledger), p.read(prepared, self.ledger))

    def test_problem_and_cross_problem_dependencies_fail_closed(self):
        _, specs, guards = self.prepare()
        self.put('problems/x/other.md', 'same problem concurrency\n')
        head = self.commit('changed local tree')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed: problems/x') as error:
            p.build_tree(head, specs, guards)
        self.assertIn(f'expected {guards["problems/x"]}', str(error.exception))
        self.assertIn(f'live {p.obj(head, "problems/x")}', str(error.exception))
        self.assertIn(f'at {head}', str(error.exception))
        self.git('reset', '--hard', self.parent)
        self.put('problems/y/proof.md', 'changed external dependency\n')
        head = self.commit('changed dependency')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
            p.build_tree(head, specs, guards)

    def test_overlapping_index_change_and_duplicate_anchor_fail(self):
        _, specs, guards = self.prepare()
        self.put(self.index, Path(self.index).read_text().replace('G\n', 'G concurrent\n'))
        head = self.commit('same record')
        with self.assertRaisesRegex(ValueError, 'index context'):
            p.build_tree(head, specs, guards)
        self.git('reset', '--hard', self.parent)
        self.put(self.ledger, Path(self.ledger).read_text() + '\n<a name="entry-new"></a>\n')
        head = self.commit('same anchor elsewhere')
        with self.assertRaisesRegex(ValueError, 'Duplicate explicit catalog anchor'):
            p.build_tree(head, specs, guards)

    def test_exact_index_default_and_lease(self):
        prepared, _, _ = self.prepare()
        specs, guards = p.prepare(self.parent, prepared, 'agent1', [], self.guards)
        self.put(self.index, Path(self.index).read_text().replace('M\n', 'M concurrent\n'))
        head = self.commit('disjoint, no opt-in')
        with self.assertRaisesRegex(ValueError, 'Related file changed'):
            p.build_tree(head, specs, guards)
        p.check_lease(head, 'agent1', self.lease)
        self.put('agents/agent1/.lease.json', json.dumps({**self.lease, 'run_id': 'other'}))
        head = self.commit('lease lost')
        with self.assertRaisesRegex(ValueError, 'lease lost'):
            p.check_lease(head, 'agent1', self.lease)

    def test_reject_workflow_other_agent_and_symlink(self):
        for path in ('.github/workflows/evil.yml', 'agents/agent2/memory.md', 'agents/agent1/.lease.json'):
            self.put(path, 'not permitted\n')
            prepared = self.commit('Agent 1: prohibited')
            with self.assertRaisesRegex(ValueError, 'Unsupported prepared change'):
                p.prepare(self.parent, prepared, 'agent1', [], {})
            self.git('reset', '--hard', self.parent)
        Path('problems/x/link').symlink_to('proof.md')
        prepared = self.commit('Agent 1: symlink')
        with self.assertRaisesRegex(ValueError, 'ordinary files'):
            p.prepare(self.parent, prepared, 'agent1', [], {})

    def test_count_is_not_automatically_rebased(self):
        old = p.read(self.parent, self.index)
        new = old.replace(b'**10 ', b'**11 ')
        hunks = p.make_hunks(old, new, self.index)
        with self.assertRaisesRegex(ValueError, 'index context'):
            p.replay_hunks(old.replace(b'**10 ', b'**12 '), hunks, self.index)

    def test_ambiguous_context_rejected(self):
        old = b'a\nb\nc\nd\ne\nx\na\nb\nc\nd\ne\n'
        new = old.replace(b'c\n', b'changed\n', 1)
        with self.assertRaisesRegex(ValueError, 'ambiguous index context'):
            p.make_hunks(old, new, self.index)


    def test_complete_portfolio_rows_preserve_adjacent_edits(self):
        path = 'problems/README.md'
        prefix = b'# Portfolio\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n'
        a = b'| [A](a/README.md) | open | a |\n'
        b = b'| [B](b/README.md) | open | b |\n'
        c = b'| [C](c/README.md) | open | c |\n'
        old = prefix + a + b + c + b'\nfooter\n'
        replacement = b.replace(b'open', b'candidate')
        new = old.replace(b, replacement)
        current = old.replace(a, a.replace(b'open', b'partial')).replace(c, c.replace(b'open', b'complete'))
        with self.assertRaisesRegex(ValueError, 'index context'):
            p.replay_hunks(current, p.make_hunks(old, new, path), path)
        plan = p.make_record_replay(old, new, path)
        self.assertIsInstance(plan, p.RecordReplay)
        self.assertEqual(p.replay_records(current, plan, path), current.replace(b, replacement))
        for bad in (current.replace(b, b.replace(b'open', b'changed')),
                    current.replace(b, b+b), current.replace(b, b'\n'+b),
                    current.replace(b, b.replace(b'[B]', b'[Other]')),
                    current.replace(b, b.replace(b'b |', b'b | extra |'))):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                p.replay_records(bad, plan, path)
        self.assertIsNone(p.make_record_replay(old, new.replace(b'[B]', b'[Other]'), path))
        self.assertIsNone(p.make_record_replay(old, new.replace(c, c+c), path))

    def test_legacy_unchanged_portfolio_pipes_after_live_repair(self):
        path = 'problems/README.md'
        prefix = b'# Portfolio\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n'
        a = b'| [A](a/README.md) | open | a |\n'
        b = b'| [B](b/README.md) | open | b |\n'
        legacy = b'| [C](c/README.md) | open | slack |C|+2s |\n'
        repaired = legacy.replace(b'|C|', b'\\|C\\|')
        old = prefix + a + b + legacy
        revised = b.replace(b'open', b'candidate')
        new = old.replace(b, revised)
        current = old.replace(legacy, repaired).replace(a, a.replace(b'open', b'partial'))
        plan = p.make_record_replay(old, new, path)
        self.assertIsInstance(plan, p.RecordReplay)
        self.assertEqual(p.replay_records(current, plan, path), current.replace(b, revised))
        with self.assertRaisesRegex(ValueError, 'Malformed portfolio row'):
            p.replay_records(old, plan, path)
        # A malformed row is never an eligible changed record, and repairing a
        # row in the prepared commit is a structural edit, not this replay.
        self.assertIsNone(p.make_record_replay(old, new.replace(legacy, legacy.replace(b'open', b'partial')), path))
        self.assertIsNone(p.make_record_replay(old, new.replace(legacy, repaired), path))
        self.assertIsNone(p.make_record_replay(old, new.replace(revised, revised.replace(b'b |', b'|B| |')), path))
        # A malformed duplicate still participates in identity uniqueness.
        duplicate = legacy.replace(b'[C](c/README.md)', b'[B](b/README.md)')
        self.assertIsNone(p.make_record_replay(old + duplicate, new + duplicate, path))

    def test_distinct_slug_portfolio_append_preserves_other_registrations(self):
        path = 'problems/README.md'
        prefix = b'# Portfolio\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n'
        a = b'| [A](a/README.md) | open | a |\n'
        b = b'| [B](b/README.md) | open | b |\n'
        c = b'| [C](c/README.md) | open | c |\n'
        d = b'| [D](d/README.md) | open | slack \\|D\\| |\n'
        e = b'| [E](e/README.md) | open | e |\n'
        footer = b'\nfooter\n'
        old = prefix + a + b + footer
        new = prefix + a + b + d + e + footer
        live = prefix + a.replace(b'open', b'partial') + b + c + footer
        plan = p.make_portfolio_append(old, new)
        self.assertIsInstance(plan, p.PortfolioAppendReplay)
        self.assertEqual(p.replay_portfolio_append(live, plan), live.replace(footer, d + e + footer))
        duplicate = d.replace(b'[D](d/README.md)', b'[D second question](d/other.md)')
        for bad in (live.replace(footer, duplicate + footer), live.replace(b, b.replace(b'b |', b'b | extra |')),
                    live.replace(b, b'\n' + b), live.removesuffix(footer).rstrip(b'\n')):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                p.replay_portfolio_append(bad, plan)
        for wrong in (prefix + a + d + b + e + footer,
                      new.replace(a, a.replace(b'open', b'partial')),
                      new.replace(d, d.replace(b'd/README.md', b'a/README.md')),
                      new.replace(e, duplicate), new.replace(d, d.replace(b'\\|', b'|')),
                      new.replace(footer, b'\nchanged footer\n')):
            self.assertIsNone(p.make_portfolio_append(old, wrong))


    def test_compact_portfolio_replay_derived_counts_and_disjoint_edits(self):
        def row(slug, status, note):
            return f"| [{slug}]({slug}/README.md) | {status} | {note} |\n".encode()
        def portfolio(opened, candidates, rows):
            return (f"# Open Problem Portfolio\n\n**{opened} open research dossiers · "
                    f"{candidates} complete candidates awaiting verification.** More.\n\n"
                    "| Problem | Status | Current result / next obligation |\n"
                    "|---|---|---|\n").encode() + b"".join(rows) + b"\nFooter\n"
        def score(n):
            return (f"**10 internally verified complete original-problem solutions**\n"
                    f"| Complete candidates awaiting verification | {n} |\n"
                    "| Internally verified solutions | 10 |\n").encode()
        a = row("a", "Awaiting verification", "old candidate")
        b = row("b", "Open for research", "unrelated")
        c = row("c", "Open for research", "removed after closure")
        a2 = row("a", "Open for research", "verified original; companion open")
        d = row("d", "Open for research", r"bound \|x\|")
        e = row("e", "Open for research", "independent new registration")
        b2 = row("b", "Open for research", "concurrent adjacent edit")
        # Parent numbers can be stale; exact prepared deltas establish intent.
        old = portfolio(20, 7, [a, b, c])
        new = portfolio(21, 6, [a2, d, b])
        plan = p.make_compact_portfolio_replay(old, new, {b"a", b"c", b"d"}, -1, 4)
        self.assertIsInstance(plan, p.CompactPortfolioReplay)
        live = portfolio(99, 123, [a, e, b2, c])
        self.assertEqual(p.replay_compact_portfolio(live, plan, score(8)),
                         portfolio(4, 7, [a2, e, d, b2]))
        # A copied parent field is safe to repair, independently for each count.
        for copied in (portfolio(20, 6, [a2, d, b]),
                       portfolio(21, 7, [a2, d, b]),
                       portfolio(20, 7, [a2, d, b])):
            with self.subTest(copied=copied):
                copied_plan = p.make_compact_portfolio_replay(
                    old, copied, {b"a", b"c", b"d"}, -1, 4)
                self.assertEqual(copied_plan, plan)
                self.assertEqual(p.replay_compact_portfolio(live, copied_plan, score(8)),
                                 portfolio(4, 7, [a2, e, d, b2]))
        for wrong in (portfolio(22, 6, [a2, d, b]),
                      portfolio(21, 99, [a2, d, b]),
                      portfolio(21, 6, [b, d, a2]),
                      new.replace(b"Footer", b"Changed footer"),
                      new.replace(d, d + d)):
            self.assertIsNone(p.make_compact_portfolio_replay(
                old, wrong, {b"a", b"c", b"d"}, -1, 4))
        self.assertIsNone(p.make_compact_portfolio_replay(old, new, {b"a", b"d"}, -1, 4))
        for conflict in (portfolio(3, 5, [a2, e, b2, c]),
                         portfolio(3, 5, [a, e, d, b2, c]),
                         portfolio(2, 5, [a, e, c]),
                         portfolio(2, 5, [a, b2, c, c])):
            with self.assertRaises(ValueError):
                p.replay_compact_portfolio(conflict, plan, score(8))
        with self.assertRaises(ValueError):
            p.replay_compact_portfolio(live, plan, score(0))

    def test_compact_portfolio_output_guard_covers_all_routes_and_exact_repair(self):
        path = "problems/README.md"
        summary = "**2 open research dossiers · 0 complete candidates awaiting verification.**\n\n"
        header = "| Problem | Status | Current result / next obligation |\n|---|---|---|\n"
        x = "| [X](x/README.md) | Open for research | first |\n"
        y = "| [Y](y/README.md) | Open for research | second |\n"
        extra = x.replace("[X]", "[X companion]").replace("first", "different question")
        valid = summary + header + x + y
        invalid = valid + extra
        self.put(path, valid)
        parent = self.commit("compact portfolio")
        for replay, record_replay in (([], []), ([path], []), ([path], [path])):
            with self.subTest(replay=replay, record_replay=record_replay):
                self.git("reset", "--hard", parent)
                self.put(path, invalid)
                prepared = self.commit("Agent 1: duplicate dossier with different label")
                specs, guards = p.prepare(parent, prepared, "agent1", replay, {},
                                           record_replay=record_replay)
                with self.assertRaisesRegex(ValueError, "Duplicate compact portfolio dossier x"):
                    p.build_tree(parent, specs, guards)

        # A non-compact prepared fallback must not discard a live compact header.
        self.git("reset", "--hard", parent)
        self.put(path, header + x + y)
        prepared = self.commit("Agent 1: remove compact header")
        specs, guards = p.prepare(parent, prepared, "agent1", [], {})
        with self.assertRaisesRegex(ValueError, "compact portfolio count line"):
            p.build_tree(parent, specs, guards)

        # Complete-record replay used to validate only row syntax, not the
        # dossier uniqueness of a concurrently corrupted compact destination.
        self.git("reset", "--hard", parent)
        self.put(path, valid.replace("first", "reviewed"))
        prepared = self.commit("Agent 1: independent row update")
        specs, guards = p.prepare(parent, prepared, "agent1", [path], {}, record_replay=[path])
        self.assertIsInstance(specs[path][4], p.RecordReplay)
        self.git("reset", "--hard", parent)
        self.put(path, invalid)
        live = self.commit("concurrent duplicate")
        with self.assertRaisesRegex(ValueError, "Duplicate compact portfolio dossier x"):
            p.build_tree(live, specs, guards)

        # A literal exact repair can remove duplicate rows. Legacy catalogs
        # without the compact count line still permit multiple distinct rows.
        self.put(path, valid)
        repaired = self.commit("Agent 1: exact consolidation")
        specs, guards = p.prepare(live, repaired, "agent1", [], {})
        self.assertEqual(p.read(p.build_tree(live, specs, guards), path), valid.encode())
        p.validate_portfolio_output((header + x + y).encode(), (header + x + y + extra).encode())

    def test_compact_portfolio_guarded_publication_and_scoreboard(self):
        path = "problems/README.md"
        header = ("# Open Problem Portfolio\n\n**1 open research dossiers · "
                  "1 complete candidates awaiting verification.** More.\n\n"
                  "| Problem | Status | Current result / next obligation |\n"
                  "|---|---|---|\n")
        x = "| [X](x/README.md) | Awaiting verification | candidate |\n"
        y = "| [Y](y/README.md) | Open for research | open |\n"
        new_x = "| [X](x/README.md) | Open for research | verified; companion open |\n"
        z = "| [Z](z/README.md) | Open for research | newly visible |\n"
        scoreboard = ("**0 internally verified complete original-problem solutions**\n"
                      "| Complete candidates awaiting verification | 1 |\n"
                      "| Internally verified solutions | 0 |\n")
        record = ("# X\n\n**Status:** Candidate\n**Dossier:** [Problem dossier](../../problems/x/README.md)\n"
                  "**Result:** done\n**Proof:** pinned proof\n**Checks:** pending\n")
        self.put(path, header + x + y)
        self.put("problems/x/README.md", "candidate dossier\n")
        self.put("problems/y/README.md", "open dossier\n")
        self.put("problems/z/README.md", "existing unlisted dossier\n")
        self.put("results/README.md", scoreboard)
        self.put("results/records/x.md", record)
        parent = self.commit("modern compact base")
        self.put(path, header.replace("**1 open", "**3 open").replace("1 complete", "0 complete") + new_x + z + y)
        self.put("problems/x/README.md", "verified; companion open\n")
        self.put("problems/z/README.md", "newly visible research\n")
        self.put("results/records/x.md", record.replace("Candidate", "Verified"))
        self.put("results/README.md", p.result_records.adjust_counts(scoreboard.encode(), 1, -1).decode())
        prepared = self.commit("Agent 1: prepared modern transition")
        specs, guards = p.prepare(parent, prepared, "agent1", [path], {}, record_replay=[path])
        self.assertIsInstance(specs[path][4], p.CompactPortfolioReplay)
        self.assertEqual(guards["problems/x"], p.obj(parent, "problems/x"))
        self.assertEqual(guards["problems/z"], p.obj(parent, "problems/z"))
        # Same exact prepared proof/status transition, but a copied old count
        # header, as in failed checkpoint 48728346462. Amend to a sibling commit
        # with the original parent; scoreboard/record arithmetic is unchanged.
        self.put(path, header + new_x + z + y)
        self.git("add", path)
        self.git("commit", "--amend", "-qm", "Agent 1: prepared with copied counters")
        copied = self.git("rev-parse", "HEAD")
        copied_specs, copied_guards = p.prepare(
            parent, copied, "agent1", [path], {}, record_replay=[path])
        self.assertIsInstance(copied_specs[path][4], p.CompactPortfolioReplay)
        self.assertEqual(copied_guards, guards)
        self.git("reset", "--hard", parent)
        # Another dossier changes adjacent row and registers a candidate.
        y2 = y.replace(" | open |", " | concurrent |")
        self.put(path, header.replace("1 complete", "2 complete") + x + y2)
        self.put("results/README.md", p.result_records.adjust_counts(scoreboard.encode(), 0, 1).decode())
        self.put("results/records/y.md", record.replace("# X", "# Y").replace("/x/README.md", "/y/README.md"))
        self.put("problems/y/README.md", "new candidate plus open work\n")
        live = self.commit("disjoint live candidate and adjacent row")
        expected = header.replace("**1 open", "**3 open") + new_x + z + y2
        for variant, dependencies in ((specs, guards), (copied_specs, copied_guards)):
            tree = p.build_tree(live, variant, dependencies)
            self.assertEqual(p.read(tree, path), expected.encode())
            self.assertEqual(p.read(tree, "results/README.md"),
                             p.result_records.adjust_counts(scoreboard.encode(), 1, 0))
            self.assertEqual(p.obj(tree, "results/records/y.md"), p.obj(live, "results/records/y.md"))
            self.assertEqual(p.obj(tree, "results/records/x.md"), p.obj(prepared, "results/records/x.md"))
        self.git("reset", "--hard", live)
        self.put("problems/z/README.md", "changed relevant evidence\n")
        changed = self.commit("related conflict")
        for variant, dependencies in ((specs, guards), (copied_specs, copied_guards)):
            with self.assertRaisesRegex(ValueError, "Read dependency changed"):
                p.build_tree(changed, variant, dependencies)

    def test_portfolio_append_replay_requires_created_directory_and_guards_it(self):
        path = 'problems/README.md'
        prefix = '# Portfolio\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n'
        a = '| [X](x/README.md) | open | proof |\n'
        b = '| [Y](y/README.md) | open | proof |\n'
        d = '| [D](d/README.md) | candidate | proof |\n'
        c = '| [C](c/README.md) | open | proof |\n'
        self.put(path, prefix + a)
        parent = self.commit('portfolio fixture')
        self.put(path, prefix + a + b)
        prepared_existing = self.commit('Agent 1: existing directory')
        specs, _ = p.prepare(parent, prepared_existing, 'agent1', [path], {}, record_replay=[path])
        self.assertNotIsInstance(specs[path][-1], p.PortfolioAppendReplay)
        self.git('reset', '--hard', parent)
        self.put(path, prefix + a + d)
        self.put('problems/d/README.md', 'new problem evidence\n')
        prepared = self.commit('Agent 1: new distinct registration')
        specs, guards = p.prepare(parent, prepared, 'agent1', [path], {}, record_replay=[path])
        self.assertIsInstance(specs[path][-1], p.PortfolioAppendReplay)
        self.assertIsNone(guards['problems/d'])
        self.git('reset', '--hard', parent)
        self.put(path, prefix + a.replace('open', 'partial') + c)
        self.put('problems/c/README.md', 'concurrent problem\n')
        head = self.commit('concurrent registration')
        tree = p.build_tree(head, specs, guards)
        self.assertEqual(p.read(tree, path).decode(), prefix + a.replace('open', 'partial') + c + d)
        self.assertEqual(p.obj(tree, 'problems/d/README.md'), p.obj(prepared, 'problems/d/README.md'))
        self.put('problems/d/README.md', 'same slug concurrent\n')
        head = self.commit('same problem registered')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed: problems/d'):
            p.build_tree(head, specs, guards)

    def test_malformed_portfolio_output_rejected_in_all_publication_modes(self):
        path = 'problems/README.md'
        prefix = '# Portfolio\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n'
        row = '| [X](x/README.md) | open | proof |\n'
        self.put(path, prefix + row)
        parent = self.commit('portfolio fixture')
        self.put(path, prefix + row.replace('proof', '|C|'))
        prepared = self.commit('Agent 1: accidental pipe error')
        for replay, record in (([], []), ([path], []), ([path], [path])):
            specs, guards = p.prepare(parent, prepared, 'agent1', replay, {}, record_replay=record)
            with self.subTest(replay=replay, record=record), self.assertRaisesRegex(
                    ValueError, r'Malformed portfolio row at line 5: x/README.md; 6 unescaped pipes'):
                p.build_tree(parent, specs, guards)

    def test_portfolio_directory_link_reports_exact_line_in_all_modes(self):
        path = 'problems/README.md'
        prefix = '# Portfolio\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n'
        row = '| [X](x/README.md) | open | proof |\n'
        damaged = row.replace('x/README.md', 'x/')
        self.put(path, prefix + row)
        parent = self.commit('portfolio fixture')
        self.put(path, prefix + damaged)
        prepared = self.commit('Agent 1: accidental directory-only link')
        for replay, record in (([], []), ([path], []), ([path], [path])):
            specs, guards = p.prepare(parent, prepared, 'agent1', replay, {}, record_replay=record)
            with self.subTest(replay=replay, record=record), self.assertRaisesRegex(
                    ValueError, r'Noncanonical portfolio problem link at line 5: x/;'):
                p.build_tree(parent, specs, guards)

        compact = ('**1 open research dossiers · 0 complete candidates awaiting verification.**\n\n'
                   + prefix + row.replace('x/README.md', 'x/other.md')).encode()
        with self.assertRaisesRegex(ValueError, r'Noncanonical compact portfolio row at line 7: .*x/other\.md'):
            p.compact_portfolio(compact)

    def test_portfolio_misplaced_delimiter_rejected(self):
        data = b'# Portfolio\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n| [X](x/README.md) | open | slack |C\\|\n'
        with self.assertRaisesRegex(ValueError, 'misplaced table delimiter'):
            p.record_lines(data, 'problems/README.md')

    def test_portfolio_detached_table_identifies_exact_interruption(self):
        path = 'problems/README.md'
        prefix = b'| Problem | Status | Current result / next obligation |\n|---|---|---|\n'
        first = b'| [X](x/README.md) | open | proof |\n'
        second = b'| [Y](y/README.md) | open | other |\n'
        for gap, detail in ((b'\n', 'blank-only gap'),
                            (b'\n  - Unique mathematical evidence\n', 'nonblank interruption at line 5')):
            last = 3 + gap.count(b'\n')
            for legacy in (None, set()):
                with self.subTest(gap=gap, legacy=legacy), self.assertRaisesRegex(
                        ValueError, rf'interruption at lines 4\.\.{last}; first detached row at line {last+1}; {detail}'):
                    p.record_lines(prefix + first + gap + second, path, legacy_bad_rows=legacy)
        _, records = p.record_lines(prefix + first + second + b'\n## Footer\n', path)
        self.assertEqual(len(records), 2)
        with self.assertRaisesRegex(ValueError, 'no rows after separator'):
            p.record_lines(prefix + b'\n## Footer\n', path)

    def test_anchored_root_bullet_keeps_identity_across_status_heading_change(self):
        path = 'results/README.md'
        old = b'# Results\n\n## Current\n- **A:** a\n- <a name="entry-b"></a> **B candidate:** proof\n- **C:** c\n'
        new = old.replace(b'B candidate:** proof', b'B accepted:** reviewed proof')
        current = old.replace(b'A:** a', b'A:** updated')
        plan = p.make_record_replay(old, new, path)
        self.assertIsInstance(plan, p.RecordReplay)
        self.assertEqual(p.replay_records(current, plan, path), current.replace(b'B candidate:** proof', b'B accepted:** reviewed proof'))
        self.assertIsNone(p.make_record_replay(old, new.replace(b'entry-b', b'entry-other'), path))
        for bad in (current + b'\n<a name="entry-b"></a>\n',
                    current.replace(b'- <a', b'## Different\n- <a'),
                    current.replace(b'- **C', b'  continuation\n- **C'),
                    current.replace(b'candidate:** proof', b'candidate:** changed')):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                p.replay_records(bad, plan, path)

    def test_complete_root_bullet_preserves_neighbors_and_unrelated_count(self):
        path = 'results/README.md'
        old = b'# Results\n\n**10 complete**\n\n## Current\n- **A:** a\n- **B:** b\n- **C:** c\n'
        new = old.replace(b'B:** b', b'B:** reviewed')
        current = old.replace(b'A:** a', b'A:** proof').replace(b'**10', b'**11')
        plan = p.make_record_replay(old, new, path)
        self.assertIsInstance(plan, p.RecordReplay)
        self.assertEqual(p.replay_records(current, plan, path), current.replace(b'B:** b', b'B:** reviewed'))
        for bad in (current.replace(b'- **C', b'  continuation\n- **C'),
                    current.replace(b'- **B', b'## Different\n- **B'),
                    current.replace(b'- **C', b'- **B:** duplicate\n- **C'),
                    current.replace(b'B:** b', b'B:** changed')):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                p.replay_records(bad, plan, path)
        self.assertIsNone(p.make_record_replay(old, new.replace(b'**10', b'**11'), path))
        self.assertIsNone(p.make_record_replay(old, new.replace(b'**B:', b'**Other:'), path))
        self.assertIsNone(p.make_record_replay(old, new + b'  continuation\n', path))
        self.assertIsNone(p.make_record_replay(old, new, 'results/candidate-solutions.md'))



    def test_root_heading_accounts_preserve_adjacent_promotion(self):
        # Shape of run 47771199429: two independently updated candidate
        # summaries in one heading account; the next heading was promoted.
        old = (b'# Results\n\n**10 internally verified complete original-problem solutions**\n\n'
               b'## OP2 candidate\n\n[OP2](../problems/a/README.md): proof.\n\n'
               b'## OP3 and OP5 candidates\n\n[OP3](../problems/b/README.md): proof.\n\n'
               b'[OP5](../problems/c/README.md): proof.\n\n'
               b'## OP4 candidate\n\n[OP4](../problems/d/README.md): proof.\n\n')
        new = old.replace(b'b/README.md): proof.', b'b/README.md): reviewed.')
        new = new.replace(b'c/README.md): proof.', b'c/README.md): reviewed.')
        live = old.replace(b'**10 ', b'**11 ').replace(
            b'## OP4 candidate', b'## OP4 verified').replace(
            b'd/README.md): proof.', b'd/README.md): verified proof.')
        with self.assertRaisesRegex(ValueError, 'index context'):
            p.replay_hunks(live, p.make_hunks(old, new, p.ROOT), p.ROOT)
        plan = p.make_root_heading_replay(old, new)
        self.assertIsInstance(plan, p.RootHeadingReplay)
        self.assertEqual(len(plan.edits), 1)
        self.assertEqual(p.replay_root_heading_sections(live, plan),
                         live.replace(b'b/README.md): proof.', b'b/README.md): reviewed.')
                             .replace(b'c/README.md): proof.', b'c/README.md): reviewed.'))
        # Concurrent target changes, aliases, nested headings, and additional
        # wrapped text must not be silently accepted.
        for bad in (live.replace(b'b/README.md): proof.', b'b/README.md): changed.'),
                    live.replace(b'## OP3 and OP5 candidates', b'## Other title'),
                    live + b'## OP3 and OP5 candidates\n\n[Duplicate](x): proof.\n',
                    live.replace(b'[OP5]', b'### Nested\n\n[OP5]'),
                    live.replace(b'[OP5]', b'wrapped continuation\n\n[OP5]'),
                    live + b'\n~~~\n## fake\n~~~\n'):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                p.replay_root_heading_sections(bad, plan)
        for unsupported in (new.replace(b'## OP3 and OP5 candidates', b'## Renamed'),
                            new.replace(b'[OP5]', b'## New section\n\n[OP5]'),
                            new.replace(b'[OP5]', b'Unlabelled addition.\n\n[OP5]'),
                            new.replace(b'[OP5]', b'<a name="entry-extra"></a>\n\n[OP5]'),
                            new.replace(b'**10 ', b'**11 ')):
            self.assertIsNone(p.make_root_heading_replay(old, unsupported))
        # Explicit promotion remains separately guarded; the heading body
        # transport cannot infer a count change.
        promotion = p.make_promotion_root(old, new.replace(b'**10 ', b'**11 '), 1, True)
        self.assertIsInstance(promotion.body, p.RootHeadingReplay)
        self.assertEqual(p.replay_promotion_root(live, promotion),
                         p.replay_root_heading_sections(live, plan).replace(b'**11 ', b'**12 '))

    def test_root_heading_accounts_prepare_and_stage_exact_bytes(self):
        old = ('# Results\n\n## First\n\n[One](../problems/y/proof.md): proof.\n\n'
               '## Target\n\n[Two](../problems/x/proof.md): proof.\n\n'
               '**Companion:** exact statement.\n\n## Last\n\n[Three](z): proof.\n')
        self.put(self.index, old)
        parent = self.commit('heading-account parent')
        new = old.replace('x/proof.md): proof.', 'x/proof.md): reviewed proof.')
        self.put(self.index, new)
        self.put('problems/x/review.md', 'exact independent review\n')
        prepared = self.commit('Agent 1: prepared heading-account review')
        specs, guards = p.prepare(parent, prepared, 'agent1', [self.index], self.guards,
                                  record_replay=[self.index])
        self.assertIsInstance(specs[self.index][-1], p.RootHeadingReplay)
        self.git('reset', '--hard', parent)
        live = old.replace('## First', '## First verified').replace(
            '## Last', '## Last updated').replace('[Three](z): proof.', '[Three](z): newer.')
        self.put(self.index, live)
        head = self.commit('unrelated concurrent heading changes')
        tree = p.build_tree(head, specs, guards)
        self.assertEqual(p.read(tree, self.index), live.replace(
            'x/proof.md): proof.', 'x/proof.md): reviewed proof.').encode())
        self.assertEqual(p.obj(tree, 'problems/x/review.md'),
                         p.obj(prepared, 'problems/x/review.md'))
        self.put('problems/x/proof.md', 'changed target proof\n')
        conflict = self.commit('concurrent target evidence')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
            p.build_tree(conflict, specs, guards)

    def test_catalog_record_replay_preserves_prepend_append_and_neighbor_edits(self):
        path = 'results/candidate-solutions.md'
        header = p.CATALOG_HEADERS[path] + b'\n'
        def record(key, body):
            return b'<a name="entry-' + key + b'"></a>\n### ' + key + b'\n\n' + body + b'\n\n'
        a, b, c = record(b'A', b'Old A'), record(b'B', b'Old B'), record(b'C', b'Old C')
        revised = b.replace(b'Old B', b'New review B')
        old = header + a + b
        new = header + a + revised
        plan = p.make_catalog_replay(old, new, path)
        self.assertIsInstance(plan, p.CatalogRecordReplay)
        live = header + c + a.replace(b'Old A', b'Concurrent A') + b + record(b'D', b'New D')
        self.assertEqual(p.replay_catalog_records(live, plan, path),
                         live.replace(b, revised))
        # A previous EOF record with only one final LF can become interior.
        plan_eof = p.make_catalog_replay(old[:-1], new[:-1], path)
        self.assertEqual(p.replay_catalog_records(live, plan_eof, path),
                         live.replace(b, revised))
        # No overlapping review, heading edit, duplicate or unanchored continuation.
        for bad in (live.replace(b'Old B', b'Other review B'),
                    live.replace(b'### B', b'### Renamed B'),
                    live + b,
                    live.replace(b + record(b'D', b'New D'), b + b'Unanchored continuation\n\n' + record(b'D', b'New D'))):
            with self.assertRaisesRegex(ValueError, 'standalone catalog record'):
                p.replay_catalog_records(bad, plan, path)
        self.assertIsNone(p.make_catalog_replay(old, new + c, path))
        self.assertIsNone(p.make_catalog_replay(old, new.replace(b'### B', b'### Renamed B'), path))
        self.assertIsNone(p.make_catalog_replay(old, new.replace(b'Old A', b'Old A\n\nUnanchored continuation'), path))
        self.assertIsNone(p.make_catalog_replay(old, new.replace(b'New review B', b'New review B\n\nUnanchored continuation'), path))

    def test_catalog_record_replay_multi_paragraph(self):
        for path in p.CATALOG_HEADERS:
            with self.subTest(path=path):
                header = p.CATALOG_HEADERS[path] + b'\n'
                def record(key, body):
                    return b'<a name="entry-' + key + b'"></a>\n### ' + key + b'\n\n' + body + b'\n\n'
                a = record(b'A', b'Old A\n\n**Companion:** A proof.')
                b = record(b'B', b'Old B\n\n\n[Reviewer](../problems/b/review.md) accepts.')
                c = record(b'C', b'Old C')
                revised = b.replace(b'Old B', b'New B').replace(b' accepts.\n\n', b' accepts.\n\n**Companion:** New theorem.\n\n')
                old, new = header + a + b, header + a + revised
                plan = p.make_catalog_replay(old, new, path)
                self.assertIsInstance(plan, p.CatalogRecordReplay)
                live = header + c + a.replace(b'A proof.', b'Concurrent A proof.') + b + record(b'D', b'New D')
                self.assertEqual(p.replay_catalog_records(live, plan, path), live.replace(b, revised))
                # Even a separately labeled live companion is part of the guarded old record.
                for bad in (live.replace(b' accepts.', b' disagrees.'),
                            live.replace(b' accepts.', b' accepts.\n\n**Other companion:** Unreviewed.'),
                            live.replace(b' accepts.', b' accepts.\n\nUnlabeled prose.'),
                            live.replace(b' accepts.', b' accepts.\n\n#### Subheading'),
                            live.replace(b' accepts.', b' accepts.\nwrapped line'), live + b):
                    with self.assertRaisesRegex(ValueError, 'standalone catalog record'):
                        p.replay_catalog_records(bad, plan, path)
                # Adding a labeled companion to a previously single-paragraph entry.
                simple = record(b'B', b'Old B')
                added = record(b'B', b'Old B\n\n**Kite companion:** New proof.')
                plan2 = p.make_catalog_replay(header + a + simple + c, header + a + added + c, path)
                self.assertIsInstance(plan2, p.CatalogRecordReplay)
                live2 = header + a.replace(b'A proof.', b'Concurrent A proof.') + simple + c.replace(b'Old C', b'Concurrent C')
                self.assertEqual(p.replay_catalog_records(live2, plan2, path), live2.replace(simple, added))
                self.assertIsNone(p.make_catalog_replay(header + a + simple, header + a + record(b'B', b'Old B\n\nUnlabeled prose.'), path))
                self.assertIsNone(p.make_catalog_replay(header + a + simple, header + a + added.replace(b'### B', b'### Renamed'), path))

    def test_catalog_record_replay_legacy_layout_and_guarded_tree(self):
        path = 'results/partial-results.md'
        header = p.CATALOG_HEADERS[path].decode() + '\n'
        mixed = '- <a name="entry-legacy"></a> Legacy inline record.\n\n'
        target = '<a id="entry-target"></a>\n\n### Target\n\nOld review.\n'
        revised = target.replace('Old review.', 'New review.')
        self.put(path, header + mixed + target)
        base = self.commit('catalog base')
        self.put(path, header + mixed + revised)
        self.put('problems/x/review.md', 'exact independent review\n')
        prepared = self.commit('Agent 1: prepared catalog review')
        specs, guards = p.prepare(base, prepared, 'agent1', [path], {}, record_replay=[path])
        self.assertIsInstance(specs[path][-1], p.CatalogRecordReplay)
        self.git('reset', '--hard', base)
        append = '\n<a name="entry-new"></a>\n### New\n\nNew candidate.\n'
        self.put(path, header + mixed.replace('Legacy inline', 'Concurrent inline') + target + append)
        head = self.commit('concurrent catalog append')
        tree = p.build_tree(head, specs, guards)
        self.assertEqual(p.read(tree, path).decode(), Path(path).read_text().replace(target, revised))
        self.assertEqual(p.obj(tree, 'problems/x/review.md'), p.obj(prepared, 'problems/x/review.md'))
        self.put('problems/x/proof.md', 'changed proof\n')
        changed = self.commit('same problem changed')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
            p.build_tree(changed, specs, guards)

    def test_distinct_dossier_catalog_prepend(self):
        for path, prefix in p.CATALOG_HEADERS.items():
            with self.subTest(path=path):
                header = prefix + b'\n'
                def rec(anchor, slug, body=b'Proof.'):
                    return (b'<a name="entry-' + anchor + b'"></a>\n\n### ' + anchor +
                            b'\n\n[Proof](../problems/' + slug + b'/proof.md) ' + body + b'\n\n')
                old = header + rec(b'old', b'old')
                insert = rec(b'new', b'x') + rec(b'new2', b'y', b'Proof.\n\n**Companion:** Verified lemma.')
                new = header + insert + old[len(header):]
                plan = p.make_catalog_prepend(old, new, path)
                self.assertIsInstance(plan, p.CatalogPrependReplay)
                live = (header + rec(b'concurrent', b'z') +
                        old[len(header):].replace(b'Proof.', b'New review.') + rec(b'last', b'last'))
                self.assertEqual(p.replay_catalog_prepend(live, plan, path),
                                 header + insert + live[len(header):])
                for collision in (rec(b'new', b'w'), rec(b'different', b'x')):
                    with self.assertRaises(ValueError):
                        p.replay_catalog_prepend(header + collision + live[len(header):], plan, path)
                for bad in (header + b'Preamble\n\n' + live[len(header):],
                            live.replace(header, header+b'\n', 1), live+b'\x60\x60\x60\nfence\n\x60\x60\x60\n'):
                    with self.assertRaises(ValueError):
                        p.replay_catalog_prepend(bad, plan, path)
                for malformed in (rec(b'new', b'x', b'Proof.\n\nUnlabeled paragraph.'),
                                  rec(b'new', b'x') + rec(b'another', b'x'),
                                  rec(b'new', b'x', b'[Other](../problems/z/p.md)'),
                                  rec(b'new', b'old'), rec(b'old', b'x'),
                                  rec(b'new', b'x').rstrip(b'\n')+b'\n',
                                  rec(b'new', b'x')+b'unanchored\n\n'):
                    self.assertIsNone(p.make_catalog_prepend(old, header+malformed+old[len(header):], path))
                self.assertIsNone(p.make_catalog_prepend(old, new.replace(b'entry-old', b'entry-changed'), path))
                self.assertIsNone(p.make_catalog_prepend(old, old+rec(b'new', b'x'), path))

    def test_catalog_prepend_publication_requires_touched_dossier_and_exact_guards(self):
        path = 'results/candidate-solutions.md'
        header = p.CATALOG_HEADERS[path].decode() + '\n'
        def record(anchor, slug, body):
            return f'<a name="entry-{anchor}"></a>\n\n### {anchor}\n\n[Proof](../problems/{slug}/proof.md) {body}\n\n'
        old = record('old', 'old', 'Original evidence.')
        inserted = record('new', 'x', 'Candidate proof.')
        self.put(path, header + old)
        base = self.commit('catalog base')
        self.put(path, header + inserted + old)
        unguarded = self.commit('Agent 1: prepared without problem change')
        specs, _ = p.prepare(base, unguarded, 'agent1', [path], {}, record_replay=[path])
        self.assertNotIsInstance(specs[path][-1], p.CatalogPrependReplay)
        self.git('reset', '--hard', base)
        self.put(path, header + inserted + old)
        self.put('problems/x/review.md', 'exact independent evidence\n')
        prepared = self.commit('Agent 1: new candidate record')
        specs, guards = p.prepare(base, prepared, 'agent1', [path], {}, record_replay=[path])
        self.assertIsInstance(specs[path][-1], p.CatalogPrependReplay)
        self.assertEqual(guards['problems/x'], p.obj(base, 'problems/x'))
        self.git('reset', '--hard', base)
        concurrent = record('concurrent', 'y', 'Independent candidate.')
        live = header + concurrent + old.replace('Original evidence.', 'Concurrent review.')
        self.put(path, live)
        self.put('problems/y/proof.md', 'independent new proof bytes\n')
        head = self.commit('concurrent independent candidate')
        tree = p.build_tree(head, specs, guards)
        self.assertEqual(p.read(tree, path).decode(), header + inserted + live[len(header):])
        self.assertEqual(p.obj(tree, 'problems/x/review.md'), p.obj(prepared, 'problems/x/review.md'))
        self.assertEqual(p.obj(tree, 'problems/y/proof.md'), p.obj(head, 'problems/y/proof.md'))
        exact_specs, exact_guards = p.prepare(base, prepared, 'agent1', [path],
                                             {path: p.obj(base, path)}, record_replay=[path])
        with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
            p.build_tree(head, exact_specs, exact_guards)
        self.put('problems/x/proof.md', 'overlapping proof change\n')
        changed = self.commit('same dossier changed')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
            p.build_tree(changed, specs, guards)

    def test_explicit_read_pins_on_changed_paths_remain_strict(self):
        proof = 'problems/x/proof.md'
        added = 'problems/x/review.md'
        removed = 'problems/x/obsolete.md'
        self.put(removed, 'obsolete bytes\n')
        base = self.commit('base with old artifact')
        self.put(proof, 'revised proof\n')
        self.put(added, 'new review\n')
        Path(removed).unlink()
        self.put(self.index, Path(self.index).read_text().replace('G\n', 'G reviewed\n'))
        prepared = self.commit('Agent 1: prepared with explicit write-path pins')
        exact = {path: p.obj(base, path) for path in (proof, added, removed, self.index)}
        self.assertIsNone(exact[added])
        specs, guards = p.prepare(base, prepared, 'agent1', [self.index], exact)
        self.assertTrue(all(guards[path] == sha for path, sha in exact.items()))
        self.git('reset', '--hard', base)
        self.put('problems/z/unrelated.md', 'independent bytes\n')
        head = self.commit('unrelated change')
        tree = p.build_tree(head, specs, guards)
        for path in exact:
            self.assertEqual(p.obj(tree, path), p.obj(prepared, path))
        self.assertEqual(p.obj(tree, 'problems/z/unrelated.md'), p.obj(head, 'problems/z/unrelated.md'))
        with self.assertRaisesRegex(ValueError, 'Prepared parent dependency mismatch'):
            p.prepare(base, prepared, 'agent1', [self.index], {**exact, proof: p.obj(prepared, proof)})
        with self.assertRaisesRegex(ValueError, 'Prepared parent dependency mismatch'):
            p.prepare(base, prepared, 'agent1', [self.index], {**exact, added: p.obj(prepared, added)})
        # A complete read of the index explicitly rules out even otherwise
        # replayable concurrent edits; the overlap is not silently discarded.
        self.git('reset', '--hard', head)
        self.put(self.index, Path(self.index).read_text().replace('M\n', 'M concurrent\n'))
        changed = self.commit('concurrent disjoint index change')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed: results/README.md'):
            p.build_tree(changed, specs, guards)
        self.git('reset', '--hard', head)
        self.put(proof, 'concurrent proof change\n')
        changed = self.commit('concurrent proof change')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
            p.build_tree(changed, specs, guards)

    def test_record_replay_opt_in_and_problem_guard(self):
        path = 'problems/README.md'
        self.put(path, '# Portfolio\n\n| Problem | Status | Current result / next obligation |\n|---|---|---|\n'
                       '| [X](x/README.md) | open | proof |\n| [Y](y/README.md) | open | proof |\n')
        base = self.commit('portfolio fixture')
        self.put(path, Path(path).read_text().replace('| open | proof |', '| candidate | proof |', 1))
        self.put('problems/x/review.md', 'exact review bytes\n')
        prepared = self.commit('Agent 1: candidate review')
        specs, guards = p.prepare(base, prepared, 'agent1', [path], {}, record_replay=[path])
        strict, strict_guards = p.prepare(base, prepared, 'agent1', [path], {})
        with self.assertRaisesRegex(ValueError, 'Record replay'):
            p.prepare(base, prepared, 'agent1', [], {}, record_replay=[path])
        self.git('reset', '--hard', base)
        self.put(path, Path(path).read_text().replace('[Y](y/README.md) | open', '[Y](y/README.md) | partial'))
        head = self.commit('neighbor changed')
        tree = p.build_tree(head, specs, guards)
        self.assertIn(b'[Y](y/README.md) | partial', p.read(tree, path))
        self.assertIn(b'[X](x/README.md) | candidate', p.read(tree, path))
        self.assertEqual(p.obj(tree, 'problems/x/review.md'), p.obj(prepared, 'problems/x/review.md'))
        with self.assertRaisesRegex(ValueError, 'index context'):
            p.build_tree(head, strict, strict_guards)
        self.put('problems/x/proof.md', 'changed proof\n')
        head = self.commit('same problem changed')
        with self.assertRaisesRegex(ValueError, 'Read dependency changed'):
            p.build_tree(head, specs, guards)



    def test_prepared_ledger_blank_line_after_anchor(self):
        header = p.LEDGER_HEADER
        old = header + b'<a name="entry-old"></a>\n### Old\n\nOld.\n\n'
        record = b'<a id="entry-new"></a>\n\n### New\n\nNew evidence.\n\n'
        new = header + record + old[len(header):]
        plan = p.make_ledger_prepend(old, new, (b'entry-new',))
        live = header + b'<a name="entry-concurrent"></a>\n### Other\n\nOther evidence.\n\n' + old[len(header):]
        self.assertEqual(p.replay_ledger_prepend(live, plan), header + record + live[len(header):])
        for bad in (new.replace(b'\n\n### New', b'\n\n\n### New'),
                    new.replace(b'entry-new', b'entry-other'),
                    new.replace(b'New evidence.', b'<a name="entry-hidden"></a> New evidence.')):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                p.make_ledger_prepend(old, bad, (b'entry-new',))

    def test_explicit_promotion_replay_preserves_independent_count_and_ledger(self):
        root = b'# Results\n\n**10 internally verified complete original-problem solutions** (as of 4 December 2026).\n\n## Current\n- **A:** a\n- **B:** b\n- **C:** c\n'
        entry = b'<a name="entry-new"></a>\n### New\n\nProof and reviews.\n\n'
        other = b'<a id="entry-other"></a>\n### Other\n\nOther evidence.\n\n'
        old_ledger = p.LEDGER_HEADER + b'<a name="entry-old"></a>\n### Old\n\nOld evidence.\n\n'
        self.put(self.index, root.decode())
        self.put(self.ledger, old_ledger.decode())
        base = self.commit('promotion fixture')
        self.put(self.index, root.replace(b'**10 ', b'**11 ').replace(b'B:** b', b'B:** verified').decode())
        self.put(self.ledger, (p.LEDGER_HEADER + entry + old_ledger[len(p.LEDGER_HEADER):]).decode())
        self.put('problems/x/review.md', 'exact second review\n')
        prepared = self.commit('Agent 1: prepared promotion')
        opts = {'count_delta': 1, 'ledger_anchors': ['entry-new']}
        replay = [self.index, self.ledger]
        specs, guards = p.prepare(base, prepared, 'agent1', replay, {}, record_replay=[self.index], promotion=opts)
        self.git('reset', '--hard', base)
        current_root = root.replace(b'**10 ', b'**12 ').replace(b'A:** a', b'A:** concurrently verified')
        current_ledger = p.LEDGER_HEADER + other + old_ledger[len(p.LEDGER_HEADER):]
        self.put(self.index, current_root.decode())
        self.put(self.ledger, current_ledger.decode())
        head = self.commit('disjoint promotion')
        tree = p.build_tree(head, specs, guards)
        self.assertEqual(p.read(tree, self.index), current_root.replace(b'**12 ', b'**13 ').replace(b'B:** b', b'B:** verified'))
        self.assertEqual(p.read(tree, self.ledger), p.LEDGER_HEADER + entry + current_ledger[len(p.LEDGER_HEADER):])
        self.assertEqual(p.obj(tree, 'problems/x/review.md'), p.obj(prepared, 'problems/x/review.md'))
        for path, data, pattern in (
            (self.index, current_root.replace(b'**12 ', b'**9 '), 'count decreased'),
            (self.index, current_root.replace(b'4 December', b'5 December'), 'count metadata'),
            (self.index, current_root.replace(b'B:** b', b'B:** changed'), 'complete index record'),
            (self.ledger, p.LEDGER_HEADER + entry + current_ledger[len(p.LEDGER_HEADER):], 'anchor already exists'),
            ('problems/x/proof.md', b'changed proof\n', 'Read dependency changed')):
            self.git('reset', '--hard', head)
            self.put(path, data.decode())
            bad = self.commit('conflict')
            with self.subTest(path=path, pattern=pattern), self.assertRaisesRegex(ValueError, pattern):
                p.build_tree(bad, specs, guards)

    def test_promotion_rejects_unprepared_delta_and_nonprepend_ledger(self):
        root = b'# Results\n\n**10 internally verified complete original-problem solutions**\n\n## Current\n- **A:** a\n'
        revised = root.replace(b'**10 ', b'**11 ').replace(b'A:** a', b'A:** verified')
        old = p.LEDGER_HEADER + b'<a name="entry-old"></a>\n### Old\n\nOld.\n\n'
        new = b'<a name="entry-new"></a>\n### New\n\nEvidence.\n\n'
        with self.assertRaisesRegex(ValueError, 'count delta'):
            p.make_promotion_root(root, revised, 2)
        with self.assertRaisesRegex(ValueError, 'also update root'):
            p.make_promotion_root(root, root.replace(b'**10 ', b'**11 '), 1)
        with self.assertRaisesRegex(ValueError, 'both root and ledger'):
            p.promotion_options({'count_delta': 1, 'ledger_anchors': ['entry-new']}, [p.ROOT])
        for options in ({'count_delta': True, 'ledger_anchors': ['entry-new']},
                        {'count_delta': -1, 'ledger_anchors': ['entry-new']},
                        {'count_delta': 1, 'ledger_anchors': ['entry-new', 'entry-new']}):
            with self.subTest(options=options), self.assertRaises(ValueError):
                p.promotion_options(options, [p.ROOT, p.LEDGER])
        for bad in (old + new, p.LEDGER_HEADER + new + old[len(p.LEDGER_HEADER):].replace(b'Old.', b'Modified.'),
                    p.LEDGER_HEADER + new + new + old[len(p.LEDGER_HEADER):],
                    p.LEDGER_HEADER + new.replace(b'Evidence.', b'') + old[len(p.LEDGER_HEADER):],
                    p.LEDGER_HEADER + new.replace(b'entry-new', b'entry-old') + old[len(p.LEDGER_HEADER):]):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                p.make_ledger_prepend(old, bad, (b'entry-new',))


class PushRejectionTest(unittest.TestCase):
    def test_exact_ref_lock_and_non_fast_forward_rejections(self):
        commit = '4b02c495173a7109afbb9313d51e2b29c0e67384'
        head = '7e3252d726cfc2bc890bc24c406e2ed5d743ea7f'
        observed = 'd7dfb0581766bb4166d5dcf07c36b2ae6ee6af96'
        later = 'f' * 40
        race = (f"[remote rejected] (cannot lock ref 'refs/heads/main': "
                f"is at {observed} but expected {head})")

        def push(reason, rc=1, source=commit, destination='refs/heads/main'):
            stdout = f'To https://github.com/example/repo\n!\t{source}:{destination}\t{reason}\nDone\n'
            return subprocess.CompletedProcess([], rc, stdout.encode(), b'error: failed to push some refs\n')

        for reason in (race, '[rejected] (fetch first)', '[rejected] (non-fast-forward)'):
            with self.subTest(reason=reason):
                self.assertTrue(p.retryable_push_rejection(push(reason), commit, head, observed))
                # More concurrent updates may land before the observation.
                self.assertTrue(p.retryable_push_rejection(push(reason), commit, head, later))
                self.assertFalse(p.retryable_push_rejection(push(reason), commit, head, head))
        for bad in (
                push(race, rc=0),
                push(race, source=later),
                push(race, destination='refs/heads/other'),
                push(race.replace(head, later)),
                push(race.replace(observed, head)),
                push(race + ' unexpected suffix'),
                push('[remote rejected] (hook declined)'),
                push('[remote rejected] (cannot lock ref)'),
                subprocess.CompletedProcess([], 1, b'', push(race).stdout),
                subprocess.CompletedProcess([], 1, b'', b'connection reset'),
                subprocess.CompletedProcess([], 1, push(race).stdout * 2, b'')):
            with self.subTest(report=bad.stdout, stderr=bad.stderr):
                self.assertFalse(p.retryable_push_rejection(bad, commit, head, observed))

if __name__ == '__main__':
    unittest.main()
