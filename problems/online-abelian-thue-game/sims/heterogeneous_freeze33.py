#!/usr/bin/env python3
"""Independent literal verification of the heterogeneous frozen-run theorem.
Colors are nonnegative integers. Palettes are bitmasks, one per run.
No symmetry reduction, known horizon shortcut, or optimized game solver.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from random import Random

@lru_cache(None)
def safe(w):
    return all(Counter(w[s:s+k]) != Counter(w[s+k:s+2*k])
               for k in range(1,len(w)//2+1)
               for s in range(len(w)-2*k+1))

def frozen_square(w,F):
    for k in range(1,len(w)//2+1):
        for s in range(len(w)-2*k+1):
            u,v=w[s:s+k],w[s+k:s+2*k]
            if any(F>>x&1 for x in u) and Counter(u)==Counter(v): return True
    return False

def runs(w,F):
    rr=[[]]; rg=[0]
    for x in w:
        if F>>x&1: rr.append([])
        else: rr[-1].append(x)
        rg.append(len(rr)-1)
    return tuple(tuple(r) for r in rr),tuple(rg)

def colors(P): return tuple(x for x in range(P.bit_length()) if P>>x&1)

def margin(w,F,P):
    """Minimum feasible old-cut repair, or None if no feasible cut."""
    rr,rg=runs(w,F)
    assert len(rr)==len(P) and all(not(p&F) for p in P)
    best=None
    for s,m,e in combinations(range(len(w)+1),3):
        u,v=Counter(w[s:m]),Counter(w[m:e])
        if not any(F>>x&1 for x in u): continue
        if any(u[x]!=v[x] for x in (u.keys()|v.keys()) if F>>x&1): continue
        L=R=0
        for i in range(rg[s],rg[m]+1): L|=P[i]
        for i in range(rg[m],rg[e]+1): R|=P[i]
        if any((u[x]<v[x] and not(L>>x&1)) or (v[x]<u[x] and not(R>>x&1))
               for x in u.keys()|v.keys()): continue
        d=sum(abs(u[x]-v[x]) for x in u.keys()|v.keys())
        if best is None or d<best: best=d
    return best

def replies(w,F,P):
    _,rg=runs(w,F)
    return [[w[:g]+(x,)+w[g:] for x in colors(P[r])] for g,r in enumerate(rg)]

@lru_cache(None)
def reachable(w,F,P,h):
    """Arbitrary insertions, including unsafe intermediate states."""
    if frozen_square(w,F): return True
    return bool(h and any(reachable(v,F,P,h-1) for row in replies(w,F,P) for v in row))

@lru_cache(None)
def survive(w,F,P,h):
    if not safe(w): return False
    if not h: return True
    return all(any(survive(v,F,P,h-1) for v in row) for row in replies(w,F,P))

def local(w,P,h): return survive(w,0,(P,),h)

def uniform_cover(w,q,h):
    A=(1<<q)-1; out=0
    for F in range(1,A):
        rr,rg=runs(w,F); P=A^F
        d=margin(w,F,(P,)*len(rr))
        if d is not None and d<=h: continue
        if all(local(r,P,h-1) for r in rr):
            for g,i in enumerate(rg):
                if local(rr[i],P,h): out|=1<<g
    return out

def check_certificate(w,q,h,g,F,P):
    rr,rg=runs(w,F)
    assert len(P)==len(rr) and all(not(p&F) and p<1<<q for p in P)
    assert not reachable(w,F,P,h), (w,F,P,h)
    for i,r in enumerate(rr):
        assert local(r,P[i],h if i==rg[g] else h-1), (w,g,F,P,i)
    assert any(survive(v,F,P,h-1) for v in replies(w,F,P)[g])

def strict_examples():
    a=(0,1,0,2,3,1,3,4,2)
    cert_a={
        0:(3,(24,8,8,28,28)), 1:(3,(8,24,8,28,28)),
        2:(3,(8,8,24,28,28)), 3:(3,(8,8,8,28,28)),
        4:(3,(8,8,8,28,28)), 5:(3,(8,8,8,28,28)),
        6:(6,(9,9,9,25,1)), 7:(6,(9,9,9,25,1)),
        8:(22,(9,9,9,9,9,1)),9:(22,(9,9,9,9,1,9))}
    b=(0,1,2,0,1,3,4,5,0,2,0,4,2)
    cert_b={
        0:(21,(42,42,10,42,42,10,10,10,10,10)),
        1:(21,(10,42,10,42,42,10,10,10,10,10)),
        2:(21,(10,42,10,42,42,10,10,10,10,10)),
        3:(21,(10,42,42,42,42,10,10,10,10,10)),
        4:(20,(11,43,35,11,3,3)),5:(20,(11,43,35,11,3,3)),
        6:(20,(11,43,35,11,3,3)),
        7:(21,(10,42,10,42,42,10,10,10,10,10))}
    cert_b.update({g:(32,(31,31)) for g in range(8,14)})
    for w,q,h,cert,expected in ((a,5,2,cert_a,0b1100000000),
                                (b,6,3,cert_b,0b11111100111111)):
        assert safe(w)
        uniform=uniform_cover(w,q,h)
        assert uniform==expected, (w,bin(uniform))
        for g in range(len(w)+1): check_certificate(w,q,h,g,*cert[g])
        assert local(w,(1<<q)-1,h)
        print(f'STRICT q={q} h={h} word={"".join(map(str,w))}: '
              f'uniform misses {[g for g in range(len(w)+1) if not(uniform>>g&1)]}; '
              'heterogeneous cover all gaps',flush=True)

def verify():
    rng=Random(3306464)
    cases=decomp=gap_cases=strict=0
    # Exhaustive short q=2,3 instances; for q=4 cap palette enumeration
    # with a deterministic sample, including empty and non-supporting palettes.
    for q,nmax in ((2,4),(3,3),(4,4)):
        A=(1<<q)-1
        for n in range(nmax+1):
            for w in product(range(q),repeat=n):
                if not safe(w): continue
                for F in range(1,A+1):
                    rr,rg=runs(w,F)
                    ps=[p for p in range(1<<q) if not(p&F)]
                    if q<4: vectors=product(ps,repeat=len(rr))
                    else: vectors=[tuple(rng.choice(ps) for _ in rr) for _ in range(4)]
                    for P in vectors:
                        d=margin(w,F,P)
                        u=margin(w,F,(A^F,)*len(rr))
                        for h in range(3):
                            hazard=d is not None and d<=h
                            assert reachable(w,F,P,h)==hazard, (w,F,P,d,h)
                            cases+=1
                            if hazard: continue
                            if u is not None and u<=h: strict+=1
                            assert survive(w,F,P,h)==all(local(r,p,h) for r,p in zip(rr,P))
                            decomp+=1
                            if h and all(local(r,p,h-1) for r,p in zip(rr,P)):
                                for g,i in enumerate(rg):
                                    if local(rr[i],P[i],h):
                                        assert any(survive(v,F,P,h-1) for v in replies(w,F,P)[g])
                                        gap_cases+=1
        reachable.cache_clear();survive.cache_clear();safe.cache_clear()
    print(f'PASS {cases} exact masked reachability, {decomp} decomposition, '
          f'{gap_cases} gap-certificate checks, {strict} strictly improved margins',flush=True)
    strict_examples()

if __name__=='__main__': verify()
