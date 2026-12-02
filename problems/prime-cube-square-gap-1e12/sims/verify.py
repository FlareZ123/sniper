#!/usr/bin/env python3
from pathlib import Path
from math import gcd,isqrt
import sys
f=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name("replay.txt")
rows=[x.split() for x in f.read_text().splitlines() if x.strip()]
hits=[tuple(map(int,x[1:])) for x in rows if x[0]=="HIT"]
summ=[tuple(map(int,x[1:])) for x in rows if x[0]=="SUMMARY"]
assert len(summ)==11 and summ[0][0]==10**6 and summ[-1][1]==10**12
assert all(x[1]+1==y[0] for x,y in zip(summ,summ[1:]))
W=510510
from bisect import bisect_right
off=[x for x in range(1,W) if gcd(x,W)==1]
assert len(off)==92160
def count(n):return n//W*len(off)+bisect_right(off,n%W)
for L,R,c,t,f,s,h in summ:
    assert c==count(R)-count(L-1)
    assert t==(R//W-L//W+1)*len(off)
    assert s==count(isqrt(R))-count(isqrt(L-1))
assert sum(r[2] for r in summ)==180525176473
assert sum(r[4] for r in summ)==266654
assert sum(r[5] for r in summ)==180345
assert sum(r[6] for r in summ)==len(hits)==11
factors={1491949:('p',41),1646719:('q',2),2341139:('p',337),2533819:('p',181),3371167:('p',79),4458871:('p',71),9536129:('p',241),15175973:('q',2),28187351:('p',23),103289609:('q',2)}
win=[]
for p,q,side,g,pp,pq in hits:
    assert q*q-p*p*p==side*g and 0<g<=49600
    if p in factors:
        which,d=factors[p]; v=p if which=='p' else q
        assert 1<d<v and v%d==0
    else:
        assert all(p%d for d in range(2,isqrt(p)+1))
        assert all(q%d for d in range(2,isqrt(q)+1))
        win.append((p,q,g))
assert win==[(1587809,2000771023,49600)]
print("coverage arithmetic, exact-square census, all nonzero candidates, factors and incumbent primality verified")
