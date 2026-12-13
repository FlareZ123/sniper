#!/usr/bin/env python3
"""Exact quadratic transfer construction for higher dihedral source valuations."""
from itertools import product

def v2(n):
    assert n>0
    return (n & -n).bit_length()-1

def gadget():
    m=[[0,0],[0,0]]
    for c,a,b,d,e in product(range(2),repeat=5):
        if a*b==0 and a*c==d*e:
            m[c][b^d]+=1
    assert m==[[5,4],[3,4]]
    return m

def counts(t,r):
    # Number of inputs/blocks at state c_i, q' zero.
    M=gadget()
    u=(1,0)
    for _ in range(t):
        u=tuple(sum(u[i]*M[i][j] for i in range(2)) for j in range(2))
    A=sum(u)
    assert 7*A==8**(t+1)-1 and A%2==1
    N=2**(3*t+2+2*r)
    S=2**(r+1)*A
    N0=(N+S)//2
    c=2*t+1
    return 2**c*N0,2**c*(N-N0)

def direct(t,r):
    N=[0,0]
    for x in product(range(2),repeat=4*t+2+2*r):
        a0,e0=x[:2];c=a0;q0=a0*e0
        for i in range(t):
            a,b,d,e=x[2+4*i:6+4*i]
            if a*b or a*c!=d*e:break
            c=b^d
        else:
            for i in range(r):
                j=2+4*t+2*i;q0^=x[j]*x[j+1]
            N[q0]+=1
    return tuple(n*2**(2*t+1) for n in N)

def target(s):
    assert s>=2
    t,r=divmod(s-2,3)
    b0,b1=counts(t,r)
    ell=s-1-t
    assert v2(b0)==ell and v2(b0+b1)==s+ell
    I=2**s*b0+b0+b1
    bad=2**(2*s-1)*b0*b0
    h=I*I-bad
    assert v2(h)==4*s-3-2*t
    assert s+1+(4*t+2+2*r)+(2*t+1)==3*s
    return s,t,r,b0,b1,I,h,v2(h)

if __name__=='__main__':
    for t in range(3):
        for r in range(3):
            assert direct(t,r)==counts(t,r)
    for s in range(2,31):
        row=target(s)
        print('s=%d t=%d r=%d b0=%d b1=%d I=%d Hom=%d valuation=%d'%row)
