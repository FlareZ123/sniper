#!/usr/bin/env python3
"""Exact finite arithmetic and analytic tail for processed-neighbor row costs."""
from fractions import Fraction as Q
from math import comb

b, lf, lb = Q(5569,10000), Q(9686,10000), Q(9633,10000)
p = 1-b

def qualities(d):
    a=b/d
    bad=p+a*p/(p+b/(d+1))
    good=p
    for _ in range(6):
        good=p+a-a*a/(p+a+good)
    assert p<bad<=good and good**2<=p*p+2*p*a
    return min(Q(1),bad/b),min(Q(1),good/b)

def row_types(k,c,t,j):
    m=k-c
    bad,good=qualities(k-t+1)
    out=[]
    for z in range(c+1):
        tn=t-z
        if not 0<=tn<=m:
            continue
        for a in range(tn+1):
            if a>j or tn-a>m-j:
                continue
            L=comb(j,a)*comb(m-j,tn-a)
            W=b**k*(lf/lb)**(j-a)*lf**a
            u=bad if t==2 and z else good**t
            out.append((L,W,u))
    return out

def main():
    count=0
    worst=(Q(0),None)
    for k in range(1,21):
        for c in (0,1):
            for t in (1,2):
                if k<t:
                    continue
                for j in range(k-c+1):
                    types=row_types(k,c,t,j)
                    if not types:
                        continue
                    assert sum(L for L,W,u in types)==comb(k,t)
                    lam=lf if c else lb
                    opts=[lam,Q(1)]+[lam/u for L,W,u in types if lam<=lam/u<=1]
                    mass=min(s+sum(L*W*max(0,lam-s*u) for L,W,u in types) for s in opts)
                    assert mass<=1,(k,c,t,j,mass)
                    count+=1
                    worst=max(worst,(mass,(k,c,t,j)))
    beta=b*lf/lb
    assert 0<lb<=lf<=1 and 0<b<1
    assert beta*Q(22,20)<=1 and beta*Q(22,21)<=1
    assert max(comb(21,2)*beta**21,21*beta**21)<=1/lf-1
    assert count==877
    C=1/(b*lf)
    assert C==Q(50000000,26970667) and Q(18,10)<C<Q(18539,10000)
    print("877 exact row cases and analytic tail PASS")
    print("worst mass %.16f at %s"%(float(worst[0]),worst[1]))
    print("base %s = %.15f"%(C,float(C)))

if __name__=="__main__":
    main()
