#!/usr/bin/env python3
"""Independent exact tests for first-excess mark defects and line-group budget.

No dependency on the author's rank checker. GF(2) Koszul differential ranks,
then literal polynomial-module ranks over a prime field, then a parametric
path-power sharpness family for a circuit of lines. Finite tests, not proofs.
"""
from functools import lru_cache
from itertools import combinations_with_replacement, combinations, product
from math import comb
import random


def basis2(vs):
    out = []
    for v in vs:
        for b in out:
            if v >> (b.bit_length()-1) & 1:
                v ^= b
        if v:
            out.append(v)
    return out


def koszul(vs, dim=3):
    """Full squarefree multidegree, actual boundary columns in ambient blocks."""
    m = len(vs)
    masks = range(1 << m)
    bases = [basis2(vs[h] for h in range(m) if not (I >> h & 1)) for I in masks]
    dims = [0]*(m+1)
    diffs = [[] for _ in range(m+1)]
    for I, B in enumerate(bases):
        i = I.bit_count()
        dims[i] += len(B)
        if i:
            for v in B:
                diffs[i].append(sum(v << (dim*(I ^ (1 << h)))
                                    for h in range(m) if I >> h & 1))
    ranks = [len(basis2(cols)) for cols in diffs]+[0]
    hs = [dims[i]-ranks[i]-ranks[i+1] for i in range(m+1)]
    assert min(hs) >= 0
    r = len(basis2(vs))
    beta = (-1)**r * sum((-1)**(m-I.bit_count())*len(B) for I,B in enumerate(bases))
    assert hs == [beta if i == m-r else 0 for i in range(m+1)], (vs, dims, ranks, hs, beta)
    return tuple(hs)


def check_koszul():
    count = nonzero = 0
    for m in range(1,8):
        for vs in combinations_with_replacement(range(8),m):
            hs = koszul(vs)
            count += 1
            nonzero += any(hs)
    return count,nonzero


# Homogeneous polynomials represented by dicts of exponent tuples. Columns
# in V tensor R_D are eliminated by sparse modular row operations.
@lru_cache(None)
def monoms(d, D):
    if D < 0: return ()
    if d == 1: return ((D,),)
    return tuple((a,)+b for a in range(D+1) for b in monoms(d-1,D-a))


def pmul(f,g,p):
    h = {}
    for a,c in f.items():
        for b,e in g.items():
            k = tuple(x+y for x,y in zip(a,b))
            h[k] = (h.get(k,0)+c*e)%p
    return {k:v for k,v in h.items() if v}


def factors(d, zs, p):
    f = {(0,)*d:1}
    for z in zs:
        g = {tuple(int(i==h) for i in range(d)):pow(z,h,p) for h in range(d)}
        f = pmul(f,g,p)
    return f


def rankp(columns,p):
    B = {}
    for col in columns:
        v = {k:a%p for k,a in col.items() if a%p}
        while v:
            k = min(v); a = v[k]
            if k not in B:
                inv = pow(a,-1,p)
                B[k] = {x:y*inv%p for x,y in v.items()}
                break
            for x,y in B[k].items():
                b = (v.get(x,0)-a*y)%p
                if b: v[x] = b
                elif x in v: del v[x]
    return len(B)


def vec_rank(vs,p):
    return rankp((dict(enumerate(v)) for v in vs),p)


def intersection_dim(groups, p):
    # Independent finite-dimensional intersection via annihilator bases.
    # Solve kernels by enumerating the very small coefficient space only.
    r = len(groups[0][0])
    ann = []
    for V in groups:
        for w in product(range(p),repeat=r):
            if all(sum(a*b for a,b in zip(w,v))%p==0 for v in V): ann.append(w)
    return r-vec_rank(ann,p)


def module_rank(d,D,generators,p):
    def columns():
        for f,deg,V in generators:
            for exp in monoms(d,D-deg):
                for v in V:
                    yield {(axis,)+tuple(x+y for x,y in zip(a,exp)):c*b%p
                           for a,c in f.items() for axis,b in enumerate(v) if b}
    return rankp(columns(),p)


def check_module(d, olddeg, V, marks, p=13, mode='raw', maxD=None):
    m,t=len(V),len(marks)
    a=sum(olddeg); union=set().union(*marks); u=len(union); N=a+u
    assert N<=p and all(marks) and m<=d
    # Disjoint old factor lists, then new factors numbered after the old ones.
    old=[]; q=0
    for e,W in zip(olddeg,V):
        old.append((factors(d,range(q,q+e),p),e,W)); q+=e
    gs=[(factors(d,sorted(a+z for z in A),p),len(A)) for A in marks]
    marked=[(pmul(f,g,p),e+l,W) for f,e,W in old for g,l in gs]
    private=[A-set().union(*(marks[:i]+marks[i+1:])) for i,A in enumerate(marks)]
    c=intersection_dim(V,p) if mode=='raw' and m+t==d+2 else 0
    ideal=[]; coeff=0
    if mode=='raw':
        assert m+t<=d+2
        if m+t==d+2 and c and all(private):
            coeff=c
            if m>=2: ideal.extend((f,e,[(1,)]) for f,e,_ in old)
    elif mode=='circuit':
        assert m>=2 and t==d and vec_rank([W[0] for W in V],p)==m-1
        assert all(len(W)==1 for W in V)
        assert all(vec_rank([W[0] for h,W in enumerate(V) if h!=i],p)==m-1 for i in range(m))
        if all(private):
            coeff=1
            for i in range(m):
                f={(0,)*d:1}; e=0
                for h,(g,l,_) in enumerate(old):
                    if h!=i: f=pmul(f,g,p); e+=l
                ideal.append((f,e,[(1,)]))
    elif mode=='line-budget':
        assert all(len(W)==1 for W in V)
        assert m-vec_rank([W[0] for W in V],p)+t<=d
    else: raise ValueError(mode)
    if coeff:
        ideal.extend((factors(d,sorted(a+z for z in H),p),len(H),[(1,)]) for H in private)
    @lru_cache(None)
    def H(D): return module_rank(d,D,old,p)
    shifts=[]
    for B in range(1<<t):
        W=set().union(*(marks[i] for i in range(t) if B>>i&1))
        shifts.append(((-1)**B.bit_count(),len(W)))
    positive=0; checks=0
    for D in range((N-d+2 if maxD is None else maxD)+1):
        quotient=H(D)-module_rank(d,D,marked,p)
        alt=sum(sign*H(D-shift) for sign,shift in shifts)
        r=N-d-D
        defect=0
        if coeff and r>=0:
            defect=coeff*(len(monoms(d,r))-module_rank(d,r,ideal,p))
        assert quotient==alt+defect, (d,olddeg,V,marks,mode,D,quotient,alt,defect)
        checks+=1; positive+=defect>0
    return checks,positive


def module_cases():
    # Explicit cases plus small deterministic randomized overlaps and rank groups.
    L=[(1,0)]; M=[(0,1)]; E=[(1,0),(0,1)]
    cases=[(2,[2],[L],[{0,3},{1,3},{2}],13,'raw'),
           (2,[1,2],[E,E],[{0,2},{1,2}],13,'raw'),
           (2,[1,1],[L,M],[{0},{1}],13,'raw'),
           (2,[1,1],[L,L],[{0},{0,1}],13,'raw'),
           (3,[1,1,1],[L,E,L],[{0,1},{1,2}],13,'raw'),
           (3,[1,1,2],[L,M,[(1,1)]],[{0,3},{1,3},{2}],13,'circuit'),
           (3,[1,1,1],[L,M,[(1,1)]],[{0},{0,1},{2}],13,'circuit'),
           (3,[1,1,1],[L,M,[(1,1)]],[{0,2},{1,2}],13,'line-budget'),
           (4,[1,1,1,1], [[(1,0,0)],[(0,1,0)],[(0,0,1)],[(1,1,1)]],
                [{0},{1},{2}],13,'line-budget')]
    rng=random.Random(341205)
    # Ensure compact factor counts (all new labels consecutive) and independently
    # vary intersection, missing private factors, first excess and strict budget.
    for _ in range(26):
        d=rng.choice([2,3]); m=rng.randint(1,d); t=rng.choice([d+1-m,d+2-m])
        deg=[rng.randint(1,2) for _ in range(m)]
        V=[rng.choice([L,M,E,[(1,1)]]) for _ in range(m)]
        marks=[{i} for i in range(t)]
        for i in range(t):
            for x in range(t):
                if rng.randrange(4)==0: marks[i].add(x)
        if rng.randrange(2):
            for i in rng.sample(range(t),rng.randint(1,t)): marks[i].add(t)
        cases.append((d,deg,V,marks,13,'raw'))
    checks=positive=0
    for args in cases:
        a,b=check_module(*args);checks+=a;positive+=b
    return len(cases),checks,positive


def C(n,j): return comb(n,j) if n>=j>=0 else 0


def path_circuit_R(n,j,k,m):
    return m*C(n-k,j)-C(n-m*k,j)


def check_circuit_family():
    count=0
    for j in range(3,10):
      for m in range(2,j):
       for k in range(1,5):
        n=j+m*k+1
        S=[0]
        for h in range(j-1): S.append(S[-1]+(k+1 if h<m else 1))
        assert S[-1]<n
        x,y=next(combinations(set(range(n))-set(S),2))
        marks=[{S[0],x},{S[0],y}]+[{z} for z in S[1:]]
        assert len(marks)==j+1 and len(set().union(*marks))==j+2
        # All singleton marks forced, and both pair marks must be hit by S[0]
        # because only one free slot remains. Unique marked j-set is S.
        assert set.intersection(*marks[:2])=={S[0]}
        rho=min(m-1,sum(S[h+1]-S[h]>k for h in range(m)))
        alt=0
        for T in range(1<<len(marks)):
            u=len(set().union(*(marks[i] for i in range(len(marks)) if T>>i&1)))
            alt+=(-1)**T.bit_count()*path_circuit_R(n-u,j,k,m)
        assert (rho,alt)==(m-1,m-2), (j,m,k,n,rho,alt)
        count+=1
    return count


if __name__=='__main__':
    print('GF2 Koszul full squarefree degrees: arrangements=%d nonzero=%d'%check_koszul(),flush=True)
    print('Polynomial modules: cases=%d coefficients=%d positive_defects=%d'%module_cases(),flush=True)
    print('Circuit sharpness family: cases=%d'%check_circuit_family(),flush=True)
    print('PASS independent finite diagnostics (not an end-to-end homological proof)')
