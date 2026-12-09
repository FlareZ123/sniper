#!/usr/bin/env python3
"""Exact finite diagnostics for the Ewens-tilted critical-window proof."""
from fractions import Fraction as F
from itertools import permutations
from collections import defaultdict
from math import comb, factorial, prod


def rising(x,k):
    return prod((x+i for i in range(k)), start=F(1))


def cycles(p):
    seen=set(); out=[]
    for i in range(len(p)):
        if i not in seen:
            j=i; c=[]
            while j not in seen:
                c.append(j); seen.add(j); j=p[j]
            out.append(c)
    return out


def restrict(p,k):
    res=[]
    for i in range(k):
        j=p[i]
        while j>=k:
            j=p[j]
        res.append(j)
    return tuple(res)


hs=[F(1,3),F(1,2),F(1),F(3,2),F(2),F(5)]
cycle_checks=split_checks=hit_checks=sign_checks=weighted_checks=grid_checks=0
for h in hs:
    a=[rising(h,j)/factorial(j) for j in range(51)]
    for n in range(1,51):
        dist=[h*a[n-l]/(n*a[n]) for l in range(1,n+1)]
        assert sum(dist)==1
        cycle_checks+=1
        pmf=[F(comb(n,x))*rising(F(1),x)*rising(h,n-x)/rising(h+1,n)
             for x in range(n+1)]
        assert sum(pmf)==1 and pmf[0]==h/(n+h)
        for x in range(1,n+1):
            assert pmf[x]/(1-pmf[0])==dist[x-1]
            split_checks+=1
    for k in range(0,40):
        f=[F(0)]*k+[a[k]]
        for n in range(k+1,51):
            f.append(h*sum(f[k:])/n)
            assert f[n]/a[n]==h/(k+h)
            hit_checks+=1
    for n in range(1,7):
        joint=[defaultdict(lambda:[F(0),F(0)]) for k in range(n+1)]
        z=F(0); weighted=F(0)
        u=[F(0)]+[F((s*s+n)%5,7) for s in range(1,n+1)]
        for p in permutations(range(n)):
            cy=cycles(p); c=len(cy); w=h**c; sgn=(-1)**(n-c)
            z+=w; weighted+=w*prod(1+u[len(B)] for B in cy)
            for k in range(n+1):
                b=joint[k][restrict(p,k)]
                b[0]+=w; b[1]+=w*sgn
        assert z==rising(h,n)
        for k in range(n+1):
            eta=prod((h-j)/(h+j) for j in range(k,n))
            for p,(mass,signed) in joint[k].items():
                sgn=(-1)**(k-len(cycles(p)))
                assert signed==mass*sgn*eta
                sign_checks+=1
        # Weighted cycle index via exp(h sum u_s z^s/s) coefficient recurrence.
        b=[F(1)]
        for j in range(1,n+1):
            b.append(h*sum(u[s]*b[j-s] for s in range(1,j+1))/j)
        coeff=sum(b[j]*a[n-j] for j in range(n+1))/a[n]
        assert weighted/z==coeff
        weighted_checks+=1

# Full/residue beta grid identity and oscillation bound at rational density points.
for M in range(1,21):
    for r in range(1,7):
        T=r*M
        for p in [F(1,10),F(1,4),F(1,2),F(2,3),F(9,10)]:
            if T==1:
                continue
            dens=[(T-1)*comb(T-2,j)*p**j*(1-p)**(T-2-j) for j in range(T-1)]+[F(0)]
            assert sum(dens)==T-1
            avg=sum(dens[r-1::r])/M
            full=F(T-1,T)
            assert abs(avg-full)<=2*max(dens)/M
            grid_checks+=1

print(f"PASS: {cycle_checks} cycle-size laws; {split_checks} conditional beta-binomial splits; {hit_checks} residual hitting identities; {sign_checks} exact restricted sign identities; {weighted_checks} weighted cycle-index identities; {grid_checks} residue-grid density bounds")
