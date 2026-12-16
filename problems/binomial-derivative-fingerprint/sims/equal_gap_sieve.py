#!/usr/bin/env python3
"""Exact equal-gap fingerprint obstruction, no external dependencies."""
from math import prod
import sys

def mul2(p,a,b,c):
    out=[0]*(len(p)+2)
    for i,x in enumerate(p):
        out[i]+=a*x;out[i+1]+=b*x;out[i+2]+=c*x
    return out

def poly(m,D2):
    # All factors multiplied by 2, D=D2/2.
    c=2*m-1;L=[1];R=[1]
    for i in range(m):
        q=i*(2*m-1-i);t2=m-1-2*i
        L=mul2(L,2*q+2*m*t2+D2,2*c+t2,2)
        R=mul2(R,2*q,2*c,2)
    F=[a-b for a,b in zip(L,R)]
    while F and F[-1]==0:F.pop()
    return F

def shift_positive(p,a):
    q=[]
    for c in reversed(p):
        r=[0]*(len(q)+1)
        for i,v in enumerate(q):r[i]+=a*v;r[i+1]+=v
        r[0]+=c;q=r
    return min(q)>0

def positive_factors(m,a,D2):
    c=2*m-1
    return all(2*a*a+(2*c+m-1-2*i)*a+2*i*(2*m-1-i)+2*m*(m-1-2*i)+D2>0
               for i in range(m))

def cutoff(m):
    D2=(m*m-1)//12
    p=poly(m,D2);q=poly(m,D2+1)
    assert p[-1]<0<q[-1]
    p=[-x for x in p];A=1
    while not(positive_factors(m,A,D2) and shift_positive(p,A) and shift_positive(q,A)):
        A*=2
    return A,D2

def scan(m,A):
    hits=[]
    for a in range(1,A):
        lo=m;hi=a+2*m
        rhs=prod(range(a,a+2*m))
        while hi-lo>1:
            r=(lo+hi)//2
            lhs=prod((r-i)*(a+r+1+i) for i in range(m))
            if lhs<rhs:lo=r
            else:hi=r
        for r in {lo,hi}:
            if prod((r-i)*(a+r+1+i) for i in range(m))==rhs:
                hits.append((a,r))
    return hits

def main():
    maximum=int(sys.argv[1]) if len(sys.argv)>1 else 100
    total=0;allhits=[]
    for m in range(2,maximum+1):
        A,D2=cutoff(m)
        hits=scan(m,A)
        total+=A-1;allhits.extend((m,a,r) for a,r in hits)
        print(m,A,D2,hits,flush=True)
    print('finite a values',total,'collisions',allhits)
    if maximum<=100:assert not allhits

if __name__=='__main__':main()
