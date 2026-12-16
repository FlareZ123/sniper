#!/usr/bin/env python3
"""Exact finite part of complete-converse-agent30.md. Python 3, no dependencies."""
from collections import Counter
from functools import lru_cache
from math import isqrt

def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))
def power(p,n):
    b=1
    while b<n: b*=p
    return b

def prime_intervals():
    N=500000
    s=bytearray(b'\x01')*(N+1)
    s[:2]=b'\x00\x00'
    for p in range(2,isqrt(N)+1):
        if s[p]: s[p*p::p]=b'\x00'*((N-p*p)//p+1)
    P=[p for p in range(37,N+1) if s[p]]
    assert P[0]==37
    C=[(p,q) for p,q in zip(P,P[1:]) if p<=396738]
    assert C[-1][1]>396738
    assert all(20*q<=23*p for p,q in C)
    assert len(C)==33597
    print("Prime interval certificate:",len(C),C[-1])

def rank_certificate(A,D):
    S=D-A+1; m=S+1
    if 2*S>=3*A:return False
    for l in range(D,max(A,3*S//2,m-1),-1):
        if prime(l):
            h=l-m
            if h>=0 and (h+2)*l*A<=1+2**(h+1)*D:return True
    return False

def quotient_bound(A,D):
    n=(D-A+11)//4 if A>=16 else (D-A+7)//3
    for l in range(D//2,max(A-1,n-1),-1):
        if prime(l):
            h=l-n
            if (h+2)*l*A<=1+2**h*D:return True
    return False

@lru_cache(None)
def partitions(s,lo,hi):
    if s==0:return ((),)
    return tuple((v,)+r for v in range(lo,min(hi,s)+1)
                 for r in partitions(s-v,v,hi))

def groups(a,q):
    b=a[:-1].count(2);rest=[v for v in a[:-1] if v!=2]
    k=q.bit_length()-1
    if any(v>q for v in rest):return
    def rec(rem,i,cur):
        if i==1:
            yield sorted(cur+[2]*rem+rest);return
        for j in range(rem//i+1):
            yield from rec(rem-j*i,i-1,cur+[2**i]*j)
    yield from rec(b,k,[])

def systematic(a,D):
    A=a[-1];Q=D+1
    for q,p in [(2,2),(3,3),(4,2),(5,5),(7,7),(8,2),(9,3),(11,11),(13,13)]:
        if not a[-2]<=q<=A:continue
        for G in groups(a,q):
            g=len(G);B=power(p,max(q,g))
            while B<=Q:
                if all(B*v<=1+2**(B-g+i-1)*D for i,v in enumerate(G,1)):
                    return True
                B*=p
    return False

def quotient(a,D):
    m,A=len(a),a[-1]
    return any(prime(l) and all((l-m+i+1)*l*v<=1+2**(l-m+i-1)*D
               for i,v in enumerate(a,1)) for l in range(max(A,m),D//2+1))

def grouped(a):
    A=a[-1];G=[]
    for v in range(2,A+1):
        c=a[:-1].count(v);k=1
        while v**(k+1)<=A:k+=1
        G.extend([v**k]*(c//k))
        if c%k:G.append(v**(c%k))
    return tuple(sorted(G))+(A,)

def main():
    prime_intervals()
    large=[(A,D) for A in range(16,37) for D in range(2*A-1,111)]
    assert len(large)==1260
    assert all(rank_certificate(A,D) or quotient_bound(A,D) for A,D in large)
    residual={A:[D for D in range(2*A-1,93)
                  if not(rank_certificate(A,D) or quotient_bound(A,D))]
              for A in range(9,16)}
    assert residual=={9:[21,23,24,25,29,30,31,32,33],
                      10:[22,24,25,27,28,30,31,32,33],
                      11:[28,29,30,31,32,33],12:[29,30,31,32,33],
                      13:[32,33],14:[],15:[]}
    print("1260 bounded (A,D) pairs pass; remaining degrees:",residual)
    total=Counter(); methods=Counter()
    for A,Ds in [(8,range(15,30))]+list(residual.items()):
        for D in Ds:
            for part in partitions(D-A+1,1,A-1):
                if len(part)<4:continue
                a=tuple(v+1 for v in part)+(A,)
                G=grouped(a)
                total[A]+=1
                if systematic(a,D) or systematic(G,D):
                    methods["systematic"]+=1
                elif quotient(a,D) or quotient(G,D):
                    methods["quotient"]+=1
                else:
                    raise AssertionError((A,D,a,G))
    assert total==Counter({9:4539,10:4371,11:3661,12:2824,8:2665,13:1260})
    assert methods==Counter({"systematic":18665,"quotient":655})
    print("All",sum(total.values()),"prefixes certified:",total,methods)

if __name__=="__main__":main()
