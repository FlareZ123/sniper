import unittest
from root_compaction_guard import validate_root_record, visible_lines

P = 'a' * 40
H = '## Current cross-problem findings\n'
TITLE = '- **Example theorem (candidate; A ACCEPT):** '
PROOF = '[Proof](../problems/p/im-results/p.md)'
REVIEW = '[A](../problems/p/im-results/review-a.md)'
EXTRA = '[Computation](../problems/p/sims/check.py)'
CAT = '[Catalog](candidate-solutions.md#entry-p)'
SECOND = '[Dossier](../problems/p/README.md)'
AFTER = '[Next](../problems/p/im-results/next.md)'
OLD = TITLE + PROOF + ' ' + P + ' ' + REVIEW + ' ' + SECOND + ' ' + EXTRA + ' ' + AFTER + ' ' + CAT + '. ' + 'Detail. ' * 100 + '\n'
NEW = TITLE + 'Exact theorem; B pending. ' + PROOF + ' ' + P + ' ' + REVIEW + ' ' + SECOND + ' ' + CAT + ' [Full](catalog-details-20261204-test.md#entry-root-p).\n'
DETAIL = '<a name="entry-root-p"></a>\n[Return](README.md#current-cross-problem-findings).\n' + OLD

class Guard(unittest.TestCase):
    def check(self, old=OLD, new=NEW, heading=H, detail=DETAIL, anchor='entry-root-p'):
        return validate_root_record([heading, '\n', old], 2, old, new, detail, anchor)

    def test_valid(self):
        self.assertEqual(self.check(), 'current-cross-problem-findings')
    def test_wrong_section(self):
        for h in ('## Historical section anchors\n', '## What has been achieved\n'):
            with self.assertRaises(ValueError): self.check(heading=h)
    def test_wrong_owner(self):
        with self.assertRaises(ValueError): self.check(anchor='entry-overflow-candidate-p')
    def test_protected(self):
        for token in (PROOF, REVIEW, SECOND, CAT, P):
            with self.subTest(token=token), self.assertRaises(ValueError): self.check(new=NEW.replace(token, ''))
    def test_title(self):
        with self.assertRaises(ValueError): self.check(new=NEW.replace('candidate', 'verified', 1))
    def test_nonbullet(self):
        with self.assertRaises(ValueError): self.check(old=OLD[2:])
    def test_nested_or_anchored(self):
        for suffix in (' [Old](catalog-details-20261204-old.md#entry-root-p)', '<a name="entry-root-x"></a>'):
            with self.assertRaises(ValueError): self.check(old=OLD + suffix)
    def test_leading_anchor(self):
        for attribute in ('name', 'id'):
            marker = f'- <a {attribute}="entry-stable"></a> '
            old, new = marker + OLD[2:], marker + NEW[2:]
            detail = DETAIL.replace('current-cross-problem-findings', 'entry-stable')
            self.assertEqual(self.check(old=old, new=new, detail=detail), 'entry-stable')
            for invalid in (NEW, new.replace(attribute + '=', ('id' if attribute == 'name' else 'name') + '='), new + '<a id="entry-extra"></a>'):
                with self.assertRaises(ValueError):
                    self.check(old=old, new=invalid, detail=detail)
            with self.assertRaises(ValueError):
                self.check(old=old, new=new, detail=DETAIL)
            with self.assertRaises(ValueError):
                self.check(old=old, new=new, detail=detail + marker)
            with self.assertRaises(ValueError):
                validate_root_record([H, '<a name="entry-stable"></a>\n', old], 2, old, new, detail, 'entry-root-p')

    def test_malformed_link(self):
        with self.assertRaises(ValueError): self.check(old=OLD + '[complex](https://example.com/a(b))')
    def test_pin_adjacent(self):
        changed = OLD.replace(P + ' ' + REVIEW, P + ' ' + AFTER + ' ' + REVIEW)
        with self.assertRaises(ValueError): self.check(old=changed)
    def test_backlink(self):
        with self.assertRaises(ValueError): self.check(detail=DETAIL.replace('current-cross-problem-findings', 'what-has-been-achieved'))

    def test_exact_pin_occurrence_order(self):
        q = 'b' * 40
        triple = P + ' ' + q + ' ' + P
        old, new = OLD.replace(P, triple), NEW.replace(P, triple)
        detail = DETAIL.replace(OLD, old)
        self.assertEqual(self.check(old=old, new=new, detail=detail), 'current-cross-problem-findings')
        for replacement in (P + ' ' + q, q + ' ' + P + ' ' + P, triple + ' ' + q):
            with self.assertRaises(ValueError):
                self.check(old=old, new=new.replace(triple, replacement), detail=detail)

    def test_cross_problem_and_proof_links(self):
        for token in ('[Companion](../problems/other/sims/data.py)',
                      '[Alternative proof](../problems/p/im-results/alternative.md)'):
            old = OLD.replace(EXTRA, EXTRA + ' ' + token)
            with self.assertRaises(ValueError):
                self.check(old=old, detail=DETAIL.replace(OLD, old))
            self.assertEqual(self.check(old=old, new=NEW.replace(CAT, token + ' ' + CAT),
                                        detail=DETAIL.replace(OLD, old)), 'current-cross-problem-findings')

    def test_visibility_and_owning_heading(self):
        for opening, closing in [('<!--\n', '-->\n'), ('~~~md\n', '~~~\n')]:
            lines = [H, opening, OLD, closing]
            with self.assertRaises(ValueError):
                validate_root_record(lines, 2, OLD, NEW, DETAIL, 'entry-root-p')
            lines = [H, opening, '## What has been achieved\n', closing, OLD]
            self.assertEqual(validate_root_record(lines, 4, OLD, NEW, DETAIL, 'entry-root-p'),
                             'current-cross-problem-findings')
        with self.assertRaises(ValueError):
            validate_root_record([H, H, OLD], 2, OLD, NEW, DETAIL, 'entry-root-p')
        # A fenced literal comment opener must not hide a subsequent real record.
        lines = [H, '~~~\n', '<!--\n', '~~~\n', OLD]
        self.assertEqual(visible_lines(lines), [True, False, False, False, True])
        # Fences inside comments must not consume the remainder of the document.
        lines = [H, '<!--\n', '~~~\n', '-->\n', OLD]
        self.assertEqual(visible_lines(lines), [True, False, False, False, True])

    def test_exact_heading_and_leading_backlink(self):
        marker = '- <a name="entry-stable"></a> '
        old, new = marker + OLD[2:], marker + NEW[2:]
        detail = DETAIL.replace('current-cross-problem-findings', 'entry-stable')
        with self.assertRaises(ValueError):
            validate_root_record(['## What has been achieved\n', old], 1, old, new,
                                 detail, 'entry-root-p', H.rstrip())
        self.assertEqual(validate_root_record([H, old], 1, old, new, detail,
                                              'entry-root-p', H.rstrip()), 'entry-stable')
        malformed = DETAIL.replace('[Return]', '[Wrong](README.md#other).\n[Return]')
        with self.assertRaises(ValueError):
            self.check(detail=malformed)

if __name__ == '__main__': unittest.main()
