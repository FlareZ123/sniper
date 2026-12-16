#!/usr/bin/env python3
"""Exact, dependency-free checker for A141-peak8-v1 Farkas certificates."""
import itertools as it
import json, gzip, math, sys
from functools import lru_cache
N=512

def require(p):
    if not p: raise ValueError('certificate check failed')

def profiles(a):
    b=47-a; e=a*b-N
    def rec(j,m,ls):
        if j==0:
            if m==0: yield tuple(reversed(ls))
            return
        for n in range(m//j+1): yield from rec(j-1,m-j*n,ls+[n])
    for p in rec(7,e,[]):
        if not p[6]: continue
        q=sum(j*j*n for j,n in enumerate(p,1));t=sum(p[::2]);m=sum((j+1)*n for j,n in enumerate(p,1) if j%2)
        if (q+e)%4 or a*t<N-b+m: continue
        if a==23 and q<68: continue
        h=[j for j,n in enumerate(p,1) if j>=2 for _ in range(n)]
        repeat=sum(j>=3 for j in h)>=4
        def cap(x,y):return min((x+1)//2,(y+1)//2) if repeat else 1
        if sum(j*(j+1)//2 for j in h)>p[0]+2*sum(cap(x,y) for x,y in it.combinations(h,2)):continue
        if any(j*(j+1)//2>p[0]+sum(cap(j,k) for k in h)-cap(j,j) for j in h):continue
        if (e+t)//2<32:continue
        yield p

@lru_cache(None)
def K(n,w,d):
    return sum((-1)**i*math.comb(w,i)*math.comb(n-w,d-i) for i in range(max(0,d-(n-w)),min(w,d)+1))

def verify(a,p,zero,s0,terms):
    b=47-a;e=a*b-N;t=sum(p[::2]);R=(e+t)//2-32
    ds=[(j,n-(j==7)) for j,n in enumerate(p,1) if n-(j==7)>0]
    ns=[8-(zero==1),a-8-(zero==2),b-8-(zero==3)]+[n for j,n in ds];l=len(ns)
    def data(w):
        c=8-2*w[0];u=a-2*(w[0]+w[1]);v=b-2*(w[0]+w[2]);f=4+sum((j+1)//2*(n-2*x) for (j,n),x in zip(ds,w[3:]));g=f-c*c//2
        return u,v,g
    def mask(m,w):
        return int(sum(x for i,x in enumerate((*w,w[0]+w[2])) if (m>>i)&1)%2==0)
    rows=[]
    for desc,mul in terms:
        require(type(mul) is int and mul!=0)
        typ=desc[0];eq=False;rhs=0
        if typ=='inc':
            require(len(desc)==2 and 0<=desc[1]<len(ds));j,n=ds[desc[1]];rhs=N*(j+1)*n;eq=True
        elif typ=='g0':require(len(desc)==1);eq=True
        elif typ=='subgroup_lower':
            require(len(desc)==2 and 0<desc[1]<(1<<(l+1)));rhs=N//2
        elif typ in ('k','gk'):
            require(len(desc)==(3 if typ=='k' else 2));d=desc[-1];m=desc[1] if typ=='k' else 0
            require(len(d)==l and all(type(x) is int and 0<=x<=n for x,n in zip(d,ns)) and sum(d)>0)
            if typ=='k':
                require(0<=m<(1<<(l+1)))
                if m==0:
                    supp=[i for i,x in enumerate(d) if x]
                    eq=sum(d)==1 or (sum(d)==2 and (len(supp)==1 or max(supp)<3 or min(supp)>=3))
        else:raise ValueError(typ)
        require(eq or mul>0);rows.append((desc,mul,rhs))
    def combined(w):
        u,v,g=data(w);z=0
        for desc,mul,rhs in rows:
            typ=desc[0]
            if typ=='inc':x=u*v*(ns[3+desc[1]]-2*w[3+desc[1]])
            elif typ=='g0':x=g
            elif typ=='subgroup_lower':x=mask(desc[1],w)
            else:
                x=math.prod(K(n,y,d) for n,y,d in zip(ns,w,desc[-1]))
                x*=g if typ=='gk' else mask(desc[1],w)
            z+=mul*x
        return z
    gap=sum(mul*rhs for desc,mul,rhs in rows)-combined((0,)*l)
    require(gap>0);cnt=0
    for wds in it.product(*(range(n+1) for j,n in ds)):
        pe=7+sum(j*(n-2*x) for (j,n),x in zip(ds,wds));ff=4+sum((j+1)//2*(n-2*x) for (j,n),x in zip(ds,wds))
        for wc in range(ns[0]+1):
            if abs(ff-(8-2*wc)**2//2)>R:continue
            for wu in range(ns[1]+1):
                if (wc+wu)%2:continue
                u=a-2*(wc+wu)
                if pe%u:continue
                v=pe//u
                if abs(v)>b or v%2:continue
                wb=(b-v)//2;wv=wb-wc
                if not 0<=wv<=ns[2] or (s0 and wb%2):continue
                require(combined((wc,wu,wv)+wds)<=0);cnt+=1
    return cnt,gap

def main(path):
    with (gzip.open(path,'rt') if path.endswith('.gz') else open(path)) as f:obj=json.load(f)
    require(obj['schema']=='A141-peak8-v1')
    wanted={(a,p,z,s) for a in (23,25) for p in profiles(a) for z in range(4) for s in range(2)}
    print('profiles:',[(a,len(list(profiles(a)))) for a in (23,25)])
    seen=set();count=0;mingap=None
    for a,p,z,s,terms in obj['certs']:
        key=(a,tuple(p),z,s);require(key in wanted and key not in seen)
        n,gap=verify(a,p,z,s,terms);seen.add(key);count+=n;mingap=gap if mingap is None else min(mingap,gap)
    require(seen==wanted)
    print(f'PASS: {len(seen)} exact certificates, {count} nonprincipal columns, minimum positive gap {mingap}')
if __name__=='__main__':main(sys.argv[1])
