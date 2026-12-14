#!/usr/bin/env python3
"""Exact coefficients of the alternating-pencil PGL(2,q) Burnside series.
No finite-field or symbolic-algebra package required. q must be a prime power.
"""
from math import gcd,isqrt
import argparse

def characteristic(q):
    p=next((x for x in range(2,isqrt(q)+1) if q%x==0),q)
    t=q
    while t%p==0: t//=p
    assert t==1 and p>=2, 'q must be a prime power'
    return p

def phi(m):
    return sum(gcd(i,m)==1 for i in range(1,m+1))

def divs(m): return [d for d in range(2,m+1) if m%d==0]

def classes(q):
    p=characteristic(q)
    out=[(1,1,()),(q*q-1,p,(1,))]
    out += [(q*(q+1)//2*phi(m),m,(1,1)) for m in divs(q-1)]
    out += [(q*(q-1)//2*phi(m),m,(2,)) for m in divs(q+1)]
    assert sum(w for w,m,B in out)==q*(q*q-1)
    return out

def geometric(a,step,weight=1):
    for i in range(step,len(a)): a[i]+=weight*a[i-step]

def remove_geometric(a,step):
    for i in range(len(a)-1,step-1,-1): a[i]-=a[i-step]

def fixed_series(q,m,branch,N,radical_free=False,regular_only=False):
    a=[1]+[0]*N
    if not regular_only:
        for k in range(3 if radical_free else 1,N+1,2): geometric(a,k)
    for j in range(1,N//(2*m)+1):
        geometric(a,2*j*m)
        geometric(a,2*j*m,q)
    for e in branch:
        for j in range(1,N//(2*e)+1):
            geometric(a,2*j*e)
            remove_geometric(a,2*j*e*m)
    assert all(x>=0 for x in a)
    return a

def counts(q,N,radical_free=False,regular_only=False):
    a=[0]*(N+1)
    for w,m,B in classes(q):
        f=fixed_series(q,m,B,N,radical_free,regular_only)
        a=[x+w*y for x,y in zip(a,f)]
    g=q*(q*q-1)
    assert all(x%g==0 for x in a)
    ans=[x//g-(int(n%2==0) if radical_free or regular_only else n//2+1)
         for n,x in enumerate(a)]
    assert all(x>=0 for x in ans)
    return ans

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--N',type=int,default=30)
    parser.add_argument('--q',type=int,nargs='*',default=[2,3,4,5,7,8,9,16,25])
    args=parser.parse_args()
    for q in args.q:
        a=counts(q,args.N); b=counts(q,args.N,radical_free=True)
        c=counts(q,args.N,regular_only=True)
        assert b==[a[n]-(a[n-1] if n else 0) for n in range(len(a))]
        print(q,'all',a[:21]); print(q,'radical-free',b[:21]); print(q,'regular',c[:21])
