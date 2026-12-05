import unittest
from root_compaction_guard import validate_root_record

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
NEW = TITLE + 'Exact theorem; B pending. ' + PROOF + ' ' + P + ' ' + REVIEW + ' ' + CAT + ' [Full](catalog-details-20261204-test.md#entry-root-p).\n'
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
        for token in (PROOF, REVIEW, CAT, P):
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

if __name__ == '__main__': unittest.main()
