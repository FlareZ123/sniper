#!/usr/bin/env python3
"""Independent gap-one low-cut profile enumeration, k=4..8.
Uses the exact pinned A109 conservative relative-cyclability predicates only.
The 12 residual profiles are excluded analytically by one separator edge.
No bound on graph order. No floating point arithmetic.
"""
from collections import Counter
from hashlib import sha1
from itertools import combinations_with_replacement
from pathlib import Path
import cut_profiles109 as old

PIN = '2a1f422443aac74a1a312c3a03fa86ce04df03a1'
data = Path(old.__file__).read_bytes()
assert sha1(f'blob {len(data)}\0'.encode() + data).hexdigest() == PIN

def lower_types(c, cap):
    # Clamping a true degree at cap either preserves the sum lower bound
    # or hits cap. Keep the private/nonprivate flag EXACT in R.
    ans = []
    for private in (True, False):
        rr = (1,) if private else range(2, cap+1)
        candidates = {(f,r) for r in rr for f in range(2,cap+1)
                      if f+r >= c+1 or max(f,r)==cap}
        ans.extend((f,r) for f,r in sorted(candidates)
                   if not any((g,s)!=(f,r) and g<=f and s<=r
                              for g,s in candidates))
    return sorted(ans)

def closed(k,a,g,ps):
    f,r = tuple(x for x,y in ps),tuple(y for x,y in ps)
    return old.cycles(f,1,a,g) or old.cycles(r,0,a,k-g) or old.route(f,r,a,g)

def residual_family(k):
    if k==6:
        return {(3,3,((3,1),)*6)}
    if k==7:
        return {(3,4,((3,1),)*3+((4,1),)*4)}
    if k==8:
        # Nine mixed profiles have >=2 nonprivate ports of each color.
        # The tenth is all private. All are excluded by the manuscript's
        # one-edge lemma, reducing to the no-tight-port theorem.
        def color(i): return ((3,2),)*(4-i)+((4,1),)*i
        return {(4,4,color(i)+color(j)) for i in range(3) for j in range(3)} | {
               (4,4,((4,1),)*8)}
    return set()

EXPECTED={4:32,5:196,6:383,7:2880,8:5666}
if __name__=='__main__':
    for k in range(4,9):
        n=0;bad=set();stats=Counter();cap=k//2+3
        for a in range(k//2+1):
            for g in range(k//2,(k+1)//2+1):
                for A in combinations_with_replacement(lower_types(a,cap),a):
                    for B in combinations_with_replacement(lower_types(k-a,cap),k-a):
                        n+=1;res=closed(k,a,g,A+B)
                        if res:stats[str(res)]+=1
                        else:bad.add((a,g,A+B))
        assert n==EXPECTED[k],(k,n)
        assert bad==residual_family(k),(k,bad)
        print(k,n,'closed',n-len(bad),'residual',len(bad),dict(stats))
    print('PASS: 12 residual lower profiles; analytic separator-edge lemma closes all.')
