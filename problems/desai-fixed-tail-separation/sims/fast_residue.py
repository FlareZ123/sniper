#!/usr/bin/env python3
"""Exact high-minimum CRT tree using residual singleton/pair linear kernels.
Valid orders J < 3 L (each residual has order >= L).
"""
from fractions import Fraction as F
from math import factorial, gcd, ceil, floor
from functools import lru_cache
from collections import Counter
import argparse, json, time, multiprocessing as mp

@lru_cache(None)
def weight(h,d):
    if d<0: return 0
    a=[1]+[0]*d
    for i in range(h):
        for k in range(1,d+1): a[k]+=i*a[k-1]
    return factorial(h)*(a[d]-(2*h*a[d-1] if d else 0))

def sig(l): return 1 if l%2 else -1

def poly(rho):
    a=[1]
    for l in rho:
        a+= [0]*l
        for k in range(len(a)-1,l-1,-1): a[k]+=sig(l)*a[k-l]
    return tuple(a)

def partitions(n,lo=2):
    if n==0: yield ()
    for a in range(lo,n+1):
        for p in partitions(n-a,a):yield (a,)+p

def crt(m,d,r,q):
    g=gcd(d,q)
    if (r-m)%g: return None
    u=q//g
    t=((r-m)//g*pow(d//g,-1,u))%u if u>1 else 0
    n=d*u
    return (m+d*t)%n,n

# Terms of P_residual with mass h and inverse-z power v, for <=2 chosen cycles.
# common-only term cancels, so omitted.
def terms(counts,J):
    for i,(l,a,b) in enumerate(counts):
        if a and l-1<=J:yield l,1,sig(l)*a
        if b and l<=J:yield l,0,sig(l)*b
        if 2*l-2<=J:
            if a:yield 2*l,2,a*a/2
            if a and 2*l-1<=J:yield 2*l,1,a*(2*b-1)/2
            if b and 2*l<=J:yield 2*l,0,b*(b-1)/2
        for k,x,y in counts[:i]:
            h=l+k;sg=sig(l)*sig(k)
            if h-2>J:continue
            if a and x:yield h,2,sg*a*x
            if h-1<=J:
                t=a*y+b*x
                if t:yield h,1,sg*t
            if h<=J and b and y:yield h,0,sg*b*y

def run(L,rho,maxj,maxstates=1000000,verbose=False):
    C=sum(rho); er=sum(x%2==0 for x in rho)%2
    if L%2==0 and er:return 'parity-excluded',0,0,0
    assert maxj<3*L
    common=poly(rho); d=L+1; j0=L+2
    ac=((L,F(0),F(1)),(d,F(1,d),F(-C-L,d)))
    a0=F(C+2,d*j0)
    if L%2: m=(C+L+d*(1-er))%(2*d);mod=2*d
    else: m=(C+L)%d;mod=d
    # H_j(h,v) / (sig(j)*j!) is exact coefficient of common-weighted residual monomial.
    @lru_cache(None)
    def H(j,h,v):
        return F(sum(c*weight(h+s,j+v-h-s) for s,c in enumerate(common) if c and s<=j+v-h),sig(j)*factorial(j))
    def cf(counts,j):return sum(c*H(j,h,v) for h,v,c in terms(counts,j))
    assert cf(ac,j0-1)==cf(((j0,a0,F(0)),),j0-1),(L,rho)
    # State: prefix affine counts; remaining density mass after CURRENT slope;
    # current slope; progression; cached future singleton coefficient sums.
    # Instead of constructing residual polynomial at every state, use H for
    # each singleton; only a few pair terms enter after j=2(L+1).
    states=[((),1-j0*a0,a0,m,mod)]
    peak=1; total=0
    for j in range(j0,maxj+1):
        A=cf(ac,j); nxt=[]
        # Precompute coefficients for all possible prior singleton indices.
        B=[(sig(l)*H(j,l,1),sig(l)*H(j,l,0)) for l in range(j0,j+1)]
        pair_active=j>=2*(j0-1)
        for prior,R,a,m,mod in states:
            if R<0:continue
            allc=prior+((j,a,F(0)),)
            K=A-sum(x*u+y*v for (_,x,y),(u,v) in zip(allc,B))
            if pair_active:
                K-=sum(c*H(j,h,v) for h,v,c in terms(allc,j) if h>=2*j0)
            q=a.denominator;p=a.numerator
            lo,hi=ceil(q*K),floor(q*(K+R))
            if not a:lo=max(lo,0)
            g=gcd(mod,q);lo+=(-p*m-lo)%g
            if hi>=lo and (hi-lo)//g+1>maxstates:return 'branch-cap',j,peak,total
            inv=pow(p,-1,q) if q>1 else 0
            for Bnum in range(lo,hi+1,g):
                b=F(Bnum,q); r=(-Bnum*inv)%q if q>1 else 0
                md=crt(m,mod,r,q)
                if md is None:continue
                mass=b-K
                assert 0<=mass<=R
                nxt.append((prior+((j,a,b),),R-mass,mass/(j+1),*md))
                if len(nxt)>maxstates:return 'branch-cap',j,peak,total
        total+=len(nxt);peak=max(peak,len(nxt))
        if verbose:print('step',L,rho,j,len(nxt),flush=True)
        if not nxt:return 'excluded',j,peak,total
        states=nxt
    return 'survives',maxj,peak,total

def task(x):
    L,rho,depth,cap=x
    t=time.monotonic();z=run(L,rho,min(L+depth,3*L-1),cap)
    return (L,rho,*z,round(time.monotonic()-t,4))

def main():
    p=argparse.ArgumentParser();p.add_argument('--L',type=int,required=True);p.add_argument('--through',type=int);p.add_argument('--depth',type=int,default=30);p.add_argument('--maxstates',type=int,default=1000000);p.add_argument('--workers',type=int,default=1);p.add_argument('--empty',action='store_true');p.add_argument('--verbose',action='store_true');a=p.parse_args()
    for L in range(a.L,(a.through or a.L)+1):
        cases=[()] if a.empty else [r for c in range(L) for r in partitions(c)]
        todo=[(L,r,a.depth,a.maxstates) for r in cases]
        if a.workers==1:
            out=map(task,todo)
            for z in out:print(json.dumps(z),flush=True)
        else:
            with mp.Pool(a.workers) as pool:
                for z in pool.imap_unordered(task,todo,chunksize=1):print(json.dumps(z),flush=True)
if __name__=='__main__':main()
