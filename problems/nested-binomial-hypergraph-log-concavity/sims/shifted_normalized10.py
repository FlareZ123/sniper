#!/usr/bin/env python3
"""Exact finite residuals for even-uniformity normalized shifted LC.
Uses the literal generating function, not the proof's recurrence.
Integer packing is an exact nonnegative convolution: the base exceeds
max(P)*2**W, so there is no carry between coefficient positions.
"""
from math import comb
import argparse

def threshold(d):
    t=8
    while 3*t*t < 8*(d-1)*(t+18) or 7*t*t < 8*(d-1)*(3*d*d+7): t+=2
    return t

def coefficients(t,d):
    E=t*(d-1); W=t*d+1
    p=[comb(comb(n+t,t),d) for n in range(E+1)]
    width=(max(p).bit_length()+W+8)//8
    base=lambda a:int.from_bytes(b''.join(x.to_bytes(width,'little') for x in a),'little')
    pp=base(p)
    even=base([comb(W,k) if k%2==0 else 0 for k in range(E+1)])
    odd=base([comb(W,k) if k%2 else 0 for k in range(E+1)])
    length=width*(E+1)
    mask=(1<<(8*length))-1
    u=((pp*even)&mask).to_bytes(length,'little')
    v=((pp*odd)&mask).to_bytes(length,'little')
    return [int.from_bytes(u[i:i+width],'little')-int.from_bytes(v[i:i+width],'little')
            for i in range(0,length,width)]

def literal_small(t,d):
    E=t*(d-1); W=t*d+1
    return [sum((-1)**j*comb(W,j)*comb(comb(n-j+t,t),d) for j in range(n+1)) for n in range(E+1)]

def verify(t,d):
    E=t*(d-1); m=t
    while comb(m,t)<d: m+=1
    s=m-t; h=coefficients(t,d)
    assert h==h[::-1], (t,d,'symmetry')
    assert all(v==0 for v in h[:s]+h[E-s+1:]), (t,d,'outside')
    assert all(v>0 for v in h[s:E-s+1]), (t,d,'positive support')
    for k in range(s+1,E-s):
        assert h[k]*h[k]*k*(E-k)>h[k-1]*h[k+1]*(k+1)*(E-k+1), (t,d,k,'strict normalized LC')
    return max(0,E-2*s-1)

def main():
    p=argparse.ArgumentParser(); p.add_argument('--max-d',type=int,default=12); args=p.parse_args()
    for t in (2,4,6,8):
        for d in (2,3,4,5): assert coefficients(t,d)==literal_small(t,d)
    rows=0; margins=0
    for d in range(3,args.max_d+1):
        T=threshold(d); count=0; checks=0
        for t in range(4,T,2):
            checks+=verify(t,d); count+=1
        rows+=count; margins+=checks
        print(d,T,count,checks,flush=True)
    print('PASS',rows,'finite pairs;',margins,'strict normalized margins; 16 literal comparisons',flush=True)

if __name__=='__main__': main()
