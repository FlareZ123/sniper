#!/usr/bin/env python3
"""Exact positivity certificate for odd tiling diagonals, small slack.
For each integer d>=2, verifies d(d+1) F^2-(d-1) L R>0
for real a>=3, 0<k<=4a^2, after clearing denominators and
homogenizing k=4a^2 x/(1+x). Polynomial coefficients are packed
as signed radix digits with a proven absolute coefficient bound.
"""
from math import factorial, prod
from time import perf_counter

def cert(d,A=3):
    M=factorial(2*d+2)
    specs=((d-1,0,1,1),(d+1,-1,0,0),(d-2,0,0,2))
    def bnd(m,o,p,c):
        return sum((M//factorial(2*j+p))*prod(abs(A+o+j-i)+1 for i in range(2*j+p))*(factorial(m)//factorial(m-j))*2**j*prod(4*(A+1)**2+2*(c+i) for i in range(m-j)) for j in range(m+1))
    bf,bl,br=[bnd(*s) for s in specs]
    bound=2*d*(d+1)*bf*bf+(d-1)*bl*br
    width=(bound.bit_length()+2+7)//8
    B=1<<(8*width)
    stride=4*d-1 # max degree in z is 4d-2
    Z=B; X=1<<(8*width*stride)
    a=A+Z
    def val(m,o,p,c):
        rise=[1]
        for i in range(m):rise.append(rise[-1]*(4*a*a*X+(c+i)*(1+X)))
        sum_=0
        for j in range(m+1):
            v=prod(a+o+j-i for i in range(2*j+p))
            sum_+=(M//factorial(2*j+p))*v*(factorial(m)//factorial(m-j))*rise[m-j]*(1+X)**j
        return sum_
    F,L,R=[val(*s) for s in specs]
    P=d*(d+1)*(1+X)*F*F-(d-1)*L*R
    assert P>0
    D=2*d-1
    raw=P.to_bytes(width*stride*(D+1),'little')
    # Balanced-radix coefficients have magnitude < B/2. If every
    # unsigned digit is below B/2, uniqueness of balanced digits
    # proves that these are the actual nonnegative coefficients.
    assert all(v<128 for v in raw[width-1::width]), (d,A,'negative coefficient')
    assert raw[D*stride*width:D*stride*width+width].strip(b'\0')
    return len(raw), width
if __name__=='__main__':
    import sys
    upper=int(sys.argv[1]) if len(sys.argv)>1 else 31
    start=perf_counter()
    for d in range(2,upper+1):
        size,w=cert(d)
        print(d,size,w,round(perf_counter()-start,3),flush=True)
