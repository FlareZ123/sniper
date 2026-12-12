#!/usr/bin/env python3
"""Exact scalar certificate for uniform BGGH at every prime p>=13.
Only integer/Fraction arithmetic; no float, optimizer, or set enumeration.
The manuscript proves all reductions and the unbounded p>=29 inequalities.
"""
from fractions import Fraction as Q
from math import isqrt, factorial

SMALL = ((13,360,540),(17,412,980),(19,435,1250),(23,479,1900))

def F(m):
    return (m+1)**2//4+1

def H(p,t):
    if t<=p-1:
        return 1+t*(t+1)//2
    if t<=p+1:
        return (p*p+1)//2
    return min(t*(t+1)//2,(p**3+1)//2)

def lam(p,c):
    q,s=divmod(c,p-2)
    return 1+(p-2-s)*(H(p,q)-1)+s*(H(p,q+1)-1)

def exp_lo(x,n):
    return sum((x**j/factorial(j) for j in range(n+1)),Q(0))

def clog(n,d=1):
    return ((n+d-1)//d-1).bit_length()

def check():
    assert exp_lo(Q(81,25),15)>25
    assert exp_lo(Q(7,10),3)>2
    t=Q(269,50)
    assert t*t<29
    assert Q(784,625)*t*t/(1+Q(104,75)*t)-Q(7,5)/t>4
    assert Q(784,625)*16/(1+Q(8,5)*2)-Q(7,80)>4
    sparse=dense=0
    for p,s,m0 in SMALL:
        assert s*s<=10000*p
        assert m0*m0<p**5
        x=Q(49*(s-100)*m0,10*s*p*p)
        assert exp_lo(x,40)>Q((m0+2)**2,4)
        sp=0
        for m in range(2*p-1,m0):
            for a in range(1,isqrt(4*p-5)):
                b=max((p+1)//2,F(a))
                if b>=p or 2**a<(p+1)//2:
                    continue
                assert b*lam(p,m-a)>=F(m),(p,m,a,'sparse')
                sp+=1
        sparse+=sp
        print('sparse',p,sp)
        for d in (3,4):
            M=p**d; count=0
            for m in range(1,isqrt(4*M)+1):
                if F(m)<=(M+1)//2:
                    continue
                D=min(M-1,F(m)-1)
                k1=clog(M-1)
                k2=clog((M-1)*D,M-D)
                A=min(14*p*p*k1,7*p*p*k2) # E <= A/98
                u=(5*A+98*m-1)//(98*m)
                W=sum(max(0,u-r*r)**2 for r in range(-(p//2),p//2+1))
                V=98*m*u-A
                assert V>0 and V*V>98**2*W*(m+4*(p-2)*sum(p**i for i in range(d-1))),(p,d,m,'collision')
                assert p*lam(p,m-(2*p-1))>=F(m),(p,d,m,'dense product')
                count+=1
            dense+=count
            print('dense',p,d,count)
    print('PASS uniform prime certificate',sparse,'sparse rows,',dense,'dense rows')

if __name__=='__main__':
    check()
