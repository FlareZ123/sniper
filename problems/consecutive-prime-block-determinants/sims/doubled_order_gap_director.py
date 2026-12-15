#!/usr/bin/env python3
"""Exact regression checks for the Director's doubled-order gap note."""
from itertools import combinations, permutations
from math import gcd

def primes(n):
    v=bytearray(b'\x01')*(n+1)
    v[:2]=b'\x00\x00'
    for p in range(2,int(n**0.5)+1):
        if v[p]:
            v[p*p:n+1:p]=b'\x00'*(((n-p*p)//p)+1)
    return [p for p in range(5,n+1) if v[p]]

def order(p):
    d=p-1
    t=d
    fs=[]
    f=2
    while f*f<=t:
        if t%f==0:
            fs.append(f)
            while t%f==0:t//=f
        f+=1
    if t>1:fs.append(t)
    for f in fs:
        while d%f==0 and pow(2,d//f,p)==1:d//=f
    return d

def hval(p):
    d=order(p)
    return d*2//gcd(d,2)

def test():
    algebra=0
    for u in range(1,11):
        x=2**u
        for s in (-1,1):
            for d in range(-48,49):
                z=1+d
                G=x**4-x*x+1
                R=z*z+1-2*s*z*x
                assert R!=0
                assert G-R==(x*x-s*x+z)*(x*x+s*x-z)
                assert abs(R)<= (1+abs(d))**2+1+2*(1+abs(d))*x
                algebra+=1
    # Compare exact cofactor identities on all distinct doubled-order pairs
    # with h<=120 among primes up to 100000. No huge exponentiation.
    by={}
    for p in primes(100000):
        h=hval(p)
        if h<=240:by.setdefault(h,[]).append(p)
    basic=ternary=0
    for h,ps in by.items():
        if h>120:continue
        for p in ps:
            for q in by.get(2*h,[]):
                x=2**(h//2)
                s=1 if x%p==1 else -1
                assert (x-s)%p==0
                m=(x-s)//p
                d=m*(q-p)
                assert m>0 and m%2==1 and ((s-d)**2+1)%q==0
                assert q<=(1+abs(d))**2+1
                basic+=1
                if h%3==0:
                    x=2**(h//6)
                    s=1 if order(p)==h else -1
                    F=x*x-s*x+1
                    assert F%p==0
                    m=F//p
                    z=1+m*(q-p)
                    R=z*z+1-2*s*z*x
                    assert m>0 and m%2==1 and R!=0 and R%q==0
                    assert q<=abs(R)
                    ternary+=1
    assert basic>0 and ternary>0
    # Exhaustively verify the abstract parity mechanism on integer positions.
    # A cycle with minimum gap L and at most one short edge cannot be odd.
    geometry=0
    for W in range(4,13):
        for L in range(1,W+1):
            if W<2*L:continue
            for n in (3,5,7):
                if n>W+1:continue
                for pts in combinations(range(W+1),n):
                    for tail in permutations(pts[1:]):
                        cyc=(pts[0],)+tail
                        gaps=[abs(cyc[i]-cyc[(i+1)%n]) for i in range(n)]
                        if min(gaps)<L:continue
                        assert sum(g<=W-L for g in gaps)>=2
                        geometry+=1
    print(f"PASS {algebra} signed remainder identities; {basic} doubled-order pairs, {ternary} ternary; {geometry} odd-cycle geometry checks")

if __name__=="__main__":test()
