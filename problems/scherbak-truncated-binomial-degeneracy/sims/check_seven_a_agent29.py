#!/usr/bin/env python3
"""Exact scalar and coefficient diagnostics for rank-three-seven-a-agent29.md."""
from fractions import Fraction as F
assert F(5,21)<F(6,25)
assert F(4,27)*F(8,7)**3==F(2048,9261)<F(6,25)
assert F(17,24)**2>F(1,2)
assert (1-2*F(6,25))/2==F(13,50)>F(2,9)
assert F(12,41)*(1-F(6,25))==F(228,1025)
assert F(228,1025)-F(2,9)==F(2,9225)
assert F(1,7)*(1+F(1,7))/(1-F(1,7))**2==F(2,9)
assert F(3,5)*F(2,9)==F(2,15)<F(4,25)
assert 3*11**21<12**21
profiles=0
for a in (3,4,7,10,20):
    for b in (7*a,7*a+1,8*a):
        assert F(4*a,b-a+1)<1 and F(3,b+1)<F(1,a)
        assert F(a,F(b,4)-a+1)<=F(4,3)
        for h in (F(1,7),F(1),F(b,2),F(b),F(b+1),F(3*b),F(100*b)):
            rho=F(a,b); q0=rho*(h+1)/(b+h-a+1)
            w=[F(1)]
            for j in range(1,b+1):
                w.append(w[-1]*F(b-j,b)*h/(h+j+1))
            l=[w[j-1]-w[j] for j in range(1,b+1)]
            D=[1-F(b-j,b)*h/(h+j+1) for j in range(b+1)]
            assert sum(l)==1
            assert sum(min(x,y) for x,y in zip(l,l[1:]))==1-max(l)
            assert sum(min(x,y) for x,y in zip(l,l[2:]))==1-max(l[::2])-max(l[1::2])
            if h<=b:
                assert q0<=F(3,5)*rho
                assert q0*(1+rho)/(1-rho)**2<=F(2,15)
            else:
                assert max(l)<F(6,25)
                for j in range(1,b+1):
                    assert D[j]-D[j-1]==h*(h+b+1)/(b*(h+j)*(h+j+1))<F(2,b)
                assert q0*(1+rho)/(1-rho)**2<=F(2,9)
            # Exact normalized first-section coefficient losses.
            n=b+h; R=(n-a+1)/a
            p=[F(1)]
            for j in range(1,a+1):
                p.append(p[-1]*F(a-j,a)*(n-a+1)/(n-a+1+j))
            d=[p[j-1]-p[j] for j in range(1,a+1)]
            assert sum(d)==1 and min(d)>=0
            assert F(4,b)+F(3,b+1)+(F(3,b+1)-F(1,a))/n<F(1,a)
            profiles+=1
print("PASS exact two-shift and quotient-cancellation diagnostics",profiles)
