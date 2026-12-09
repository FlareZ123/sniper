#!/usr/bin/env python3
"""Exact certificate for Fernando--Kousik Q6.5 at q=4.
All-degree proof: finite Hermite-moment residue table and bound.
Small-degree proof: direct defining power sum through quotient arithmetic.
No external dependencies. See companion manuscript for analytic bridges.
"""
OFFSETS = [170,12,50,14,13,56,35,96,388,211,706,2827,10639,128,229,970,45,41]
BITS=16

def coeff(h,r):
    """[u^r](1+u^2+u^3)^h in characteristic two."""
    b=1
    p=1
    mask=(1<<(r+1))-1
    while 2*p<=r:
        if h&p:b=(b^(b<<(2*p))^(b<<(3*p)))&mask
        p*=2
    return (b>>r)&1

def moment(e, off):
    M=4**(e-1)
    b=(M-1+36)//37
    k=b+off
    assert 0<k<4**e-1 and 37*k<7*M//4-1
    d=37*b-(M-1)
    terms=[]
    for j in range(3,off+1,3):
        if k&j!=j:continue
        h=k-j
        D=d+37*(off-j)
        if D%12:continue
        r=D//12
        assert r<2**BITS and j<2**BITS
        if coeff(h,r):terms.append((j,r))
    return d,b%2**BITS,terms

def check_large():
    assert pow(4,18,37)==1
    assert max(OFFSETS)<2**BITS and (36+37*max(OFFSETS))//12<2**BITS
    for e in range(9,27):
        d,b,terms=moment(e, OFFSETS[e%18]);assert len(terms)%2==1
        assert (d,b,terms)==moment(e+18, OFFSETS[e%18])
        print('moment',e,OFFSETS[e%18],d,b,terms)

def poly_mod(a,b):
    while a and a.bit_length()>=b.bit_length():
        a^=b<<(a.bit_length()-b.bit_length())
    return a

def irreducible(p,m):
    return p.bit_length()==m+1 and all(poly_mod(p,b)!=0 for d in range(1,m//2+1) for b in range(1<<d,1<<(d+1)))

def mul(a,b,p,m):
    c=0
    for _ in range(m):
        if b&1:c^=a
        b>>=1;a<<=1
        if a>>m:a^=p
    return c

def power(a,k,p,m):
    r=1
    while k:
        if k&1:r=mul(r,a,p,m)
        a=mul(a,a,p,m);k>>=1
    return r

def trace(y,e,p):
    t=0
    for _ in range(e):
        t^=y;y=power(y,4,p,2*e)
    return t

def simplified(y,e,p):
    t=trace(y,e,p);z=y^t
    return t^z^power(z,13,p,2*e)^power(z,37,p,2*e)

def qm(a,b,x,p,m):
    """Product modulo Z^4+Z+x; coefficients from low degree to high."""
    c=[0]*7
    for i in range(4):
        for j in range(4):c[i+j]^=mul(a[i],b[j],p,m)
    for i in range(6,3,-1):
        c[i-3]^=c[i]
        c[i-4]^=mul(x,c[i],p,m)
    return c[:4]

def original(x,e,p):
    n=3+2*4**2+4**(e-1)+4**(e+1)
    a=[0,1,0,0];r=[1,0,0,0]
    while n:
        if n&1:r=qm(r,a,x,p,2*e)
        a=qm(a,a,x,p,2*e);n>>=1
    return r[3]

SMALL=[(4,283,4,33,243),(6,4105,101,128,1042),(7,16417,206,430,3825),(8,65579,79,345,53759)]

def check_small():
    for e,p,a,b,out in SMALL:
        assert irreducible(p,2*e)
        assert a!=b and simplified(a,e,p)==simplified(b,e,p)==out
        assert original(power(a,4,p,2*e),e,p)==original(power(b,4,p,2*e),e,p)==out
        print('collision',e,p,a,b,'original inputs',power(a,4,p,2*e),power(b,4,p,2*e),'output',out)
    e=5;p=1033
    assert irreducible(p,2*e)
    vals=[simplified(y,e,p) for y in range(4**e)]
    assert sorted(vals)==list(range(4**e))
    assert all(original(power(y,4,p,2*e),e,p)==v for y,v in enumerate(vals))
    print('full e=5 original defining identity and permutation PASS',len(vals))

if __name__=='__main__':
    check_large();check_small();print('Q6.5 q=4 exact certificate PASS')
