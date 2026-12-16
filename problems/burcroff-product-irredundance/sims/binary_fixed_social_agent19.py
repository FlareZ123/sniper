#!/usr/bin/env python3
"""Exact diagnostics for fixed-social profiles with one binary factor."""
from fractions import Fraction
from itertools import product
from random import Random
from weighted_downsets_agent19 import downsets

def pref(v):
    p=[0]
    for x in sorted(v,reverse=True):p.append(p[-1]+x)
    return p

def same_side(A,B):return not ((A^B)&1)
def allowed(A,P,Q):
    return not ((same_side(A,P) and A&P==P) or (same_side(A,Q) and A&Q==Q))

def check_weights(ab,absences=True):
    d=len(ab);N=1<<d;f=N-1;n=N//2
    w=[1]*N
    for i,(a,b) in enumerate(ab):
        for A in range(N):w[A]*=b if A>>i&1 else a
    pairs=[(A,f^A) for A in range(n)]
    k=max(range(1,d),key=lambda i:Fraction(ab[i][1],ab[i][0]));rest=f^(1<<k)
    P=min((max(w[A],w[rest^A]),A) for A in range(1,N) if A&rest==A and A!=rest)[1];Q=rest^P
    E=pref(max(w[A],w[B]) for A,B in pairs if A not in (P,Q) and B not in (P,Q))
    best=[0]*(n-1)
    for i in range(1,d):
        rest=f^(1<<i);P=(rest-1)&rest
        while P:
            Q=rest^P
            if P<Q:
                p=pref(max(w[A] if allowed(A,P,Q) else 0,w[B] if allowed(B,P,Q) else 0) for A,B in pairs)
                best=[max(x,y) for x,y in zip(best,p)]
            P=(P-1)&rest
    assert E==best,(ab,k,E,best)
    cases=0
    if absences:
        for X in range(1,N,2): # X contains binary coordinate, Y does not
            rest=f^X;Y=(rest-1)&rest if rest else 0
            while True:
                if X|Y!=f:
                    p=pref(max(w[A] if A not in (X,Y) else 0,w[B] if B not in (X,Y) else 0) for A,B in pairs)
                    assert all(x<=y for x,y in zip(p,E)),(ab,X,Y,p,E)
                    cases+=1
                if not Y:break
                Y=(Y-1)&rest
    return cases,n-1

def adj(x,y):return all(a!=b for a,b in zip(x[0],y[0]))
def possible(A,B,full):return not same_side(A,B) and A|B==full

def construction(d,F):
    N=1<<d;full=N-1;U=set(range(N))-F-{full^A for A in F}
    if not U:return 0,0
    assert 0 not in U and full not in U
    C={A:(tuple(0 if not A>>i&1 else 1 if i==0 else 1+bool(A&1) for i in range(d)),0) for A in U}
    P={A:(tuple(0 if A>>i&1 else 1 if i==0 else 1+bool(A&1) for i in range(d)),int(full^A==1)) for A in U}
    assert len(set(C.values()))==len(U)==len(set(P.values()))
    assert not(set(C.values())&set(P.values()))
    for A in U:
        assert adj(C[A],C[full^A])
        assert all(not possible(A,B,full) and not possible(full^A,B,full) for B in F)
        assert all(adj(C[B],P[A])==(A==B) for B in U)
    # Odd deletion if a nonbinary comparable pair exists, orient with binary bit present.
    pair=next(((A,B) for A in sorted(U) for B in sorted(U) if A!=B and A&B==A and A&1),None)
    if not pair:return 1,0
    A,B=pair
    assert adj(C[full^A],C[B]);U.remove(A)
    assert all(any(A!=B and adj(C[A],C[B]) for B in U) for A in U)
    assert all(all(adj(C[B],P[A])==(A==B) for B in U) for A in U)
    return 1,1

def main():
    rng=Random(1919);vectors=absences=profiles=0
    for d in range(3,6):
        for ab in product(((1,1),(2,1),(3,2),(4,1)),repeat=d):
            c,p=check_weights(ab);vectors+=1;absences+=c;profiles+=p
    for d in range(3,10):
        for _ in range(30):
            ab=[]
            for i in range(d):
                b=rng.randint(1,20);a=b+rng.randint(0,30);ab.append((a,b))
            c,p=check_weights(ab,absences=d<=7);vectors+=1;absences+=c;profiles+=p
    print('weight_vectors',vectors,'absence_pairs',absences,'cardinality_profiles',profiles)
    even=odd=0
    for d in range(2,6):
        N=1<<d;full=N-1
        families=downsets(d-1)
        sides=[{2*A for A in range(N//2) if fam>>A&1} for fam in families]
        for L in sides:
            if not L:continue
            for R0 in sides:
                R={1|A for A in R0}
                F=L|R
                if any(full^A in F for A in F):continue
                e,o=construction(d,F);even+=e;odd+=o
        print('d',d,'cumulative even',even,'odd',odd)
    print('PASS')
if __name__=='__main__':main()
