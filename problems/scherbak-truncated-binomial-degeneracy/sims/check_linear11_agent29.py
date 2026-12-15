#!/usr/bin/env python3
"""Exact rational diagnostics for rank-three-linear11-agent29.md.

Not a numerical root test and not a substitute for the analytic proof.
"""
from fractions import Fraction as F
from math import prod

assert F(4,25)-F(5,32)==F(3,800)
assert (1-(1+F(4,25))**2/4)/4==F(1659,10000)>F(4,25)
assert F(1,9)*(1+F(1,9))/(1-F(1,9))**2==F(5,32)
assert F(4,3)+F(4,7)<2 and 2*11**8<12**8

raw=tail=windows=0
for a in (3,4,6,9,16,30):
    for b in sorted({9*a,11*a-4,11*a,20*a}):
        for h in (F(1,20),F(1,2),F(5,3),F(21),F(b,2),F(b),F(10*b),F(100*b)):
            rho=F(a,b)
            w=[F(1)]
            for j in range(1,b+1):
                w.append(w[-1]*F(b-j,b)*h/(h+j+1))
            l=[w[j-1]-w[j] for j in range(1,b+1)]
            D=[1-F(b-j,b)*h/(h+j+1) for j in range(b+1)]
            assert sum(l)==1 and all(x>0 for x in l)
            ratios=[l[j]/l[j-1] for j in range(1,b)]
            for j,R in enumerate(ratios,1):
                assert R==F(b-j,b)*h/(h+j+2)*((b+h)*(j+1)+b)/((b+h)*j+b)
            assert all(x>y for x,y in zip(ratios,ratios[1:]))
            assert sum(min(x,y) for x,y in zip(l,l[1:]))==1-max(l)
            assert all(D[j]-D[j-1]<=D[1] for j in range(2,b+1))
            if D[1]<F(4,25):
                assert max(l)<F(841,2500)
            q=[prod(F(a-i,b-i)*(h+1+i)/(h+b-a+1+i) for i in range(j+1)) if j<a else F(0) for j in range(b+1)]
            assert all(0<=q[j]<=rho**(j+1) for j in range(b+1))
            C=[w[j]*q[j] for j in range(b+1)]
            assert sum(j*j*(C[j-1]-C[j]) for j in range(1,b+1))==sum((2*j+1)*C[j] for j in range(b))
            assert sum((2*j+1)*C[j] for j in range(b))<=F(5,32)
            raw+=1
            delta=F(1,b+1); lam=1/h+delta; s=1-delta
            # Every tested M satisfies h>M-1, including real nonintegral h.
            mmax=min(2*b+7,(h.numerator+h.denominator-1)//h.denominator)
            for M in sorted({1,min(2,mmax),min(3,mmax),min(7,mmax),min(b//2,mmax),mmax}):
                v=[F(1)]
                for j in range(M):
                    v.append(v[-1]*(1-F(j)/h)/(1+j*delta))
                e=[v[j]-v[j+1] for j in range(M)]
                assert all(e[j]==v[j]*j*lam/(1+j*delta) for j in range(M))
                k=e.index(max(e))
                P=sum(v[j]*s**j for j in range(M))
                assert max(e)<lam*P and k<=b+1
                assert (1+k*delta)*(1-k*delta/2)>=1
                assert sum(abs(y-x) for x,y in zip([0]+e,e+[0]))==2*max(e)
                if M>1:
                    assert k==1 or (k-1)*k*lam<=1
                tail+=1
        if b>=11*a-4:
            assert F(a, F(b,4)-a+1)<=F(4,7)
            assert F(3,b+1)<=F(1,a)
            assert F(8*a-4,a*b)+F(3,b+1)<F(1,a)
            windows+=1
print("PASS exact loss/variation/constant diagnostics",raw,tail,windows)
