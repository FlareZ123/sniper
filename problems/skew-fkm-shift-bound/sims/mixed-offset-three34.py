#!/usr/bin/env python3
"""Exact original-normalization mixed-offset three-cell disjoint-core construction.
sigma=(r+2,4,1^(s-1))/(2), r>=2, s>=1. All arithmetic is integer/Fraction.
No floating optimizer in this diagnostic. Finite unresolved cases are printed,
not interpreted as counterexamples unless an exact endpoint obstruction is found.
"""
from fractions import Fraction as F
from math import comb,prod
from itertools import combinations_with_replacement
from collections import Counter
import argparse

def conv(a,b):
    v=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                v[i+j]+=x*y
    return v

def word(xs):
    a=[1]
    for x in xs: a=conv(a,[x,1])
    return a

def synthetic(a,k):
    b=[0]*(len(a)-1)
    for j in range(len(b)-1,-1,-1):
        b[j]=a[j+1]-(k*b[j+1] if j+1<len(b) else 0)
    return b,a[0]-k*b[0]

def parts(r,s):
    n=r+s;p=r*s
    C=(n+1)*(n+2)*(n+3)*comb(n,s)
    c2=F(1,n+2)
    c1=F(r*r-2*s-1,(n+1)*(n+2))
    c0=F(n*n+n*p+p*p-p-r*(n+p)*(n+2),n*(n+1)*(n+2))
    cm1=F(p*p*(r+1)**2,n*(n-1)*(n+1)*(n+2))
    a=F(r,(r+1)*(r+2))+F(6,(s+1)*(s+2)*(s+3))+(c0+cm1)/(r+1)
    b=F(1,3)+F(1,(r+1)*(r+2))+F(s*s+9*s-4,2*(s+1)*(s+2)*(s+3))+(c1+c0)/(r+1)
    c=F(1,2)-F(r,(r+1)*(r+2))-F(3,(s+2)*(s+3))+(c2+c1)/(r+1)
    d=F(1,6)-F(1,(r+1)*(r+2))-F(1,2*(s+3))+c2/(r+1)
    q=[C*z for z in [a,b,c,d]]
    assert all(x.denominator==1 for x in q),(r,s,q)
    hs=[]; ar=as_=1
    for k in range(min(r,s)):
        hs.append((n+3)*(r+1)*p*ar*as_*(1-k))
        if k+1<min(r,s):
            ar=ar*(r-1-k)//(k+1)
            as_=as_*(s-1-k)//(k+1)
    return C,[int(x) for x in q],hs

def radix(n,K,g):
    assert n>=0 and K>=1 and g>=1
    if K==1:
        if n: yield n,(1,)*g
        return
    q,n=divmod(n,K**g)
    if q: yield q,(K,)*g
    for j in range(g):
        n,d=divmod(n,K)
        if d: yield 1,(K,)*j+(d,)+(1,)*(g-j-1)
    assert n==0

def residue_transport(P,H,K):
    f=list(P); cert=[]
    for k,h in enumerate(H):
        if not h: continue
        if k==0:
            ws=list(radix(h,K,4))
        else:
            assert h<0 and k+1<=K
            ws=[(q,tuple(k-x for x in xs)+(k+1,)) for q,xs in radix(-h,k,3)]
        assert all(q>0 and len(xs)==4 and min(xs)>=0 and max(xs)<=K for q,xs in ws)
        check=0
        for q,xs in ws:
            b,a=synthetic(word(xs),k)
            check+=q*a
            for j,x in enumerate(b): f[j]-=q*x
            cert.append((k,q,xs))
        assert check==h
    return f,cert

def complete(f,K):
    a=list(f); d=len(a)-1; out=[]
    for g in range(d,0,-1):
        if a[0]<0:return None
        for q,xs in radix(a[0],K,g):
            for i,c in enumerate(word(xs)):a[i]-=q*c
            out.append((q,(0,)*(d-g)+xs))
        assert a[0]==0
        a=a[1:]
        if min(a)<0:return None
    if a[0]<0:return None
    if a[0]:out.append((a[0],(0,)*d))
    return out

def verify(P,H,K,cert,rem):
    q=[0]*4; h=[0]*len(H)
    for k,w,xs in cert:
        assert w>0 and len(xs)==4 and min(xs)>=0 and max(xs)<=K
        b,a=synthetic(word(xs),k)
        h[k]+=w*a
        for j,c in enumerate(b):q[j]+=w*c
    for w,xs in rem:
        assert w>0 and len(xs)==3 and min(xs)>=0 and max(xs)<=K
        for j,c in enumerate(word(xs)):q[j]+=w*c
    assert q==P and h==H,(q,P,h,H)

def quotient(P,H):
    # F/L_R, exact monic quotient of degree S+3.
    a=word(range(len(H)))
    f=conv(P,a)
    for k,h in enumerate(H):
        if h:
            b,rem=synthetic(a,k);assert rem==0
            for j,c in enumerate(b):f[j]+=h*c
    return f

def carry(f,A):
    d=len(f)-1; p=list(f); z={}
    for a in range(d+1):
        q=p[a]
        if q:
            z[a,d-a]=q
            for j in range(a,d+1):p[j]-=q*comb(d-a,j-a)
    assert not any(p)
    for b in range(d,0,-1):
        for a in range(d-b+1):
            q,r=divmod(z.get((a,b),0),A)
            if q:
                z[a+1,b-1]=z.get((a+1,b-1),0)+(A-1)*q
                z[a,b-1]=z.get((a,b-1),0)+q
            if r:z[a,b]=r
            else:z.pop((a,b),None)
    if min(z.values(),default=0)<0:return None
    return [(v,(0,)*a+(1,)*b+(A,)*(d-a-b)) for (a,b),v in z.items() if v]

def verify_full(f,K,c):
    out=[0]*len(f)
    for q,xs in c:
        assert q>0 and len(xs)==len(f)-1 and min(xs)>=0 and max(xs)<=K
        for j,v in enumerate(word(xs)):out[j]+=q*v
    assert out==f

def endpoint(f,K):
    d=len(f)-1
    return [sum((-1)**(j-i)*comb(d-i,j-i)*K**i*f[i]
                for i in range(j+1)) for j in range(d+1)]

def exact_obstruction(r,s,P,H,K):
    # Use full polynomial for every endpoint test; no quotient-cone inference.
    f=conv(word(range(max(r,s))),quotient(P,H))
    a=endpoint(f,K)
    return next(((j,x) for j,x in enumerate(a) if x<0),None)

def attempt(r,s,P,H,K):
    f,c=residue_transport(P,H,K); a=complete(f,K)
    if a is not None:
        verify(P,H,K,c,a)
        return "radix",len(c)+len(a)
    q=quotient(P,H)
    # First try the degree-three carry on the residue remainder.
    for A in range(K,1,-1):
        z=carry(f,A)
        if z is not None:
            verify(P,H,K,c,z)
            return "residual carry",len(c)+len(z)
    # Then try the entire reduced polynomial F/L_R.
    for A in range(K,1,-1):
        z=carry(q,A)
        if z is not None:
            verify_full(q,K,z)
            return "full carry",len(z)
    return None

def literal(r,s,t):
    # Independently count the three core labels and arm weak sequences.
    def F_r(a,x):
        return comb(x+a-1,a) if x>=1 else 0
    return sum((F_r(r,t)-F_r(r,t-y2)-y2*F_r(r-1,t-y3))*
               (F_r(s,t)-F_r(s,t-y1))
               for y1 in range(1,t+1) for y2 in range(y1,t+1)
               for y3 in range(y2,t+1))

# Exact bivariate polynomials for the Jensen margin certificate.
class Poly:
    def __init__(self,c=0):
        self.c=c if isinstance(c,dict) else ({(0,0):c} if c else {})
    @staticmethod
    def of(c):return c if isinstance(c,Poly) else Poly(c)
    def __add__(self,z):
        v=dict(self.c)
        for k,a in self.of(z).c.items():v[k]=v.get(k,0)+a
        return Poly({k:a for k,a in v.items() if a})
    __radd__=__add__
    def __neg__(self):return Poly({k:-a for k,a in self.c.items()})
    def __sub__(self,z):return self+-self.of(z)
    def __rsub__(self,z):return self.of(z)+-self
    def __mul__(self,z):
        v={}
        for (i,j),a in self.c.items():
            for (k,l),b in self.of(z).c.items():v[i+k,j+l]=v.get((i+k,j+l),0)+a*b
        return Poly({k:a for k,a in v.items() if a})
    __rmul__=__mul__
    def __pow__(self,p):
        v=Poly(1)
        for i in range(p):v=v*self
        return v

def margin():
    r=Poly({(1,0):1})+2;s=Poly({(0,1):1})+2;n=r+s;p=r*s
    D=(r-1)*(r+1)*(r+2)*n*(s-1)*(n-1)*(n+1)*(n+2)
    N=r*(r-1)*n*(s-1)*(n-1)*(n+1)*(n+2)
    N+=(n*n+n*p+p*p-p-r*(n+p)*(n+2))*(r-1)*(r+2)*(s-1)*(n-1)
    N+=(r+1)**2*(r+2)*p*p*(n-2)
    q=n*N-D
    M=[[672,1160,1760,1106,302,38,2],
       [1376,1386,2967,2041,550,65,3],
       [1650,754,2087,1412,331,31,1],
       [1217,224,712,439,77,4,0],
       [532,34,115,61,6,0,0],
       [134,2,7,3,0,0,0],
       [18,0,0,0,0,0,0],
       [1,0,0,0,0,0,0]]
    assert q.c=={(i,j):a for i,row in enumerate(M) for j,a in enumerate(row) if a}
    assert min(q.c.values())>0
    print("PASS exact Jensen margin",len(q.c),"positive coefficients")

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-R",type=int,default=80)
    parser.add_argument("--strict",action="store_true")
    args=parser.parse_args()
    margin();counts=Counter();fail=[];exceptions=[]
    for R in range(2,args.max_R+1):
        for r,s in [(R,j) for j in range(1,R+1)]+[(j,R) for j in range(2,R)]:
            C,P,H=parts(r,s)
            # h=max(r,s,4), balanced even-offset obstruction at R>=4.
            h=max(r,s,4); K=h-1+int(r==s and r>=4)
            res=attempt(r,s,P,H,K)
            if res:
                counts[res[0]]+=1
                continue
            ob=exact_obstruction(r,s,P,H,K)
            if ob:
                res2=attempt(r,s,P,H,K+1)
                if res2:
                    exceptions.append((r,s,K,ob,res2[0]))
                    counts["extra exact exception"]+=1
                    continue
            fail.append((r,s,K,ob,residue_transport(P,H,K)[0]))
            print("UNRESOLVED",fail[-1],flush=True)
        if R%16==0:print("through",R,dict(counts),"unresolved",len(fail),flush=True)
    for r in range(2,10):
        for s in range(1,10):
            C,P,H=parts(r,s)
            for t in range(1,10):
                q=sum(c*t**j for j,c in enumerate(P))+sum(F(h,t+k) for k,h in enumerate(H))
                assert q/C*comb(t+r-1,r)*comb(t+s-1,s)==literal(r,s,t),(r,s,t)
    print("PASS 648 independent literal evaluations")
    print("SUMMARY",dict(counts),"extra exceptions",exceptions,"unresolved",len(fail),flush=True)
    if args.strict:assert not fail,fail[:20]

if __name__=="__main__":main()
