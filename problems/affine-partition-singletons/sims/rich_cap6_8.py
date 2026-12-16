#!/usr/bin/env python3
"""Exact scalar and projective-plane checks for six-secant exclusion.
All rational points, lines, and smooth cubic plane embeddings over F_17.
No solver or probabilistic sampling. Algebraic coverage and rank bounds in proof.
"""
from collections import Counter
from itertools import product, combinations
from math import comb

P = 17
PG = ([(1,a,b) for a,b in product(range(P), repeat=2)]
      + [(0,1,a) for a in range(P)] + [(0,0,1)])
INC = [sum(1 << j for j,y in enumerate(PG)
           if sum(a*b for a,b in zip(x,y)) % P == 0) for x in PG]
ALL = (1 << len(PG))-1

def indices(b):
    while b:
        l = b & -b
        yield l.bit_length()-1
        b -= l

def union(points):
    m = 0
    for p in points: m |= INC[p]
    return m

def missing(C):
    return ALL ^ union(C)

def hvec(n, caps, full):
    out = []
    def go(a,left,drop):
        d=len(a)
        if not left:
            if sum(a[:full+1]) == comb(full+2,2): out.append(tuple(a))
            return
        for s in range(1,min(left,(a[-1] if drop else d+1))+1):
            if a and a[-1]==s and d-1>=s and s in caps:
                if s*d-comb(s,2)+n-sum(a)>caps[s]: continue
            go(a+[s],left-s,drop or s<d+1)
    go([],n,False)
    return out

def H(a,d): return sum(a[:d+1])

def hilbert():
    caps={1:6,2:16,3:22}
    B=hvec(31,caps,4);X=hvec(25,caps,3);Y=hvec(8,{1:6},1)
    assert tuple(map(len,(B,X,Y)))==(16,14,4)
    dX=(7,6,5,4,3);dY=(2,1,0)
    b=min(H(a,8) for a in B)
    x=[min(H(a,d) for a in X) for d in dX]
    y=[min(H(a,d) for a in Y) for d in dY]
    assert (b,x,y)==(30,[24,21,18,14,10],[5,3,1])
    assert b+sum(x)+sum(y)==126
    eq=[a for a in X if [H(a,d) for d in dX]==x]
    assert eq==[(1,2,3,4,4,4,3,3,1)]
    assert 3*(6+1)-comb(3,2)+25-21==22
    print('Hilbert survivors:',len(B),len(X),len(Y),'rank:',b,x,y,'unique X:',eq)

def models():
    seen=set();reps=0
    for a,b in product(range(P),repeat=2):
        if (4*a**3+27*b*b)%P==0 or (a,b) in seen: continue
        seen.update((a*u**4%P,b*u**6%P) for u in range(1,P));reps+=1
        E=[None]+[(x,y) for x,y in product(range(P),repeat=2) if (y*y-x**3-a*x-b)%P==0]
        if len(E)<22:continue
        for R in E:
            if R is None:
                C=tuple(i for i,(X,Z,W) in enumerate(PG) if (Z*Z*W-X**3-a*X*W*W-b*W**3)%P==0)
            else:
                x,y=R
                C=tuple(i for i,(X,Z,W) in enumerate(PG) if (Z*Z*(X-x*W)-2*y*Z*W*W-X*X*W-x*X*W*W-(x*x+a)*W**3)%P==0)
            assert len(C)==len(E)
            yield C
    assert len(seen)==272 and reps==36

def line_bound(j,k,cm,ext,w):
    # k distinct points on this line and outside the curve. The only possible
    # common line in their incident sets is this line itself.
    a=sorted((w[i] for i in indices(INC[j]&~cm)),reverse=True)
    assert len(a)>=k
    return sum(a[:k])-(k-1 if ext>>j&1 else 0)

def cubic():
    hist=Counter(); viable=0; six=0; extra=0
    for C in models():
        cm=sum(1<<p for p in C);ext=missing(C);n=ext.bit_count()
        w=[(z&ext).bit_count() for z in INC];M=max(w)
        hist[len(C),n,M]+=1
        if len(C)>=23: assert n>8*M  # inherited rich cubic cap, rechecked
        for j in range(len(PG)):
            ub=line_bound(j,6,cm,ext,w)+3*M
            if ub<n: continue
            # The only surviving upper bound is exact equality, so each
            # remaining point would have to cover M uncovered lines.
            assert ub==n
            viable+=1
            for S in combinations(indices(INC[j]&~cm),6):
                if sum(w[p] for p in S)-(5 if ext>>j&1 else 0)+3*M<n:continue
                six+=1
                rest=ext&~union(S)
                assert rest.bit_count()==3*M
                sm=sum(1<<p for p in S)
                cand=[p for p,z in enumerate(INC) if not ((sm|cm)>>p&1) and (z&rest).bit_count()==M]
                extra+=len(cand)
                assert not cand
    expected={(22,72,8):44,(23,69,8):23,(24,66,7):8,(24,66,8):16,
              (24,67,7):32,(24,67,8):16,(25,65,7):25,(26,64,7):26}
    assert hist==expected
    assert (viable,six,extra)==(8,8,0)
    print('Smooth cubic models:',sum(hist.values()), sorted(hist.items()))
    print('Viable line choices:',viable,'six-point subsets:',six,'eligible next points:',extra)

def conic():
    C=tuple(i for i,(X,Z,W) in enumerate(PG)
            if (X*W-Z*Z)%P==0 and (X,Z,W) not in [(1,0,0),(0,0,1)])
    assert len(C)==16
    cm=sum(1<<i for i in C);ext=missing(C)
    w=[(z&ext).bit_count() for z in INC]
    mx6=max(line_bound(j,6,cm,ext,w) for j in range(len(PG)))
    mx3=max(line_bound(j,3,cm,ext,w) for j in range(len(PG)))
    assert (ext.bit_count(),mx6,mx3)==(139,55,28)
    assert 2*mx6+mx3<ext.bit_count()
    print('Conic16 exterior lines:',ext.bit_count(),'max 6/3 collinear cover:',mx6,mx3,'sum:',2*mx6+mx3)

if __name__=='__main__':
    assert len(PG)==307 and all(z.bit_count()==18 for z in INC)
    for m in (17,18): assert 307-18*m+comb(m,2)>(31-m)*(18-(m+1)//2)
    hilbert(); cubic(); conic()
    print('PASS: no six-secant under cap-six rich-section hypotheses')
