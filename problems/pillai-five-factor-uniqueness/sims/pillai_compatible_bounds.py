#!/usr/bin/env python3
"""Exact compatible-prime minima and global low-quotient task generation.
Usage: python pillai_compatible_bounds.py minima
       python pillai_compatible_bounds.py K EVEN_UPPER > tasks.txt
No n cutoff. A resource error aborts rather than excluding a branch.
"""
from bisect import bisect_left, bisect_right
from fractions import Fraction
from math import gcd, isqrt, prod
import sys

def nextprime(n):
    p=max(2,n+1)
    while True:
        if all(p%d for d in range(2,isqrt(p)+1)):
            return p
        p+=1

def compatible(A,B,p,c=1):
    return B%p!=0 and gcd(A*c,2*p-1)==1

def minimum(k,ratio):
    ps=[]; A=B=1; p=1
    while len(ps)<k:
        p=nextprime(p)
        if compatible(A,B,p):
            ps.append(p); A*=p; B*=2*p-1
    best=tuple(ps); aa=A; bb=B; nodes=0
    def improves(A,B):
        return B*aa<bb*A if ratio else A<aa
    def dfs(ps,A,B,lo):
        nonlocal best,aa,bb,nodes
        nodes+=1; r=k-len(ps)
        if not r:
            if improves(A,B): best,aa,bb=ps,A,B
            return
        p=nextprime(lo-1)
        while improves(A*p**r,B*(2*p-1)**r):
            if compatible(A,B,p):
                Q=R=1; got=0; q=p
                while got<r:
                    if compatible(A,B,q):
                        Q*=q; R*=2*q-1; got+=1
                    q=nextprime(q)
                if not improves(A*Q,B*R): return
                dfs(ps+(p,),A*p,B*(2*p-1),p+1)
            p=nextprime(p)
    dfs((),1,1,2)
    return (Fraction(bb,aa) if ratio else aa),best,nodes

def sieve(cap):
    s=bytearray(b'\x01')*(cap+1); s[:2]=b'\x00\x00'
    for p in range(2,isqrt(cap)+1):
        if s[p]: s[p*p:cap+1:p]=b'\x00'*((cap-p*p)//p+1)
    return [p for p in range(2,cap+1) if s[p]]

def tasks(k,c,P):
    records=[]; maxcap=0
    def dfs(A,B,r,ps,lo):
        nonlocal maxcap
        if ps and ps[0]>2 and c%8!=2: return
        if ps and ps[0]==2 and c>=3*2**(k-2): return
        if ps and c%3==0 and ps[0]!=3: return
        if gcd(c,B)>1: return
        D=(B<<r)-c*A
        if D<=0: return
        Q=R=1; got=0; first=None
        for i in range(lo,len(P)):
            q=P[i]
            if not compatible(A,B,q,c): continue
            if first is None: first=q
            Q*=q; R*=2*q-1; got+=1
            if got==r: break
        if got!=r: raise RuntimeError('insufficient prime lookahead')
        if B*R>=c*A*Q: return
        if r==2:
            if 4*B*B-D*(B+1)>0: records.append((ps,A,B,D))
            return
        low=max(first,(B<<(r-1))//D+1)
        high=(r*(B<<(r-1))-1)//D
        if low>high: return
        def ok(q): return B*(2*q-1)**r<c*A*q**r
        if not ok(low): return
        a,b=low,high+1
        while a+1<b:
            m=(a+b)//2
            if ok(m): a=m
            else: b=m
        high=a; maxcap=max(maxcap,high)
        if high>P[-1]: raise RuntimeError(('prefix sieve too small',high,ps))
        for i in range(bisect_left(P,low,lo),bisect_right(P,high)):
            q=P[i]
            if compatible(A,B,q,c): dfs(A*q,B*(2*q-1),r-1,ps+(q,),i+1)
    dfs(1,1,k,(),0)
    return records,maxcap

if __name__=='__main__':
    if sys.argv[1:] == ['minima']:
        for k in range(1,20):
            a,ap,an=minimum(k,False); b,bp,bn=minimum(k,True)
            assert prod(ap)==a and Fraction(prod(2*p-1 for p in bp),prod(bp))==b
            print(k,a,','.join(map(str,ap)),b,','.join(map(str,bp)),an,bn)
    else:
        k,upper=map(int,sys.argv[1:]); assert k>=2 and upper%2==0
        ratio,_,_=minimum(k,True)
        lower=2*(ratio.numerator//(2*ratio.denominator)+1)
        P=sieve(10**7); total=0; maxcap=0
        for c in range(lower,min(upper,2**k-2)+1,2):
            rs,mx=tasks(k,c,P); total+=len(rs); maxcap=max(maxcap,mx)
            if rs: print('C',k,c,'tasks',len(rs),'maxprefix',mx,file=sys.stderr)
            for ps,A,B,D in rs:
                print(k,c,A,B,D,ps[-1],','.join(map(str,ps)))
        print('TOTAL',k,lower,upper,total,maxcap,file=sys.stderr)
