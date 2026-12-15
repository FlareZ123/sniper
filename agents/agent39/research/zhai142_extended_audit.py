#!/usr/bin/env python3
"""Independent exact checks of the two-chain and displacement-two lemmas."""
from fractions import Fraction as F
from math import gcd
from bisect import insort
from random import Random
from zhai142_independent_audit import actual_gaps,direct_metric

def check_two_chain_square_bound():
    count=0
    for m in range(140,601,7):
        for d in range(3,7*m//320+1):
            if (m-d)%2:continue
            v=(m-d)//2
            if gcd(v,m)!=1:continue
            pts=[0];delta=F(d,m);maxj=min(257,m-1)
            for j in range(2,maxj+1):
                insort(pts,((j-1)*v)%m)
                gaps=[b-a for a,b in zip(pts,pts[1:]+[pts[0]+m])]
                lhs=sum(F(g*g,m*m) for g in gaps)
                t=j-2
                rhs=t*delta*delta+max(F(0),1-t*delta)**2/2
                if j%2==0:rhs+=delta*delta/2
                assert lhs<=rhs,(m,d,j,lhs,rhs,gaps)
                if j==3:assert max(gaps)==F(m-d,2),(m,d,gaps)
                count+=1
    print("PASS two-chain exact gap-square inequalities",count)

def check_displacement_two_gap_sums():
    count=0
    for k in range(4,61,2):
        m=2*k;v=k-1
        for L in range(1,k-1):
            q=k+L
            for j in range(1,m+1):
                gaps=[int(g*m) for g in actual_gaps(j,F(v,m))]
                Q=sum(g*(g-1)//2 for g in gaps)
                if j==1:expected=k*(2*k-1)
                elif j<=k:expected=(k-j+2)**2+2*j-k-4+(1 if j%2==0 else 0)
                elif j<=2*k:expected=2*k-j
                else:raise AssertionError(j)
                assert Q==expected,(k,L,j,Q,expected,gaps)
                count+=1
            direct=sum(sum(distance_row(v,N,m)) for N in range(1,q))
            expected=F(k*(k+1)*(2*k+1),6)-F(k,2)+(L-1)*(F(k)-F(L+2,2))
            assert direct==expected,(k,L,direct,expected)
    print("PASS displacement-two exact gap and distance sums",count)

def distance_row(p,N,m):
    anchors={i*p%m for i in range(N+1)}
    return [min((ell-a)%m for a in anchors) for ell in range(m)]

def check_targeted_metrics():
    rng=Random(142390);count=0
    # The d>=3 critical two-chain window: y=h*d/m=1.
    for _ in range(35):
        d=rng.choice([3,5,7])
        m=rng.randrange(64*d+1,200*d)|1
        while gcd(m,d)!=1:m+=2
        q=(m-1)//2;v=(m-d)//2;p=pow(v,-1,m);h=F(m,d)
        z=rng.randrange(m);phi=F(rng.randrange(8),8)
        mu,D=direct_metric(q,m,p,z,h,phi);R=F(2,3)-F(1,6*q*q)
        assert mu<=R*D,("two-chain",q,m,d,z,h,phi,mu,D)
        count+=1
    # d=1 and d=2 integer-resonance lanes, including q=k and q>k.
    for _ in range(35):
        if rng.randrange(2)==0:
            m=rng.randrange(65,180)|1;q=(m-1)//2;d=1
            h=F(rng.randrange(64,m),1);v=(m-d)//2
        else:
            k=2*rng.randrange(32,90);m=2*k;d=2
            L=rng.randrange(0,k-1);q=k+L
            h=F(rng.randrange(k,min(2*k,7*k//5+1)),1);v=k-1
        p=pow(v,-1,m);z=rng.randrange(m);phi=F(rng.randrange(8),8)
        mu,D=direct_metric(q,m,p,z,h,phi);R=F(2,3)-F(1,6*q*q)
        assert mu<=R*D,("small-d",q,m,d,z,h,phi,mu,D)
        count+=1
    print("PASS targeted exact metric checks for d=1,2 and two-chain d>=3",count)

if __name__=="__main__":
    check_two_chain_square_bound()
    check_displacement_two_gap_sums()
    check_targeted_metrics()
