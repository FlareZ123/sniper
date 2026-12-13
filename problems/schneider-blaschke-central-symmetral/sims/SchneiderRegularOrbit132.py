#!/usr/bin/env python3
"""Exact Weyl-volume and brightness ratios for the two-orbit family.
Only the Python standard library is needed. The chamber integral is a
polynomial; its derivative is computed by dual-number multiplication,
including at t=+/-1/7 where a triangle collapses.
"""
from fractions import Fraction as F
from math import comb, factorial

def mul(a,b): return (a[0]*b[0], a[1]*b[0]+a[0]*b[1])
def power(a,k):
    out=(F(1),F(0))
    for _ in range(k): out=mul(out,a)
    return out
def I(m,t):
    total=[F(0),F(0)]; n=3*m+2
    for i in range(m+1):
        for j in range(m+1):
            coeff=F(comb(m,i)*comb(m,j)*factorial(i+j)*factorial(3*m-i-j),12*4**(i+j)*factorial(n))*F(2,7)**(m-j)
            term=mul(power((1+t,F(1)),i+j+1),power((F(1,7)-t,F(-1)),m+1))
            term=mul(term,power((F(1,7)+t,F(1)),m-i))
            total[0]+=coeff*term[0];total[1]+=coeff*term[1]
    return tuple(total)
def volume(m,t):
    a,b=I(m,t);c,d=I(m,-t);return a+c,b-d
def brightness(m,t):
    n=3*m+2;v,d=volume(m,t);v0,_=volume(m,F(0));return (n*v-t*d)/(n*v0)
expected={1:(F(3405,3664),F(168,229)),2:(F(2569149,3044288),F(24768,47567)),4:(F(39261854570193,58557544321024),F(189444096,752435551)),8:(F(333999609145421186336325183,851907358695141158502268928),F(2790083721657581568,50777635496565172583))}
for m,(c1,c2) in expected.items():
    assert brightness(m,F(0))==1
    assert brightness(m,F(1,14))==brightness(m,F(-1,14))==c1
    assert brightness(m,F(1,7))==brightness(m,F(-1,7))==c2
    assert 0<c2<c1<1
    print(f'm={m}, dimension={3*m+2}, c(1/14)={c1}, c(1/7)={c2}')
print('All exact checks passed.')
