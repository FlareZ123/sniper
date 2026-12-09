import unittest
from scripts.root_compaction_guard import (
    validate_root_record, validate_root_anchor_transition, root_record_heading,
)

H = '### Exact heading'
P = 'a' * 40
Q = 'B' * 40
L = '[Proof](../problems/p/im-results/p.md)'
R = '[Review](../problems/p/im-results/review.md)'
MARK = '<a name="entry-root-owner-p"></a>'
DETAIL = 'entry-root-p'
REF = '[Full mathematical account and evidence](catalog-details-20261207-fixture.md#entry-root-p).'
INV = ' Direct evidence and exact pins (full original associations in linked account): '
TICK = chr(96)
A = L + ' (exact blob ' + TICK + P + TICK + ')'
B = 'Other original hash: ' + TICK + Q + TICK
OLD = '**Statement:** ' + A + ' detailed proof ' * 60 + R + ' separate hash ' + Q + '.\n'
NEW = MARK + ' **Statement:** concise claim.' + INV + A + '; ' + R + '; ' + B + '. ' + REF + '\n'
SHARD = '<a name="entry-root-p"></a>\n\n### Exact heading\n\n[Return to owning root record](README.md#entry-root-owner-p).\n\n' + OLD + '\n'


class HeadingGuard(unittest.TestCase):
    def check(self, lines=None, old=OLD, new=NEW, shard=SHARD, heading=H):
        if lines is None:
            lines = [H + '\n', '\n', old, '\n']
        return validate_root_record(lines, lines.index(old), old, new, shard, DETAIL, heading)

    def test_isolated_and_later(self):
        self.assertEqual(self.check(), 'entry-root-owner-p')
        for sibling in ('Earlier statement.\n', '- Earlier bullet.\n', '<a name="entry-root-owner-other"></a> Earlier.\n'):
            self.assertEqual(self.check([H+'\n', '\n', sibling, '\n', OLD, '\n']), 'entry-root-owner-p')
        self.assertEqual(self.check(old='- '+OLD, new='- '+NEW, shard=SHARD.replace(OLD, '- '+OLD)), 'entry-root-owner-p')
        self.assertEqual(root_record_heading([H+'\n', '\n', OLD], 2, heading_owned=True), H)

    def test_reject_unsafe_scope(self):
        for middle in (['| table |\n','\n'], ['first line\n','continuation\n','\n'],
                       ['<!--\n','hidden\n','-->\n','\n'], ['~~~\n','fenced\n','~~~\n','\n'],
                       ['[label]: url\n','\n'], ['<div>\n','\n']):
            with self.subTest(middle=middle), self.assertRaises(ValueError):
                self.check([H+'\n','\n']+middle+[OLD,'\n'])
        for lines in ([H+'\n', OLD], [H+'\n','\n',OLD,'next line\n'],
                      [H+'\n','\n',OLD,'\n',H+'\n'],
                      [H+'\n','\n',OLD,'\n',MARK+'\n']):
            with self.assertRaises(ValueError): self.check(lines)
        with self.assertRaises(ValueError): self.check(heading='### Different heading')

    def test_exact_evidence(self):
        for new in (NEW.replace(P, 'c'*40), NEW.replace(R, ''), NEW.replace('exact blob', 'reviewed blob'),
                    NEW.replace(A+'; '+R, L+'; '+R+' (exact blob '+TICK+P+TICK+')'),
                    NEW.replace('Statement:', 'Changed:'), NEW.replace(REF, REF.replace('#entry-root-p', '#entry-root-other'))):
            with self.subTest(new=new), self.assertRaises(ValueError): self.check(new=new)
        for shard in (SHARD.replace(OLD, OLD.replace('detailed proof', 'changed proof',1)),
                      SHARD.replace('README.md#entry-root-owner-p', 'README.md#entry-root-owner-other'), SHARD+MARK):
            with self.assertRaises(ValueError): self.check(shard=shard)

    def test_anchor_transition(self):
        existing = '<a id="entry-other:original"></a>\n'
        validate_root_anchor_transition(existing+OLD, existing+NEW, [(OLD, NEW)])
        for after in (NEW, existing.replace('id=', 'name=')+NEW, existing+NEW+MARK):
            with self.assertRaises(ValueError): validate_root_anchor_transition(existing+OLD, after, [(OLD, NEW)])
        with self.assertRaises(ValueError): validate_root_anchor_transition(OLD, NEW, [(OLD, NEW), (OLD, NEW)])


if __name__ == '__main__': unittest.main()
