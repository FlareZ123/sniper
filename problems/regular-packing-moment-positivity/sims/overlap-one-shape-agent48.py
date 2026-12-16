#!/usr/bin/env python3
"""Exact negative Hankel witness for symmetric gamma normalization.
Fixed-point operations only propose a polynomial; the final quadratic form
is evaluated over integers, so approximate recurrence errors cannot certify
an incorrect sign.
"""
from fractions import Fraction
import sys

def moments(N,c=3):
    f=[1];a=[1]
    for j in range(1,N+1):
        g=[(j*(c+2)-h)*x for h,x in enumerate(f)]
        gg=list(reversed(g))+[0]
        for _ in range(c):
            t=0
            for k,x in enumerate(gg):
                t+=x;gg[k]=t
        f=[(h+1)*gg[j-h] for h in range(j+1)]
        a.append(sum(f))
    return a

def witness(shape=Fraction(164,125), N=240, shift=1, bits=6000, c=3, scale=16):
    P=1<<bits
    a=moments(2*N+shift+2,c)
    numer=[1];denom=[1]
    for i in range(len(a)-1):
        numer.append(numer[-1]*shape.denominator**2)
        denom.append(denom[-1]*(shape.numerator+i*shape.denominator)**2*scale)
    mm=[P*a[i]*numer[i]//denom[i] for i in range(len(a))]
    cur=mm[shift:];prev=None
    poly=[P];old=[]
    for k in range(N):
        if cur[0]<0:
            K=2*k+shift; dd=denom[K]
            ints=[a[i]*numer[i]*(dd//denom[i]) for i in range(K+1)]
            pp=[0]*(2*k+1)
            for i,x in enumerate(poly):
                pp[2*i]+=x*x
                for j in range(i):
                    pp[i+j]+=2*x*poly[j]
            Q=sum(x*ints[i+shift] for i,x in enumerate(pp))
            assert Q<0, 'approximate candidate did not pass exact check'
            print('c=',c,'shape=',shape,'shift=',shift,'degree=',k,
                  'bits=',bits,'scaled integer form sign=',-1,
                  'abs bits=',(-Q).bit_length(),flush=True)
            return k
        if cur[0]==0:
            raise ValueError('zero fixed-point pivot')
        alpha=cur[1]*P//cur[0] - (prev[1]*P//prev[0] if k else 0)
        beta=cur[0]*P//prev[0] if k else 0
        nxt=[cur[j+2]-alpha*cur[j+1]//P-(beta*prev[j+2]//P if k else 0)
             for j in range(len(cur)-2)]
        p=[0]*(len(poly)+1)
        for j,x in enumerate(poly):
            p[j+1]+=x;p[j]-=alpha*x//P
        for j,x in enumerate(old):
            p[j]-=beta*x//P
        prev,cur=cur,nxt;old,poly=poly,p
    print('no candidate',shape,N,shift,bits,flush=True)
    return None

if __name__=='__main__':
    shape=Fraction(sys.argv[1]) if len(sys.argv)>1 else Fraction(164,125)
    N=int(sys.argv[2]) if len(sys.argv)>2 else 240
    shift=int(sys.argv[3]) if len(sys.argv)>3 else 1
    bits=int(sys.argv[4]) if len(sys.argv)>4 else 6000
    k=witness(shape,N,shift,bits)
    if len(sys.argv)==1:
        assert k==225
