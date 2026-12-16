#!/usr/bin/env python3
"""Exact integer certificates for positive-spine polarity obstructions."""
from math import comb

def ceildiv(a,b):
    return -(-a//b)

def balanced_margin(q,w,t):
    v=q*q+q+1
    k=q+1
    return max(ceildiv(2*h*(k*t-v)-t*(t-1),h*(h-1))-w*t
               for h in range(2,k+1))

def check_balanced(q,w,lo,hi):
    k=q+1
    assert comb(w,2)>=k and w+1<k
    v=q*q+q+1
    margins=[balanced_margin(q,w,t) for t in range(lo,hi+1)]
    assert min(margins)>0
    assert v-1-(k-1)*v<0
    print('balanced PG',q,'marks',w,'trace interval',lo,hi,
          'min margin',min(margins),'order',(k+2)*v+2)

def random_cert(v,k,b,r,w,lo,hi,polys):
    assert comb(w,2)>=k
    D=comb(k,w)
    f=[0,0]+[((D**256)//((D-comb(k-j,w) if k-j>=w else D)**256)).bit_length()-1
              for j in range(2,k+1)]
    for A,B,C in polys:
        assert all(A+B*j+C*j*j<=4*f[j] for j in range(k+1))
    from fractions import Fraction
    terms=[]
    for t in range(lo,hi+1):
        n=max(A*b+(B+C)*r*t+C*t*(t-1) for A,B,C in polys)
        # Sum of 4 f_j >= n, so probability <= 2^(-n/1024).
        # Round n/1024 down, use exact integer upper bound.
        terms.append(Fraction(comb(v,t), 1 << (n//1024)))
    total=sum(terms)
    assert total<1
    assert v-1-(k-1)*b<0
    print('random design',v,k,b,'marks',w,'trace interval',lo,hi,
          'expected bad traces <',float(total),'order',v+(k+1)*b+2)

if __name__=='__main__':
    check_balanced(73,13,150,298)
    check_balanced(59,12,170,170)
    random_cert(2809,53,2862,54,11,98,194,
                [(-1276,1536,-260),(-664,771,-107)])
    random_cert(2257,48,2257,48,11,126,126,[(-588,684,-96)])
    print('PASS')
