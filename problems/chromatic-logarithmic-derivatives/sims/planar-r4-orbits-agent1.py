#!/usr/bin/env python3
"""Independent Burnside count of valid weighted K5-e duals (not a sign check)."""
from collections import Counter
from itertools import permutations, product, combinations
from fractions import Fraction
import sys
E=list(combinations(range(5),2))[:-1]
CUTS=[{i} for i in range(5)]+[set(x) for x in combinations(range(5),2)]
CMASK=[tuple(i for i,(u,v) in enumerate(E) if (u in s)!=(v in s)) for s in CUTS]

def cycles(p):
    seen=set(); out=[]
    for i in range(len(p)):
        if i not in seen:
            j=i; c=[]
            while j not in seen:
                seen.add(j); c.append(j);j=p[j]
            out.append(c)
    return out

def actions():
    for a in permutations(range(3)):
        for b in [(3,4),(4,3)]:
            p=a+b
            yield [E.index(tuple(sorted((p[u],p[v])))) for u,v in E]

def fixed_hist(p,maxm):
    cs=cycles(p);lens=tuple(map(len,cs)); owner={i:j for j,c in enumerate(cs) for i in c}
    cut_counts=[Counter(owner[i] for i in cut) for cut in CMASK]
    # Capped weights 0,1,2,3 classify all cut constraints. A cap of 3
    # allows arbitrary nonnegative increments on that coordinate's cycle.
    hist=Counter()
    for caps in product(range(4),repeat=len(cs)):
        if all(sum(caps[j]*k for j,k in cnt.items())>=3 for cnt in cut_counts):
            base=sum(x*l for x,l in zip(caps,lens))
            high=tuple(sorted(l for x,l in zip(caps,lens) if x==3))
            if base<=maxm: hist[base,high]+=1
    ans=[0]*(maxm+1);cache={}
    for (base,high),mult in hist.items():
        if high not in cache:
            a=[1]+[0]*maxm
            for l in high:
                for t in range(l,maxm+1): a[t]+=a[t-l]
            cache[high]=a
        for i,v in enumerate(cache[high][:maxm-base+1]):ans[base+i]+=mult*v
    return ans

def orbit_counts(maxm=59):
    sums=[0]*(maxm+1)
    for p in actions():
        fixed=fixed_hist(p,maxm)
        for i,x in enumerate(fixed):sums[i]+=x
    assert all(x%12==0 for x in sums)
    return [x//12 for x in sums]
if __name__=='__main__':
    maxm=int(sys.argv[1]) if len(sys.argv)>1 else 59
    counts=orbit_counts(maxm)
    print('M,orbits')
    for m,c in enumerate(counts):print(f'{m},{c}')
    print('total',sum(counts),file=sys.stderr)
