"""Scalar diagnostics for all-state bounded-three proof.
Small occupancy <=23 is discharged by the existing A14 exact certificate.
"""
from math import comb, factorial as fac
from random import Random

def classify(A,F,R,C,S0,S1,S2,S3,k,e):
    t=A+F+R+C;v=S0+S2;w=S1+S3;r=v+w
    p=2*t+r-e;h=(p+1)//2
    if not (A>=1 and F<=A+S1 and 0<=k<=F and e in (2,3) and (e!=3 or C>=1) and (C or not S3)):
        return 'irrelevant'
    if e==2 and F+R+C==0:return 'irrelevant'
    if min(t+v,t+w)<=h:return 'ordinary parity'
    l=F-k;T=t+v;U=t+w;g2=R+C+S2+k;g0=A+S0+l;g3=C+S3+l;g1=A+R+S1+k
    assert T==g2+g0 and U==g3+g1
    E=comb(F,k)*fac(g2)*fac(g0)//(fac(S0)*fac(S2))
    O=comb(F,k)*fac(g3)*fac(g1)//min(fac(S3+i)*fac(S1-i) for i in range(max(0,l-A),min(l,S1)+1))
    if p<=23:return 'existing exact finite'
    if E<=fac(h):return 'even skeleton'
    if O<=fac(h):return 'odd skeleton'
    # Only the balanced F=2,k=1 exception is discharged by the chain.
    assert v==w and e==2 and F==2 and k==1 and R==C==S2==S3==0 and S0==S1<=1,(A,F,R,C,S0,S1,S2,S3,k,e,p,E/fac(h),O/fac(h))
    assert comb(F,k)*fac(g3)*fac(g1)<=2*fac(h)
    return 'two-flex odd precedence'

if __name__=='__main__':
    from collections import Counter
    rng=Random(79)
    stats=Counter()
    for F in range(41):
        for k in range(F+1):
            for e in (2,3):
                for s in range(11):
                    for v,w in ((s,s),(s,s+1),(s+1,s)):
                        for _ in range(10):
                            S0=rng.randrange(v+1);S2=v-S0;S1=rng.randrange(w+1);S3=w-S1
                            R=rng.choice((0,0,1,2,10));C=rng.choice((0,1,1,2)) if e==2 else rng.choice((1,1,2,10))
                            A=max(1,F-S1)+rng.choice((0,0,1,2,10,40))
                            stats[classify(A,F,R,C,S0,S1,S2,S3,k,e)]+=1
    for A in range(1,81):
        for s in (0,1):
            stats[classify(A,2,0,0,s,s,0,0,1,2)]+=1
    print(stats)
