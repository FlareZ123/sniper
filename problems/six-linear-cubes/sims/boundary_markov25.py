#!/usr/bin/env python3
"""Exhaustive exact coefficient census of the F_3 boundary system.
All coefficient polynomials are of degree at most two. The constant term
of A is one. Permute p,q,w freely; the R coordinates permute with them.
No sampling, and no search over characteristic-zero coefficient heights.
"""
from itertools import product, combinations_with_replacement
from collections import Counter, defaultdict

def trim(p):
    p=list(p)
    while p and not p[-1]: p.pop()
    return tuple(p)

def add(*ps):
    out=[0]*max(map(len,ps),default=0)
    for p in ps:
        for i,x in enumerate(p): out[i]=(out[i]+x)%3
    return trim(out)

def mul(p,q):
    if not p or not q: return ()
    out=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): out[i+j]=(out[i+j]+x*y)%3
    return trim(out)

def scale(p,c):return trim((c*x)%3 for x in p)
def shift(p):return (0,)+p if p else ()

def main():
    pols=sorted(set(trim(x) for x in product(range(3),repeat=3)))
    As=[trim((1,a,b)) for a,b in product(range(3),repeat=2)]
    markov=Counter(); full=Counter(); survivors=defaultdict(list)
    checked=0
    for p,q,w in combinations_with_replacement(pols,3):
        N=add(mul(p,p),mul(q,q),mul(w,w)); P=mul(mul(p,q),w)
        for A in As:
            checked+=1
            if add(mul(A,N),shift(P)):continue
            markov[A]+=1
            if p or q or w:survivors[A].append((p,q,w))
            lin=[add(mul(A,p),scale(shift(mul(q,w)),-1)),
                 add(mul(A,q),scale(shift(mul(p,w)),-1)),
                 add(mul(A,w),scale(shift(mul(p,q)),-1))]
            for R in product(range(3),repeat=3):
                if not add(N,*(scale(v,r) for v,r in zip(lin,R))):
                    full[A]+=1
                    assert not (p or q or w), (A,p,q,w,R)
    print(f"sorted polynomial triples: {checked//9}; A-triple boxes: {checked}")
    for A in As:print(f"A={A}: Markov triples={markov[A]}, nonzero={len(survivors[A])}, full quadruple+R={full[A]}")
    assert sum(full.values())==9*27
    print("PASS: only p=q=w=0 for every A and R")
if __name__=='__main__':main()
