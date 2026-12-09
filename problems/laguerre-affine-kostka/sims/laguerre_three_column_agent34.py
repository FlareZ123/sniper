#!/usr/bin/env python3
"""Independent exact diagnostic for the Agent34 all-height three-column proof.
No finite search is a premise of the analytic theorem.
"""
from fractions import Fraction
from math import comb, prod
from itertools import combinations
from random import Random
import argparse


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def triples(a,b,c):
    return [(a,b,c),(a+1,b-1,c),(a,b+1,c-1),
            (a+1,b+1,c-2),(a+2,b-1,c-1),(a+2,b,c-2)]


def coeff(t, u, v, w):
    # Remove forced triple letters. Assign double and single letters to
    # the third factor; remaining double letters occur in both others.
    a,b,c = sorted((k-u for k in t), reverse=True)
    if c < 0: return 0
    return sum(C(v,j)*C(w,c-j)*C(w-c+2*j,b-v+j)
               for j in range(max(0,c-w), min(v,c)+1))


def direct_coeffs(u,v,w):
    # Independent labelled-letter allocation DP. No signed recurrence.
    states={(0,0,0):1}
    for m in [3]*u+[2]*v+[1]*w:
        opts=list(combinations(range(3),m))
        new={}
        for k,n in states.items():
            for I in opts:
                kk=tuple(k[i]+(i in I) for i in range(3))
                new[kk]=new.get(kk,0)+n
        states=new
    return states


def check_content(a,b,c,u,v,w, direct=False):
    ts=triples(a,b,c)
    A,E,F,B,K,D=[coeff(t,u,v,w) for t in ts]
    yA,yE,yF,yB,yK,yD=map(prod,ts)
    x,z=a-b+1,b-c+1
    g=x+z
    assert c*x*(E-K) >= g*(b+1)*(B-D)
    assert a*z*(F-B) >= g*(b-1)*(K-D)
    assert min(E,F)>=max(B,K)
    assert min(yE,yF)>=max(yB,yK)>=min(yB,yK)>=yD
    assert yA>=max(yE,yF)
    cs=[A,-E,-F,B,K,-D]
    ys=[yA,yE,yF,yB,yK,yD]
    ds=[-n*(yA-y) for n,y in zip(cs,ys)]
    assert sum(cs)>=0
    assert sum(ds)>=0
    assert sum(d*(y-yD) for d,y in zip(ds,ys))>=0
    assert sum(s*(yA-y)*(y-yD) for s,y in zip([0,1,1,-1,-1,0],ys))==4*x*z*g
    # Exact first increments at selected powers; full theorem analytic.
    for j in (1,2,3,7,17):
        assert sum(d*y**j for d,y in zip(ds,ys))>=0
    if direct:
        cc=direct_coeffs(u,v,w)
        assert [A,E,F,B,K,D]==[cc.get(t,0) for t in ts]
    # Also independently reproduce the four frozen height-three certificates.
    if c==3 and b==3 and 3<=a<=6:
        assert sum(n*y for n,y in zip(cs,ys))>=0
        knots=sorted(set([0]+ys))
        for l,h in zip(knots,knots[1:]):
            active=[(n,y) for n,y in zip(cs,ys) if y>=h]
            mass=sum(n for n,y in active)
            first=sum(n*y for n,y in active)
            second=sum(n*y*y for n,y in active)
            assert all(mass*t*t-2*first*t+second>=0 for t in (l,h))
            if mass>0 and mass*l<first<mass*h:
                assert mass*second>=first*first


def main():
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=36)
    p.add_argument('--samples',type=int,default=2000);p.add_argument('--seed',type=int,default=3412026)
    args=p.parse_args()
    nh=0
    for s in range(21):
        for h in range(s+1):
            for ell in range(8):
                prev=None
                for m in range(s+1):
                    val=Fraction(m+1,C(s,m))*sum((Fraction(C(h,j)*C(s-h,m-j),ell+1+j) for j in range(m+1)),Fraction(0))
                    if prev is not None:assert val>=prev;nh+=1
                    prev=val
    n=sh=old=0
    for N in range(6,args.max_n+1):
        for c in range(2,N//3+1):
            for b in range(c,(N-c)//2+1):
                a=N-b-c
                sh+=1
                for u in range(c+1):
                    for v in range((N-3*u)//2+1):
                        w=N-3*u-2*v
                        oldcase=(b==c==3 and a<=6)
                        check_content(a,b,c,u,v,w,direct=oldcase)
                        n+=1;old+=oldcase
    r=Random(args.seed)
    for i in range(args.samples):
        c=r.randint(2,80);b=r.randint(c,2*c+20);a=r.randint(b,3*b+20)
        N=a+b+c;u=r.randint(0,c);v=r.randint(0,(N-3*u)//2);w=N-3*u-2*v
        check_content(a,b,c,u,v,w)
    print(f'PASS hypergeometric_steps={nh} shapes={sh} contents={n} frozen_height3_contents={old} sampled_larger_contents={args.samples} seed={args.seed}')

if __name__=='__main__':main()
