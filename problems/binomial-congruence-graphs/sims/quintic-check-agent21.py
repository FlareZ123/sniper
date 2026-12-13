#!/usr/bin/env python3
"""Exact small-system diagnostic for the positive-slope tent and phase lemmas.
This is not used to establish the asymptotic theorem.  Default census is
m,n<=14, X,Y in 1..3, T,U in 0..2; all positive endpoint exponents a<b.
"""
from fractions import Fraction as F
from math import gcd, ceil, log
from itertools import product
import sys


def check(limit=14):
    systems = symmetric = edges = cutoff_checks = colors = 0
    max_chi_upper_ratio = 0.0
    for m in range(2,limit+1):
        for n in range(2,limit+1):
            if gcd(m,n)!=1: continue
            inv=pow(n,-1,m); M=m*n; frob=M-m-n
            def canonical(z):
                y=(z*inv)%m
                return (z-n*y)//m,y
            def inside(z): return canonical(z)[0]>=0
            for X,Y,T,U in product(range(1,4),range(1,4),range(3),range(3)):
                u=m*X+n*Y; t=m*T+n*U; D=frob-t
                if D<=0: continue
                for a in range(1,(u+1)//2):
                    b=u-a
                    A,B=canonical(a)
                    if A>=0 or inside(b): continue
                    assert B>Y
                    systems+=1
                    # Since u in S, for each fixed distance the edge set in s
                    # is exactly an initial segment (no return after a nonedge).
                    def cutoff(z):
                        x,y=canonical(z)
                        return 0 if x>=0 else min((-x+X-1)//X,(m-y+Y-1)//Y)
                    ds=range(1,D//a+1)
                    cuts=[]; sym=True
                    for d in ds:
                        c1=cutoff(t+a*d); c2=cutoff(t+b*d)
                        j=(-A*d)//n
                        # Integer versions of forward and transposed tents.
                        f1=-A*d-n*j-T
                        f2=m*(j+1)-B*d-U
                        r1=(B-Y)*d-m*j-U
                        r2=n*(j+1)-(X-A)*d-T
                        f=max(0,min((f1+X-1)//X,(f2+Y-1)//Y))
                        g=max(0,min((r1+Y-1)//Y,(r2+X-1)//X))
                        assert f==c1
                        # If the two gaps coexist, opposite index is exact;
                        # a mismatched reverse index is allowed in nonsymmetric systems.
                        if c1 and c2:
                            assert g==c2
                        cutoff_checks+=1
                        if c1!=c2: sym=False
                        cuts.append((d,c1))
                    if not sym: continue
                    symmetric+=1
                    N=F(n,X); P=F(m,Y)
                    alpha=F(-A,n)
                    K=n*Y-m*X; J=-A*Y-X*B+X*Y
                    assert K*(-A)-n*J==X*(a-n*Y)
                    # exact phase constraints for all actual edges
                    E=[]
                    for d,c in cuts:
                        for s in range(c):
                            r=s+d; z=(-A*d)%n
                            assert inside(D-a*r-b*s) and inside(D-a*s-b*r)
                            assert T+X*s<z and T+X*r<n-z
                            assert 2*T+X*(r+s)<n and 2*U+Y*(r+s)<m
                            E.append((r,s)); edges+=1
                    if not E: continue
                    L=N  # rotation separation holds with N even without N<=P
                    # Test near-rational coloring for a few exact approximants,
                    # including the distinguished J/K when nonzero.
                    appr={F(0),F(1),alpha}
                    if K: appr.add(F(J,K))
                    for q in range(1,7): appr.add(F(round(alpha*q),q))
                    vertices=set(v for ed in E for v in ed)
                    for beta in appr:
                        q=beta.denominator; R=1+L*abs(alpha-beta); W=q*R
                        ell=L/W; count=ceil(W); col={}
                        for r in sorted(vertices):
                            if r>=ell: col[r]=('tail',int((alpha*r%1)*count))
                        for i in range(q):
                            # Avoid a loop over huge q in larger custom runs.
                            seq=[r for r in sorted(vertices) if r<ell and r%q==i]
                            early=[r for r in seq if r<q*R]
                            for j,r in enumerate(early): col[r]=('singleton',i,j)
                            seq=[r for r in seq if r>=q*R]
                            # Greedy exact rational multiplicative bins. Starting
                            # at the first uncolored vertex cannot use more bins
                            # than fixed bins beginning at qR.
                            end=F(0); j=-1
                            for r in seq:
                                if r>=end:
                                    j+=1; end=F(r)*(1+1/R)
                                col[r]=('geom',i,j)
                        assert all(col[r]!=col[s] for r,s in E)
                        upper=6*float(W)*(1+max(0.,log(float(L/W**2))))
                        assert len(set(col.values()))<=upper+1e-8
                        max_chi_upper_ratio=max(max_chi_upper_ratio,len(set(col.values()))/upper)
                        colors+=1
    print('PASS',dict(systems=systems,symmetric=symmetric,cutoff_checks=cutoff_checks,edges=edges,colorings=colors,max_ratio=max_chi_upper_ratio))

if __name__=='__main__': check(int(sys.argv[1]) if len(sys.argv)>1 else 14)
