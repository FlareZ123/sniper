#!/usr/bin/env python3
"""P2548: compressed independent projective-orbit certificate."""
from math import isqrt, factorial
from collections import Counter
p,q,m=3571,17,210
assert p-1==q*m and all(p%d for d in range(2,isqrt(p)+1))
logs={pow(2,k,p):k%m for k in range(p-1)}
assert len(logs)==p-1 and logs[p-1]==m//2
roots=[r for r in range(p) if (r*r-r-1)%p==0]
assert roots==[1104,2468]
assert sorted(logs[r] for r in roots)==[0,m//2]
assert pow(roots[0],17,p)==1 and pow(roots[1],34,p)==1
# The slope permutation has precisely two fixed points and 105 34-cycles.
# Traverse each once, accumulating the quotient log-coordinate offset.
next_t=lambda t: 1 if t==p else p if t==0 else (1+pow(t,-1,p))%p
seen=set(); bases=[]; pure=[]; slopes=Counter()
for start in range(p+1):
    if start in seen: continue
    t=start; c=0; mask=0; size=0; good=True
    while t not in seen:
        seen.add(t); size+=1
        if t==p or mask>>c&1: good=False
        mask |= 1<<c
        if t not in (0,p): c=(c+logs[t])%m
        t=next_t(t)
    assert t==start
    slopes[size]+=1
    if size==1:
        assert good and c in (0,m//2)
        pure.append(c)
    else:
        assert size==34 and c==0
        if good: bases.append(mask)
assert slopes=={1:2,34:105} and sorted(pure)==[0,m//2]
full=(1<<m)-1
rotate=lambda b,k: ((b<<k)|(b>>(m-k)))&full
mixed=[rotate(b,k) for b in bases for k in range(m)]
assert len(set(mixed))==len(mixed)
# Normalize the first selected cycle by rotating its unique shift to zero.
# A k-set is counted k times when the distinguished member can be chosen;
# normalized ordered choices for the other members are unnecessary.
lo=(1<<(m//2))-1
weight=lambda b: 1<<(m//2-((b&lo)|(b>>(m//2))).bit_count())
counts=[1,0,0,0]; sums=[weight(0),0,0,0]
for a in bases:
    counts[1]+=1; sums[1]+=weight(a)
    neighbors=[b for b in mixed if not a&b]
    counts[2]+=len(neighbors); sums[2]+=sum(weight(a|b) for b in neighbors)
    for i,b in enumerate(neighbors):
        for j in range(i):
            c=neighbors[j]
            if b&c: continue
            counts[3]+=1; sums[3]+=weight(a|b|c)
            assert all((b|c)&d for d in neighbors), 'four disjoint mixed masks'
for k in range(1,4):
    counts[k]*=m; sums[k]*=m
    assert counts[k]%k==sums[k]%k==0
    counts[k]//=k; sums[k]//=k
print('slopes',dict(slopes),'admissible bases',len(bases),'mixed masks',len(mixed))
print('counts',counts,'weights',sums,'residues',[x%q for x in sums])
print('fixed count',sum(sums),'mod 17',sum(sums)%q)
assert sum(sums)%q not in {pow(2,k,q) for k in range(q-1)}
