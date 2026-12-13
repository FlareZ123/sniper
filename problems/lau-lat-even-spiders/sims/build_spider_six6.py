#!/usr/bin/env python3
"""Expand the fixed edge-label certificates into the exact audited Lean file."""
from pathlib import Path
import sys
base = Path(__file__).resolve().parent
alphabet = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_'
core = (base / 'SpiderSix6Core.lean').read_text()
assert core.endswith('end SpiderSix6\n')
out = core[:-len('end SpiderSix6\n')]
ks = []
for line in (base / 'SpiderSix6Edges.txt').read_text().splitlines():
    k, H, O, h, code = line.split()
    k,H,O,h=map(int,(k,H,O,h)); ks.append(k)
    assert len(code)==12*k
    es=[64*alphabet.index(code[i])+alphabet.index(code[i+1]) for i in range(0,len(code),2)]
    rows=[]
    for i in range(k):
        a,b,c,d,e,f=es[6*i:6*i+6]
        rows.append([a,b,c,d,e,f,O-a-b,H-b-c,O-c-d,H-d-e,O-e-f,H-f])
    assert H != O and h+sum(r[0] for r in rows)==H
    assert sorted([h]+[x for r in rows for x in r])==list(range(1,12*k+2))
    assert all(r[j]+r[j+6]+(r[j+1] if j<5 else 0)==(O if j%2==0 else H) for r in rows for j in range(6))
    out += f'theorem witness_{k} : ∃ h H O ls, Two {k} h H O ls := by\n  refine ⟨{h}, {H}, {O}, [\n'
    out += ',\n'.join('    ⟨'+', '.join(map(str,r))+'⟩' for r in rows)
    out += '\n  ], ?_⟩\n  apply intro_two <;> first | rfl | decide\n\n'
assert ks==list(range(3,39))
out+='theorem exact_two (k : Nat) (hk : 3 ≤ k) : (∃ h H O ls, Two k h H O ls) ↔ k ≤ 38 := by\n  constructor\n  · rintro ⟨h,H,O,ls,ht⟩\n    by_cases hn : k ≤ 38\n    · exact hn\n    · exact False.elim (no_two k h H O ls (by omega) ht)\n  · intro hk2\n'
out+='    have cases : '+' ∨ '.join(f'k = {k}' for k in ks)+' := by omega\n'
out+='    rcases cases with '+' | '.join('rfl' for _ in ks)+'\n'
for k in ks: out+=f'    · exact witness_{k}\n'
out+='\n#print axioms cutoff_poly\n#print axioms no_two\n#print axioms exact_two\nend SpiderSix6\n'
Path(sys.argv[1] if len(sys.argv)>1 else 'SpiderSix6.lean').write_text(out)
