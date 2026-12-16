#!/usr/bin/env python3
"""Exact reproducibility for cyclic peak-run and differential-recurrence reductions."""
from math import comb, gcd
from functools import reduce
from collections import Counter
import argparse

def C(n,k): return comb(n,k) if 0<=k<=n else 0
def catalan(n): return comb(2*n,n)//(n+1)
def trim(a):
    while a and not a[-1]: a.pop()
    return a
def add(a,b):
    out=[0]*max(len(a),len(b))
    for i,x in enumerate(a): out[i]+=x
    for i,x in enumerate(b): out[i]+=x
    return trim(out)
def scale(a,c): return trim([c*x for x in a])
def shift(a): return [0]+a if a else []
def diff(a): return [i*a[i] for i in range(1,len(a))]
def times1mt(a): return add(a,scale(shift(a),-1))
def exact_div(a,b):
    assert all(x%b==0 for x in a)
    return [x//b for x in a]
def rows(N):
    B=[[1],[1],[2]]; Q=[[],[],[],[1,1],[1,4]]
    for n in range(4,N+2):
        q=Q[n]
        v=add(scale(q,4),scale(shift(q),4*n-6))
        v=add(v,scale(times1mt(shift(diff(q))),6))
        v=add(v,scale(times1mt(Q[n-1]),n-3))
        Q.append(exact_div(v,n+1))
    for n in range(3,N+1): B.append(add(Q[n+1],times1mt(B[-1])))
    return B,Q
def positive_row(n):
    if n==0: return [1]
    d=(2*n+1)//3-1
    return [sum(catalan(j)*C(j,u)*C(2*j+k-j-u,k-j-u)*C(n+j,3*j+u+2*(k-j-u)+1)
                for j in range(k+1) for u in range(min(j,k-j)+1)) for k in range(d+1)]
def dyck(n):
    def walk(u,d,path):
        if u==d==n: yield path; return
        if u<n: yield from walk(u+1,d,path+'U')
        if d<u: yield from walk(u,d+1,path+'D')
    yield from walk(0,0,'')
def peak_run_count(w):
    return sum(w[i:i+2]=='UD' and (i<2 or w[i-2:i]!='UD') for i in range(len(w)-1))
def composition(n,m):
    if m==1: yield (n,); return
    for i in range(n+1):
        for a in composition(n-i,m-1): yield (i,)+a
def primitive(a):
    a=trim(a)
    if not a: return a
    g=reduce(gcd,a,0)
    return [x//g for x in a]
def rem(a,b):
    a=primitive(a[:]); b=primitive(b[:])
    # Each step is a POSITIVE scaling of an ordinary remainder.
    while a and len(a)>=len(b):
        c=a[-1]*(1 if b[-1]>0 else -1); d=len(a)-len(b)
        a=[abs(b[-1])*x for x in a]
        for i,y in enumerate(b): a[d+i]-=c*y
        a=primitive(a)
    return a
def sgn(x): return (x>0)-(x<0)
def var(seq):
    a=[x for x in seq if x]
    return sum(x!=y for x,y in zip(a,a[1:]))
def index(f,g):
    if len(g)>=len(f): g=rem(g,f)
    if not g: return 0
    seq=[f,g]
    while seq[-1]:
        h=scale(rem(seq[-2],seq[-1]),-1)
        if not h: break
        seq.append(h)
    return var([sgn(p[-1])*(-1)**(len(p)-1) for p in seq])-var([sgn(p[0]) for p in seq])
def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--formula',type=int,default=60); ap.add_argument('--sturm',type=int,default=60); ap.add_argument('--brute',type=int,default=8)
    args=ap.parse_args(); N=max(args.formula,args.sturm,args.brute,4); B,Q=rows(N)
    for n in range(1,N+1):
        assert len(B[n])-1==(2*n+1)//3-1 and B[n][0]==n and all(x>0 for x in B[n]) and sum(B[n])==catalan(n), n
        if n<=args.formula: assert B[n]==positive_row(n), n
        if n<=args.brute:
            h=Counter(peak_run_count(w)-1 for w in dyck(n)); assert [h[i] for i in range(len(B[n]))]==B[n], (n,h)
            h=Counter(sum(a[i]>=2 or (a[i]==1 and a[i-1]==0) for i in range(n+1))-1 for a in composition(n,n+1))
            assert [h[i] for i in range(len(B[n]))]==[(n+1)*x for x in B[n]],(n,h)
    for n in range(3,args.sturm+1):
        for a in [B[n],Q[n]]:
            assert index(a,diff(a))==len(a)-1,(n,a)
        assert index(Q[n+1],Q[n])==len(Q[n+1])-1,(n,'Q interlace')
        if n>=4: assert index(B[n],B[n-1])==len(B[n])-1,(n,'B interlace')
    print(f'PASS: exact formula n<= {args.formula}; independent Dyck/weak composition n<= {args.brute}; exact Sturm and adjacent interlacing n<= {args.sturm}; structural degree and Catalan n<= {N}.')
if __name__=='__main__': main()
