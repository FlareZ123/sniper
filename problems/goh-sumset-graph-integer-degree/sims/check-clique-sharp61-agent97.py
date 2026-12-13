#!/usr/bin/env python3
"""Verify complete row ledger and direct witness semantics/equality orbits."""
from collections import Counter
from fractions import Fraction
import sys
p=61
rows=[(b,c,s) for b in range(1,p) for c in range(1,p-b+1)
      if b+2*c<=32 for s in range(2*b+c-1,p-2*c+2)
      if 7*b*(2*c-1)>=38*s]
assert len(rows)==149 and min(c for b,c,s in rows)>=3
def bits(u):
    assert 0<=u<1<<p
    return tuple(i for i in range(p) if u>>i&1)
def canonical(B,C):
    return min((tuple(sorted((b-a)*d%p for b in B)),
                tuple(sorted((c-a)*d%p for c in C)))
               for a in range(p) for d in range(1,p))
tot=Counter(); seen=set(); classes=Counter()
last_wits=[]; witcounts=Counter()
for line in open(sys.argv[1]):
    v=line.split()
    if not v: continue
    if v[0]=="WIT":
        B,C,S=map(lambda x:bits(int(x)),v[1:])
        assert not set(B)&set(C)
        assert {(b+x)%p for b in B for x in B+C}==set(S)
        assert not {(x+y)%p for x in C for y in C}&set(S)
        assert Fraction(len(B)*(2*len(C)-1),len(S))==Fraction(38,7)
        classes[canonical(B,C)]+=1
        last_wits.append((len(B),len(C),len(S)))
    else:
        assert v[0]=="ROW" and len(v)==13, v
        k,b,c,s=map(int,v[1:5]); mode=v[5]
        assert (b,c,s)==rows[k] and mode in ("AP3","APFREE")
        assert (k,mode) not in seen; seen.add((k,mode))
        vals=list(map(int,v[6:]))
        assert vals[-1]==len(last_wits)
        assert all(w==(b,c,s) for w in last_wits)
        last_wits.clear()
        for key,x in zip(("cnodes","ccap","pool","Cleaf","Bnode","color","hits"),vals):
            tot[key]+=x
assert not last_wits and len(seen)==2*len(rows)
assert tot==Counter(cnodes=94098587,ccap=18638030,pool=82997319,
                   Cleaf=865267,Bnode=2541985,color=895159,hits=40),tot
assert classes==Counter({(tuple(range(12)),tuple(range(21,31))):40}),classes
print("PASS: 149 rows, 298 shards, all 40 witnesses one equality orbit; totals",tot)
