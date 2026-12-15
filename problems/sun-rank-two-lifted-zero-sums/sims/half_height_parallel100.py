"""Exact finite diagnostics for the parallel half-height theorem."""
from math import gcd,isqrt
from collections import Counter
def prime(n): return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def cost(s): return (s+1)//2+s%2
c=Counter()
for p in range(7,202,2):
    if not prime(p): continue
    h=(p-1)//2
    allowed=set()
    for r in range(2,p):
        R=[(a,(-a*r)%p) for a in range(1,h+1) if 1<=(-a*r)%p<=h]
        assert R
        if all(a*R[0][1]==b*R[0][0] for a,b in R):
            allowed.add(r)
        c["ratio"]+=1
    assert allowed=={p-1,p-2,(p-1)//2}
    for a in range(3,h+1):
        for b in range(1,a):
            if gcd(a,b)!=1: continue
            t=(-p*pow(b,-1,a))%a
            u=(p+b*t)//a
            assert 1<=t<a and 1<=u<=h and a*u-b*t==p
            c["determinant"]+=1
    for s in range(2*h+1):
        assert (s+1)//2<=h and 2*((s+1)//2)-s%2==s
        if s>=2: assert cost(s)<=s
        if s<=h: assert cost(s)<=h
        if 1<=s<=h:
            assert (cost(p-s)<=h)==(s!=2)
            if cost(s)==h: assert h==s==3
        c["doubled_cost"]+=1
    assert cost(p-4)==h and 2+h+2<=p
    for m in range(2,p+1):
        for t in range(2,h+1):
            if (m-1)*t<=p-1: assert m+2<=p
            if (m-1)*(2*t-1)<=p-1:
                assert m+4<=p
                for A in range(p+1,(p+2*t-2+m)//2+1):
                    z=A-p
                    assert z<=h and m+2*cost(z)<=p
                    c["diag_over"]+=1
    for di in range(3,h+2):
        for A in range(di,2*di-1):
            for m in range(2,A//2+1):
                for B in (m,A-m): # endpoints; B>=m>=2
                    assert 0<=p-A<=p-di
                    assert cost(B)<=B and m+(p-A)+cost(B)<=p
                    c["wedge"]+=1
    assert 9*h+h//2+4<=10*h+4<=12*h
    assert 8*h+6<=12*h
    c["total"]+=1
print("PASS",dict(sorted(c.items())))
