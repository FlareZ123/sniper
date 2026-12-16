#!/usr/bin/env python3
"""Exact replay of the high-bias odd-social support formula (integer weights)."""
from fractions import Fraction
from random import Random
from itertools import product

def prefix(values):
    p=[0]
    for value in sorted(values,reverse=True):p.append(p[-1]+value)
    return p

def case(ab,all_absences=True):
    d=len(ab);N=1<<d;full=N-1;n=N//2
    w=[1]*N
    for i,(a,b) in enumerate(ab):
        for A in range(N):w[A]*=b if A>>i&1 else a
    pairs=[(A,full^A) for A in range(n)]
    W=prefix(max(w[A],w[B]) for A,B in pairs)
    k=max(range(d),key=lambda i:Fraction(ab[i][1],ab[i][0]));rest=full^(1<<k)
    P=min((max(w[A],w[rest^A]),A) for A in range(1,N) if A&rest==A and A!=rest)[1]
    Q=rest^P
    E=prefix(max(w[A],w[B]) for A,B in pairs if A not in (P,Q) and B not in (P,Q))
    E=E[:n-1]
    Bbest=[0]*(n-1)
    # Exact construction over all possible missing comparable edges.
    for i in range(d):
        rest=full^(1<<i);C=(rest-1)&rest
        while C:
            D=rest^C
            if C<D:
                p=prefix(max(w[A] if A&C!=C and A&D!=D else 0,w[B] if B&C!=C and B&D!=D else 0) for A,B in pairs)
                Bbest=[max(x,y) for x,y in zip(Bbest,p)]
            C=(C-1)&rest
    assert E==Bbest,(ab,k,P,Q,E,Bbest)
    if ab[k][0]==ab[k][1]:assert E==W[:n-1]
    ncases=0
    if all_absences:
        # Every pair of zero-coordinate supports of an overlapping edge.
        for X in range(N):
            rest=full^X;Y=(rest-1)&rest if rest else 0
            while True:
                if X<=Y and X|Y!=full:
                    p=prefix(max(w[A] if A not in (X,Y) else 0,w[B] if B not in (X,Y) else 0) for A,B in pairs)
                    assert all(x<=y for x,y in zip(p,E)),(ab,X,Y,p,E)
                    ncases+=1
                if not Y:break
                Y=(Y-1)&rest
    return ncases,n-1

def main():
    rng=Random(20261202);vectors=absences=objectives=0
    # Exhaustive small rational grid, including ties and r_i=1.
    for d in range(3,6):
        for rs in product(((1,1),(2,1),(3,2),(4,1)),repeat=d):
            n,k=case(rs);vectors+=1;absences+=n;objectives+=k
    for d in range(3,10):
        for t in range(30):
            ab=[]
            for i in range(d):
                b=rng.randint(1,20);a=b+rng.randint(0,30);ab.append((a,b))
            n,k=case(ab,all_absences=d<=7);vectors+=1;absences+=n;objectives+=k
    print('weight_vectors',vectors,'absence_pairs',absences,'cardinality_profiles',objectives,'PASS')
if __name__=='__main__':main()
