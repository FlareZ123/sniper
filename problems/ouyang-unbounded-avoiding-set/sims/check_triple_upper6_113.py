#!/usr/bin/env python3
"""Literal existing-witness upper bound on the universal sole-triple factor."""
import json
from pathlib import Path
w=json.loads(Path(__file__).with_name('triple_overlap_upper6_witness113.json').read_text())
N=w['N']; A=set(w['A']);D=set(w['D']);S=set(w['S'])
assert N==33 and len(S)==4 and len(A)+len(D)-N==w['delta']==1
assert all(sum((a-s)%N in D for s in S)<=1 for a in A)
assert all(sum((d+s)%N in A for s in S)<=1 for d in D)
counts={str(s):sum((a-s)%N in D for a in A) for s in S}
assert counts==w['r']
a,b,c,d=(w['sole_triple_relation'][k] for k in ('a','b','c','d'))
assert len({a,b,c,d})==4 and {a,b,c,d}<=S
assert (3*a+b-2*c-2*d)%N==0 and counts[str(a)]==6
print('PASS: existing C33 witness; delta=1; sole-triple anchor has six representations')
