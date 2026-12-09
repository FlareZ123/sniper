#!/usr/bin/env python3
"""Exact all-maximizer algorithm for trees of diameter 7.
All arithmetic integer. For n>=400 the count search is uniformly bounded.
"""
from math import isqrt
from itertools import product
import argparse


def c1(n,s): return 2*s*s-2*s+3*n-1
def c2(n,s): return s*s+4*n-3+((s-1)**2+1)//2

def count1(lam): return max(0,lam//4-2)
def count2(lam):
    s=lam//3
    if s%2 and 3*s+1>lam: s-=1
    return max(0,s-4)

def kth(p,q,t):
    assert t>=1 and p+q>=1
    lo,hi=0,4*(t+5)
    while lo<hi:
        m=(lo+hi)//2
        if p*count1(m)+q*count2(m)>=t: hi=m
        else: lo=m+1
    return lo

def side(n,p,q,m,shapes=False):
    t=m-3*p-5*q
    assert t>=0 and p+q>=1
    if not t:
        return (p*c1(n,3)+q*c2(n,5),[(3,p,0,5,q,0)]) if shapes else p*c1(n,3)+q*c2(n,5)
    lam=kth(p,q,t)
    a,b=count1(lam-1),count2(lam-1)
    s,u=3+a,5+b
    r=t-p*a-q*b
    value=p*c1(n,s)+q*c2(n,u)+r*lam
    if not shapes: return value
    e1=p if 4*s==lam else 0
    e2=q if 3*u+u%2==lam else 0
    return value,[(s,p,j,u,q,r-j) for j in range(max(0,r-e2),min(r,e1)+1)]


def optimum_split(n,p,q,P,Q):
    N=n-2
    lo,hi=3*p+5*q,N-3*P-5*Q
    if p+q==0 or P+Q==0 or lo>hi: return None
    def delta(m):
        return kth(p,q,m-lo+1)-kth(P,Q,hi-m)+2*m-N+1
    a,b=lo,hi
    while a<b:
        m=(a+b)//2
        if delta(m)>=0: b=m
        else: a=m+1
    ms=[a]
    if a<hi and delta(a)==0: ms.append(a+1)
    vals=[side(n,p,q,m)+side(n,P,Q,N-m)-(m+1)*(N-m+1) for m in ms]
    assert len(set(vals))==1
    return vals[0],ms


def solve(n, all_shapes=False):
    assert n>=8
    N=n-2
    if n>=400:
        k=isqrt(N*N//(2*(3*n-1)))
        ps=range(max(0,k-5),k+4)
        qs=[(q,Q) for q in range(3) for Q in range(3-q)]
    else:
        ps=range(N//3+1)
        # Unrestricted small-range search; no assumption on two-child count.
        qs=[(q,Q) for q in range(N//5+1) for Q in range((N-5*q)//5+1)]
    best=None; out=[]
    for q,Q in qs:
        for p,P in product(ps,repeat=2):
            if (p,q)>(P,Q) or 3*(p+P)+5*(q+Q)>N: continue
            res=optimum_split(n,p,q,P,Q)
            if res is None: continue
            val,ms=res
            if best is None or val<best:
                best=val;out=[]
            if val==best:
                out.extend((p,q,P,Q,m) for m in ms)
    assert best is not None
    W=(3*n-1)*N-best
    if not all_shapes: return W,out
    shapes=set()
    def expand(a):
        s,p,j,u,q,k=a
        return tuple(sorted([(1,s)]*(p-j)+[(1,s+1)]*j+[(2,u)]*(q-k)+[(2,u+1)]*k))
    for p,q,P,Q,m in out:
        _,l=side(n,p,q,m,True); _,r=side(n,P,Q,N-m,True)
        for x,y in product(l,r): shapes.add(tuple(sorted((expand(x),expand(y)))))
    return W,sorted(shapes)


def dp_reference(n):
    N=n-2
    inf=10**100
    a=[inf]*(N+1);b=[inf]*(N+1);a[0]=0
    for s in range(3,N-2):
        x=c1(n,s);y=c2(n,s) if s>=5 else inf
        for j in range(s,N+1):
            a[j]=min(a[j],a[j-s]+x)
            b[j]=min(b[j],b[j-s]+min(x,y),a[j-s]+y)
    A=B=inf
    for m in range(3,N-2):
        c=(m+1)*(N-m+1)
        A=min(A,a[m]+a[N-m]-c)
        B=min(B,a[m]+b[N-m]-c,b[m]+a[N-m]-c,b[m]+b[N-m]-c)
    return (3*n-1)*N-min(A,B), A-B


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('n',type=int,nargs='?',default=400);ap.add_argument('--shapes',action='store_true');ap.add_argument('--check',action='store_true');a=ap.parse_args()
    W,sh=solve(a.n,a.shapes);print('n',a.n,'M7',W,'optimal',sh)
    if a.check:
        print('reference',dp_reference(a.n));assert W==dp_reference(a.n)[0]
