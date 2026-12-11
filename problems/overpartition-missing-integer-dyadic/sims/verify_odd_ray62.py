#!/usr/bin/env python3
"""Exact ancillary check of the odd-ray mod-32 theorem. Python stdlib only."""
from math import isqrt
from array import array
import argparse

def sieve(limit):
    d = array('H', [0]) * (limit+1)
    for a in range(1, limit+1):
        for b in range(a, limit+1, a): d[b] += 1
    return d

def square(m): return isqrt(m)**2 == m

def C(N,d): return sum((-1 if u%2 else 1)*d[N-u*u] for u in range(1,isqrt(N-1)+1))
def S(N,d): return sum(d[N-u*u] for u in range(1,isqrt(N-1)+1,2))
def T(N,d): return sum(d[(N-u*u)//((N-u*u)&-(N-u*u))] for u in range(1,isqrt(N-1)+1))
def R(M): return sum(square(M-2*y*y) for y in range(1,isqrt((M-1)//2)+1))
def H(N): return sum(square(N-x*x) and x*x < N-x*x for x in range(1,isqrt(N-1)+1))
def sig(N): return sum(a + (N//a if a*a != N else 0) for a in range(1,isqrt(N)+1) if N%a == 0)
def A(N): return 0 if not square(N) else (-1 if isqrt(N)%2 else 1)
def delta(N,d): return (sum(d[x]*d[N-x] for x in range(1,N))-sig(N)+d[N])//2

def m_coeff(N,d): return (2*A(N)+4*d[N]+8*C(N,d)+16*delta(N,d))%32

def product(limit):
    p=[0]*(limit+1);p[0]=1
    for j in range(1,limit+1):
        for x in range(limit,j-1,-1): p[x]=(p[x]+3*p[x-j])%32
        for x in range(j,limit+1): p[x]=(p[x]-p[x-j])%32
    return p

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--limit',type=int,default=1<<18);parser.add_argument('--odd-max',type=int,default=63);args=parser.parse_args()
    d=sieve(args.limit); prod=product(256)
    for N in range(1,257): assert m_coeff(N,d)==prod[N],(N,m_coeff(N,d),prod[N])
    checked=0; periodic=0; least={2:0,4:0,8:0}; paired=0
    for M in range(1,args.odd_max+1,2):
        D=d[M];r=R(M);n0=max(2,(M-1).bit_length());vals={}
        for n in range(0, args.limit.bit_length()):
            N=(1<<n)*M
            if N>args.limit:break
            if n>=1:
                assert (2*delta(N,d)-n*n*D*D-(n+1)*D-sig(M)-2*H(N))%4==0,(M,n,'delta')
            assert T(N,d)%2==(r+(n%2)*D)%2,(M,n,'T')
            if n>=3:
                exceptions=sum(M>2**(n-2)*a*a for a in range(1,M+1) if M%a==0)
                assert S(N,d)%4==2*((D+exceptions)%2),(M,n,'S')
            if n>=n0:
                vals[n]=m_coeff(N,d)
            if 4*N<=args.limit:
                assert C(4*N,d)==C(N,d)-S(4*N,d)+2*S(N,d)+2*T(N,d),(M,n,'C recurrence')
                assert T(4*N,d)==T(N,d)+S(4*N,d),(M,n,'T recurrence')
                paired+=1
        for n,v in vals.items():
            if n+2 in vals:
                assert (vals[n+2]-v)%32==(8*D+16*r+16*(n%2)*D)%32,(M,n,'step')
                assert (C((1<<(n+2))*M,d)-C((1<<n)*M,d))%4==2*((r+(n%2)*D-D)%2),(M,n,'C step')
                checked+=1
            if n+8 in vals:
                assert vals[n+8]==v,(M,n,'period8')
                periodic+=1
        if len(vals)>=8:
            a=[vals[n] for n in range(n0,n0+8)]
            p=next(p for p in (1,2,4,8) if all(a[i]==a[(i+p)%8] for i in range(8)))
            if square(M):assert p==8
            elif (D//2+r)%2:assert p==4
            elif D%4==2:assert p==2
            else:assert p<=2
            if p>1:least[p]+=1
    print('PASS product_256',len(prod)-1,'exact_rescaling',paired,'step2',checked,'period8',periodic,'least_period_counts',least)
if __name__=='__main__':main()
