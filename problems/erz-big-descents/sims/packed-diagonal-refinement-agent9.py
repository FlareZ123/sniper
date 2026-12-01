#!/usr/bin/env python3
"""Certifies D>0 for 2<=d<=32,d!=4,a>=10, 0<k<=K(a)."""
from math import factorial, prod
from time import perf_counter

def cert(d,A=10):
    M=factorial(2*d+2)
    specs=((d-1,0,1,1),(d+1,-1,0,0),(d-2,0,0,2))
    # K(a)=(81a^2+32a-60)/20; shifted polynomial has positive coefficients.
    KB=81*(A+1)**2+32*(A+1)-60
    def bnd(m,o,p,c):
        return sum((M//factorial(2*j+p))*prod(abs(A+o+j-i)+1 for i in range(2*j+p))*(factorial(m)//factorial(m-j))*40**j*prod(KB+40*(c+i) for i in range(m-j)) for j in range(m+1))
    bf,bl,br=[bnd(*s) for s in specs]
    bound=40*d*(d+1)*bf*bf+(d-1)*bl*br
    width=(bound.bit_length()+2+7)//8; B=1<<(8*width)
    stride=4*d-1; Z=B; X=1<<(8*width*stride)
    a=A+Z; K=81*a*a+32*a-60
    def val(m,o,p,c):
        rise=[1]
        for i in range(m):rise.append(rise[-1]*(K*X+20*(c+i)*(1+X)))
        return sum((M//factorial(2*j+p))*prod(a+o+j-i for i in range(2*j+p))*(factorial(m)//factorial(m-j))*rise[m-j]*(20*(1+X))**j for j in range(m+1))
    F,L,R=[val(*s) for s in specs]
    P=20*d*(d+1)*(1+X)*F*F-(d-1)*L*R
    assert P>0
    D=2*d-1
    raw=P.to_bytes(width*stride*(D+1),'little')
    assert all(v<128 for v in raw[width-1::width]), (d,A,'negative coefficient')
    assert raw[D*stride*width:D*stride*width+width].strip(b'\0')
    return len(raw), width
if __name__=='__main__':
 import sys
 start=perf_counter()
 lo,hi=map(int,sys.argv[1:]) if len(sys.argv)>1 else (2,32)
 for d in range(lo,hi+1):
  if d!=4:print(d,*cert(d),round(perf_counter()-start,3),flush=True)
