"""Exact residue coverage of Moore/arc criteria; no claim of nonexistence."""
from itertools import combinations, permutations
from math import isqrt

def prime(p):
    return p >= 2 and all(p%d for d in range(2,isqrt(p)+1))

def subgroup(x,p):
    h={1}; y=x%p
    while y not in h:
        h.add(y); y=y*x%p
    return h

def census(p):
    H={x:subgroup(x,p) for x in range(1,p)}
    inv={x:pow(x,-1,p) for x in range(1,p)}
    counts=[0]*8; missing=[]
    for b,c in combinations(range(2,p),2):
        mask=0
        for a,b1,c1 in permutations((1,b,c)):
            delta=(b1-a)%p; eta=(c1-a)*inv[delta]%p
            d=-a*inv[delta]%p
            if d in H[eta]: mask|=1
            if eta==2 or (1+(eta-2)*d)%p in H[(eta-1)%p]: mask|=2
            # Characteristic-two maximal arc: D=(h-1)q+h mod p.
            if eta in H[2] and (d-eta)*inv[(eta-1)%p]%p in H[2]: mask|=4
        counts[mask]+=1
        if not mask: missing.append((1,b,c))
    return counts,missing

if __name__=='__main__':
    for p in range(5,200):
        if not prime(p): continue
        counts,missing=census(p)
        assert sum(counts)==(p-2)*(p-3)//2
        if prime((p-1)//2): assert not missing, (p,missing[:5])
        print(p, 'total',sum(counts),'affine',sum(counts[i] for i in range(8) if i&1),'projective',sum(counts[i] for i in range(8) if i&2),'arc',sum(counts[i] for i in range(8) if i&4),'uncovered',counts[0], 'example',missing[:1])
