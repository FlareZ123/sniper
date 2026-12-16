#!/usr/bin/env python3
"""Exact all-maximizer algorithm for trees of diameter 7.
All arithmetic integer. For n>=400 the count search is uniformly bounded.
"""
from math import isqrt
from fractions import Fraction
from itertools import product
import argparse


def c1(n,s): return 2*s*s-2*s+3*n-1
def c2(n,s): return s*s+4*n-3+((s-1)**2+1)//2

def count1(lam): return max(0,lam//4-2)
def count2(lam):
    s=lam//3
    if s%2 and 3*s+1>lam: s-=1
    return max(0,s-4)

def approx(p,q,t):
    assert p+q>=1 and t>=1
    if p and t<=p:
        return 8+Fraction(4*t,p)
    return Fraction(12*(t+2*p+4*q),3*p+4*q)

def ceil_fraction(x): return -(-x.numerator//x.denominator)

def kth(p,q,t):
    assert t>=1 and p+q>=1
    z=ceil_fraction(approx(p,q,t))
    for lam in range(z,z+5):
        if p*count1(lam)+q*count2(lam)>=t:
            return lam
    raise AssertionError((p,q,t,z))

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
    if lo==hi:
        return side(n,p,q,lo)+side(n,P,Q,N-lo)-(lo+1)*(N-lo+1),[lo]
    def ap_delta(m):
        return approx(p,q,m-lo+1)-approx(P,Q,hi-m)+2*m-N+1
    # Locate the unique clamped continuous zero, with at most two breakpoints.
    if ap_delta(lo)>=0: root=Fraction(lo)
    elif ap_delta(hi-1)<=0: root=Fraction(hi-1)
    else:
        points=sorted({lo,hi-1}|{z for z in [lo+p-1,hi-P] if lo<z<hi-1})
        for a,b in zip(points,points[1:]):
            fa,fb=ap_delta(a),ap_delta(b)
            if fa<=0<=fb:
                root=Fraction(a)-fa*(b-a)/(fb-fa)
                break
        else: raise AssertionError('missing root')
    # Exact first difference differs by <5, approximate slope >=2.
    # Include all integer optima, including adjacent ties.
    a=max(lo,root.numerator//root.denominator-4)
    b=min(hi,ceil_fraction(root)+5)
    vals=[(side(n,p,q,m)+side(n,P,Q,N-m)-(m+1)*(N-m+1),m) for m in range(a,b+1)]
    best=min(v for v,m in vals)
    return best,[m for v,m in vals if v==best]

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
