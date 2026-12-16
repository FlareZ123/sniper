#!/usr/bin/env python3
"""Independent exact weak-map derivative checks for arbitrary separated edge blocks."""
from fractions import Fraction as Q
from math import comb

def applyK(f):
    m=len(f);x=m+1
    suffix=sum((x-j)*v for j,v in enumerate(f,1));prefix=0;g=[]
    for i,v in enumerate(f,1):
        prefix+=i*v;suffix-=(x-i)*v
        g.append((x-i)*prefix+i*suffix)
    return g

def edge(f,sgn):
    if sgn<0:return edge(f[::-1],1)[::-1]
    g=[];s=0
    for v in f:s+=v;g.append(s)
    return g

def count(m,a,b,c,sgn):
    f=[1]*m
    for _ in range(a):f=applyK(f)
    f=edge(f,1)
    for _ in range(b):f=applyK(f)
    f=edge(f,sgn)
    for _ in range(c):f=applyK(f)
    return sum(f)

def value_deriv_minus3(values):
    v=Q(0);w=Q(0);h=Q(0);k=0
    while values:
        q=(-1)**k*comb(k+2,2)
        v+=values[0]*q;w-=values[0]*q*h
        values=[b-a for a,b in zip(values,values[1:])]
        k+=1;h+=Q(1,k+2)
    return v,w

def main(D):
    r=[Q(1)]
    for j in range(1,D+2):r.append(r[-1]*Q(2*j,2*j+1))
    # Rational part of p'_j(2); omitted -j*pi/4 cancels in M'.
    g=[sum(Q(j-k+2,2)*r[k]/2**k for k in range(j+1)) for j in range(D+1)]
    checks=0
    for d in range(3,D+1):
        n=3*d+3
        for b in range(1,d-1):
            same=-sum(r[j]/2**j for j in range(b+1,d+1))-r[d+1]/2**d
            assert same<0
            for a in range(1,(d-b)//2+1):
                c=d-a-b
                opposite=2*(g[d]+g[b]-g[a+b]-g[b+c])-same
                assert opposite>sum(r[j]/2**j for j in range(a+b+1,d+1))+r[d+1]/2**d>0
                for sgn,pred in [(1,same),(-1,opposite)]:
                    vals=[count(m,a,b,c,sgn) for m in range(n+1)]
                    v,w=value_deriv_minus3(vals)
                    assert v==0 and -4*(-1)**n*w==pred,(a,b,c,sgn,w,pred)
                    checks+=1
    print('independent exact interpolated values and derivatives',checks,'all passed')
if __name__=='__main__':
    import sys;main(int(sys.argv[1]) if len(sys.argv)>1 else 16)
