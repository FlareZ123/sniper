"""Exact systematic-code Gauss atom distribution via isotropic graph subspaces."""
from functools import lru_cache
from collections import Counter
from fractions import Fraction
from pathlib import Path
import importlib.util
import argparse
import time

@lru_cache(None)
def gb(n,k):
    if n<0 or k<0 or k>n:return 0
    if k==0 or k==n:return 1
    k=min(k,n-k)
    a=b=1
    for i in range(k):
        a*=2**(n-i)-1;b*=2**(k-i)-1
    assert a%b==0
    return a//b

@lru_cache(None)
def basis_count(t):
    if t<0:return 0
    x=1
    for i in range(t):x*=(1<<t)-(1<<i)
    return x

@lru_cache(None)
def symplectic(h,t):
    if t<0 or h<0 or t>h:return 0
    x=1
    for i in range(t):x*=2**(2*h-i)-2**i
    y=basis_count(t);assert x%y==0
    return x//y

@lru_cache(None)
def zeros(h,sgn):
    if h==0:
        assert sgn==1
        return 1
    assert h>0 and sgn in (-1,1)
    return 2**(2*h-1)+sgn*2**(h-1)

@lru_cache(None)
def orthogonal(h,sgn,t):
    if h<0 or t<0 or t>h-(sgn==-1):return 0
    x=1
    for i in range(t):x*=2**i*(zeros(h-i,sgn)-1)
    y=basis_count(t);assert x%y==0
    return x//y

# Type: symplectic rank 2h, radical z in {0,1},
# kind 0=bilinear only, +1/-1=quadratic sign, 2=nonsingular radical.
@lru_cache(None)
def space(N,quad):
    assert N>=1
    z=int(N%2==0);h=(N-1-z)//2
    if not quad:return h,z,0
    if N%4==2:return h,z,2
    return h,z,1 if N%8 in (0,1,7) else -1

@lru_cache(None)
def by_intersection(h,z,kind,t,j):
    """Count t-subspaces isotropic/singular, intersection radical dim j."""
    if h<0 or z<0 or t<0 or j<0 or j>min(z,t):return 0
    u=t-j
    if kind==2:
        assert z==1
        return symplectic(h,t) if j==0 else 0
    base=symplectic(h,u) if kind==0 else orthogonal(h,kind,u)
    return gb(z,j)*base*2**(u*(z-j))

@lru_cache(None)
def extension(N,quad,r,j,s):
    """Number of dimension-(r+s) subspaces extending a fixed dim-r one."""
    h,z,kind=space(N,quad)
    if j<0 or j>z or r<j or s<0:return 0
    return sum(by_intersection(h-(r-j),z-j,kind,s,l) for l in range(z-j+1))

@lru_cache(None)
def block_counts(N,quad,t):
    h,z,kind=space(N,quad)
    return [(j,by_intersection(h,z,kind,t,j)) for j in range(z+1) if by_intersection(h,z,kind,t,j)]

@lru_cache(None)
def mu(t):return (-1)**t*2**(t*(t-1)//2)

@lru_cache(None)
def transverse(k,m,quad,t):
    """Number of transverse isotropic/singular t-subspaces in F2^(k+m)."""
    n=k+m;ans=0
    for r in range(t+1):
        for s in range(t-r+1):
            v=mu(r)*mu(s)
            for i,c in block_counts(k,quad,r):
                for j,d in block_counts(m,quad,s):
                    # ambient radical iff n even; all-ones vector belongs
                    # to direct sum of chosen block subspaces iff both contain theirs.
                    R=int(i==1 and j==1)
                    ans+=v*c*d*extension(n,quad,r+s,R,t-r-s)
    assert ans>=0
    return ans

def moments(k,m,quad):
    return [transverse(k,m,quad,t)*2**((k-t)*(m-t)) for t in range(min(k,m)+1)]

def invert(f):
    a=f[:]
    for i in range(len(f)-1,-1,-1):
        a[i]-=sum(gb(j,i)*a[j] for j in range(i+1,len(f)))
        assert a[i]>=0
    return a

def dist(k,m):
    f=moments(k,m,False);g=moments(k,m,True)
    D=invert(f);E=invert(g)
    good=[];bad=[];running=0
    for d,(u,v) in enumerate(zip(D,E)):
        bad.append(running);good.append(u-running)
        running+=v-u
        assert bad[-1]>=0 and good[-1]>=0
    assert running==0
    assert sum(D)==sum(E)==sum(good)+sum(bad)==2**(k*m)
    # direct q-binomial derivative gives probability zero atom
    c=1;N=0
    for t in range(1,len(f)):
        N+=c*(f[t]-g[t]);c*=-(2**t-1)
    assert N==sum(bad)==sum(i*(u-v) for i,(u,v) in enumerate(zip(D,E)))
    X=Counter({1<<r:v for r,v in enumerate(good) if v})
    if N:X[0]=N
    return X,D,E

def replay():
    s=importlib.util.spec_from_file_location('gauss_dp',Path(__file__).with_name('gauss-distribution-agent135.py'))
    mod=importlib.util.module_from_spec(s);s.loader.exec_module(mod)
    count=0
    for k in range(1,5):
        for m in range(1,5):
            X,D,E=dist(k,m)
            assert X==mod.brute(k,m),(k,m,X,mod.brute(k,m))
            count+=1
    print('Literal matrix distributions:',count,flush=True)
    count=0
    for k in range(1,7):
        for m in range(1,7):
            X,D,E=dist(k,m)
            assert X==mod.distribution(k,m)[0],(k,m,X,mod.distribution(k,m)[0])
            assert X==dist(m,k)[0]
            count+=1
    print('Quadratic DP and exact dual distributions:',count,flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--check',action='store_true')
    ap.add_argument('--k',type=int)
    ap.add_argument('--m',type=int)
    a=ap.parse_args()
    if a.check:replay()
    pairs=[(8,8),(20,20),(5,1000),(10,100),(30,30),(64,64),(100,100)] if a.k is None else [(a.k,a.m if a.m is not None else a.k)]
    for k,m in pairs:
        assert k>=1 and m>=1
        start=time.monotonic();X,D,E=dist(k,m);q=Fraction(X[0],2**(k*m))
        print((k,m),'P0',float(q),'error from 1/3',float(q-Fraction(1,3)),'time',time.monotonic()-start,flush=True)
        if k<=20 and m==k: print('exact probability',q,flush=True)
        if a.k is not None: print('exact magnitude count',sorted(X.items()),flush=True)
