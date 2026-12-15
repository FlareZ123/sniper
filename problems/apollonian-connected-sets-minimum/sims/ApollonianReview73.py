#!/usr/bin/env python3
"""Independent exact scalar corner audit using graph path-gap signatures.
No author code or recurrence used to generate the finite path counts.
For all-order transfer see independent-review-agent73.md.
"""
from itertools import combinations, permutations, product
from functools import lru_cache
from math import prod

Q = frozenset(range(3))
S = tuple(frozenset(c) for k in range(1,4) for c in combinations(Q,k))
EMPTY = frozenset()
SUBSETS = (EMPTY,) + S
ORIENT = tuple(permutations(range(3)))
# Construct upper closures of all collections of nonempty subsets.
UPS = tuple(sorted({tuple(i for i,s in enumerate(S) if any(S[j] <= s for j in c))
                    for k in range(1,8) for c in combinations(range(7),k)}))
assert len(UPS)==18
FULL=tuple(range(7))

@lru_cache(None)
def direct(m):
    """Count actual connected subsets of P_(m+3)^3 with fixed root subset."""
    out = {s:0 for s in S}
    for mask in range(1 << (m+3)):
        roots = frozenset(i for i in Q if (mask >> i)&1)
        if not roots: continue
        seq = [i for i in range(m+3) if (mask >> i)&1]
        if all(y-x<=3 for x,y in zip(seq,seq[1:])):
            out[roots]+=1
    out[EMPTY]=1
    return out

@lru_cache(None)
def signature(m,p):
    return {s:direct(m)[frozenset(p[i] for i in s)] for s in SUBSETS}

CHILD = tuple(tuple(i for i in sorted(Q) if i!=d)+(3,) for d in range(3))

def glued(branches, tetra):
    if not tetra:
        return tuple(prod(b[s] for b in branches) for s in S)
    def contribution(selected):
        return prod(b[frozenset(i for i,v in enumerate(face) if v in selected)]
                    for b,face in zip(branches,CHILD))
    return tuple(contribution(s)+contribution(s|{3}) for s in S)

# Difference operators by independent signed-subcube sum, not in-place axes.
def signed_terms(point):
    return [(tuple(a for a,sign in term),prod(sign for a,sign in term))
            for term in product(*[[(q,1)] if q==0 else [(q,1),(q-1,-1)] for q in point])]


def audit(k,tetra):
    count=checks=0
    strict=None
    for codes in product(range(7),repeat=k):
        active = [i for i,c in enumerate(codes) if c]
        pts = tuple(product(range(4),repeat=len(active)))
        raw={}
        for p in pts:
            m=[0]*k
            for i,q in zip(active,p):m[i]=q+1
            out=glued([signature(n,ORIENT[max(0,c-1)]) for n,c in zip(m,codes)],tetra)
            n=sum(m)+int(tetra)
            raw[p]=(out,tuple(tuple(signature(n,pi)[s] for s in S) for pi in ORIENT))
        base=(0,)*len(active)
        o,bs=raw[base]
        gap=sum(o)-sum(bs[0])
        if len(active)>=2:
            assert gap>0,(codes,gap)
            strict=gap if strict is None else min(strict,gap)
        # For each corner produce the seven-entry gap before summing upper sets.
        valid=set(range(6))
        for p in pts:
            terms=signed_terms(p)
            for w in tuple(valid):
                g=[sum(sgn*(raw[q][0][i]-raw[q][1][w][i]) for q,sgn in terms) for i in range(7)]
                if any(sum(g[i] for i in u)<0 for u in UPS):valid.remove(w)
            assert valid,(codes,p)
        count+=1
        checks+=len(pts)*len(UPS)
    return count,checks,strict

if __name__=='__main__':
    # Direct graph counts also reconstruct the recurrence, including small orders.
    abc=[tuple(direct(m)[frozenset({i})] for i in range(3)) for m in range(14)]
    assert abc[0]==(1,1,1)
    assert all(abc[m+1]==(1+c,a+c,b+c) for m,(a,b,c) in enumerate(abc[:-1]))
    for m in range(14):
        assert all(direct(m)[s]==abc[m][max(s)] for s in S)
    print('parallel',audit(2,False))
    print('tetra',audit(3,True))
    print('Independent direct-graph scalar corner certificate PASS')
