#!/usr/bin/env python3
"""Exact arithmetic diagnostics for Agent70's weighted-label cutoff.
The linked analytic proof, not sampling, establishes the theorem.
"""
from fractions import Fraction as Q

def cost4(k, j, q, multi):
    """Four times K; q=j-r, multi=1_{r>=2}."""
    if 2*j <= k:
        return q*(4*j-3*k+2*k*multi)-q*max(0,k-4*q)
    return q*(4*j-k+k*multi)-q*max(0,2*k-4*q)

def main():
    k=1024
    assert Q(1,2)+Q(3,k)+Q(2,32)<Q(19,25)**2
    assert Q(6*k,25)-1>=Q(k,5)
    assert Q(19,25)+Q(5,2)==Q(163,50)
    assert Q(1,2)+Q(188,25*k)<Q(5,7)**2
    assert Q(6*k,25)>225
    assert Q(1,k)+Q(1,15)<Q(1,14)
    assert Q(3*k,7)-1>=Q(2*k,5)
    assert Q(3*k,7)-1>=100
    assert Q(5,7)+Q(5,4)<2
    assert k*k>=100**3
    budget=Q(5,9)*(Q(1,2)+Q(32,375)+Q(2,100))
    budget+=(2+Q(5,9)*Q(101,100))**2/(4*Q(5,9)*Q(3,7)*k)
    assert budget==Q(75871007,221184000)<Q(11,32)
    assert Q(5,3)-2*Q(5,7)-Q(1,96)>0
    assert Q(5,3)-2*Q(21,32)==Q(17,48)
    assert (Q(1,12)+Q(17,48)/6)/96==Q(41,27648)
    margin=Q(49,10368)-Q(41,27648)-Q(101,32*k)
    assert margin==Q(427,2654208)>0
    # Polynomial identity (two cubics, four distinct rational points).
    for n in (Q(0),Q(1,3),Q(2,3),Q(1)):
        u=Q(5,3)-2*n
        G=n**3/3-n*n/8-Q(25,384)
        psi=(u*u+u)/12-Q(1,96)
        z=n-Q(2,3)
        assert G+psi==Q(49,10368)+Q(7,8)*z*z+z**3/3
    for h in range(101):
        for multi in (0,1):
            if h>=2 and not multi: continue
            assert h*(h-1)//2>=2*h-2-multi
    cases=0
    for k in range(2,101):
        for j in range(1,k):
            for r in range(1,j+1):
                multi=int(r>=2)
                assert cost4(k,j,j-r,multi)>=cost4(k,j,j,multi)-6*k*r
                cases+=1
        for B in range(1,12):
            m=k//2
            for n in range(0,3*B+1):
                s=sum(m+1+i//B for i in range(n))
                assert 2*B*s>=B*(2*m+1)*n+n*n
    print("PASS exact rational margin",margin,"integer moment comparisons",cases)

if __name__=="__main__":
    main()
