#!/usr/bin/env python3
"""Exact rank-two support/allowed-board polynomial census via direction partitions.

Counts divided by (q-1)^2, coefficients in ordinary q, integer arithmetic.
No finite-field enumeration needed: equality of projective directions of row
kernels and column spans determines zero support, and both sides span iff
neither is monochromatic. Each unlabeled partition with k>=2 blocks contributes
(q-1)^(r+c-4) * product_{j=1}^{k-2}(q-j) on its exact active support.
"""
from itertools import combinations
from functools import lru_cache
import argparse
import numpy as np

@lru_cache(None)
def partitions(n):
    if n == 0:
        return ((),)
    return tuple(p+(i,) for p in partitions(n-1) for i in range(1+max(p,default=-1)+1))

@lru_cache(None)
def poly_coeff(s,k):
    z=[1]
    for a in [1]*(s-4)+list(range(1,k-1)):
        z=[-a*z[0]]+[z[i-1]-a*z[i] for i in range(1,len(z))]+[z[-1]]
    return tuple(z)

@lru_cache(None)
def local_exact(r,c):
    d=2*(r+c)-6
    out={}
    for p in partitions(r+c):
        if len(set(p[:r]))<2 or len(set(p[r:]))<2:
            continue
        mask=sum(1<<(i*c+j) for i in range(r) for j in range(c) if p[i]!=p[r+j])
        k=max(p)+1
        coeff=poly_coeff(r+c,k)
        z=out.setdefault(mask,np.zeros(d+1,dtype=np.int64))
        z[:len(coeff)]+=coeff
    return out

def zero_components(mask,r,c):
    """Mixed zero-components, pure isolates, completeness of each mixed block."""
    adj=[[] for _ in range(r+c)]
    for i in range(r):
        for j in range(c):
            if not (mask>>(i*c+j)&1):
                adj[i].append(r+j);adj[r+j].append(i)
    a=sum(not adj[i] for i in range(r));b=sum(not adj[r+j] for j in range(c))
    seen=set();h=0;complete=True
    for u in range(r+c):
        if u in seen or not adj[u]:continue
        todo=[u];seen.add(u);nr=nc=ne=0
        for v in todo:
            nr+=v<r;nc+=v>=r;ne+=len(adj[v])
            for w in adj[v]:
                if w not in seen:seen.add(w);todo.append(w)
        h+=1;complete &= ne==2*nr*nc
    return a,b,h,complete

@lru_cache(None)
def stirling(n,k):
    if n==0:return int(k==0)
    if k<=0 or k>n:return 0
    return stirling(n-1,k-1)+k*stirling(n-1,k)

@lru_cache(None)
def exact_component_coeff(r,c,a,b,h):
    z=np.zeros(2*(r+c)-5,dtype=np.int64)
    for p in range(a+1):
        for w in range(b+1):
            if h+p<2 or h+w<2:continue
            v=np.array(poly_coeff(r+c,h+p+w),dtype=np.int64)
            z[:len(v)]+=stirling(a,p)*stirling(b,w)*v
    return z

def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,v in enumerate(a):z[i]+=v
    for i,v in enumerate(b):z[i]+=v
    return z

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b):z[i+j]+=v*w
    return z

def power(a,k):
    z=[1]
    for _ in range(k):z=mul(z,a)
    return z

def geometric(t,k):
    z=[0]
    for i in range(k):z=add(z,power(t,i))
    return z

@lru_cache(None)
def allowed_component_coeff(r,c,a,b,h):
    t=[1,1] # q+1, hence t-1=q
    if h==0:
        H=mul(mul(t,[0,1]),mul(geometric(t,r-1),geometric(t,c-1)))
    else:
        H=add(mul(power(t,a+b),geometric(t,h-1)),mul([0,1],mul(geometric(t,a),geometric(t,b))))
    v=mul(power([-1,1],r+c-4),H)
    z=np.zeros(2*(r+c)-5,dtype=np.int64);z[:len(v)]=v
    return z

def review_census(r,c):
    """Compare three independent polynomial expressions, all local masks."""
    d=2*(r+c)-6;n=1<<(r*c);counts=local_exact(r,c)
    exact=np.zeros((n,d+1),dtype=np.int64)
    expected=np.zeros_like(exact)
    for mask,v in counts.items():exact[mask]=v
    for mask in range(n):
        a,b,h,complete=zero_components(mask,r,c)
        active=(all(any(mask>>(i*c+j)&1 for j in range(c)) for i in range(r)) and
                all(any(mask>>(i*c+j)&1 for i in range(r)) for j in range(c)))
        ec=exact_component_coeff(r,c,a,b,h) if complete and active else 0
        assert np.all(exact[mask]==ec),(r,c,mask,exact[mask],ec)
        expected[mask]=allowed_component_coeff(r,c,a,b,h)
    for j in range(r*c):
        v=exact.reshape(-1,2,1<<j,d+1);v[:,1]+=v[:,0]
    assert np.array_equal(exact,expected),(r,c)
    print(f'{r}x{c}: all {n} exact support and active allowed polynomials agree')
    return n

def census(m,n):
    d=2*(m+n)-6
    exact=np.zeros((1<<(m*n),d+1),dtype=np.int64)
    for r in range(2,m+1):
        for c in range(2,n+1):
            local=local_exact(r,c)
            for rr in combinations(range(m),r):
                for cc in combinations(range(n),c):
                    bits=[1<<(i*n+j) for i in rr for j in cc]
                    for mask,v in local.items():
                        target=sum(b for t,b in enumerate(bits) if mask>>t&1)
                        exact[target,:len(v)]+=v
    allowed=exact.copy()
    for j in range(m*n):
        v=allowed.reshape(-1,2,1<<j,d+1)
        v[:,1]+=v[:,0]
    return exact,allowed

def trim(z):
    p=list(map(int,z))
    while p and not p[-1]: p.pop()
    return p

def board(mask,m,n):
    return tuple(''.join('1' if mask>>(i*n+j)&1 else '0' for j in range(n)) for i in range(m))

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-m',type=int,default=4);ap.add_argument('--max-n',type=int,default=4);ap.add_argument('--review',action='store_true');a=ap.parse_args()
    if a.review:
        total=sum(review_census(m,n) for m in range(2,a.max_m+1) for n in range(2,a.max_n+1))
        print(f'{total} board masks, two identities per mask, all pass')
        return
    for m in range(2,a.max_m+1):
        for n in range(m,a.max_n+1):
            exact,allowed=census(m,n)
            for label,v in [('exact',exact),('allowed',allowed)]:
                bad=np.flatnonzero((v<0).any(axis=1))
                print(f'{m}x{n} {label}: {len(bad)} / {len(v)} with negative ordinary-q coefficient')
                if len(bad):
                    b=min(map(int,bad),key=lambda j:(j.bit_count(),j))
                    print('  minimal by number of entries:', b, 'edges',b.bit_count(),board(b,m,n),'coeff',trim(v[b]))
if __name__=='__main__': main()
