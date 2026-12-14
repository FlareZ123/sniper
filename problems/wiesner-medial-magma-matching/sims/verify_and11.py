#!/usr/bin/env python3
"""Exact standard-library replay of the stable-AND mixed-resource certificates.
No optimizer, floating point, NumPy, or SciPy used. Every asserted excluded
profile is checked over all row-histogram orbits. Surviving profiles are NOT
asserted feasible. See im-results/stable-and-mixed-resources-agent11.md.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb, factorial
from pathlib import Path
import base64,gzip,json,sys

@lru_cache(None)
def parts(s,k,cap=None):
    if s<0:return ()
    if k==0:return ((),) if s==0 else ()
    cap=s if cap is None else min(s,cap)
    return tuple((v,)+r for v in range(cap,(s+k-1)//k-1,-1) for r in parts(s-v,k-1,v))

@lru_cache(None)
def shapes(s,q):
    return tuple((v,)+r for v in range(s+1) for r in parts(s-v,q-1))

def mult(s):
    ans=factorial(len(s))
    for k in Counter(s).values():ans//=factorial(k)
    return ans

@lru_cache(None)
def dom(h,v):
    # Number of distinct assignments of the multiset v to labelled slots,
    # coordinatewise bounded by h. Repeated entries are not overcounted.
    if not h:return int(not v)
    ans=0
    for a in set(v):
        if a<=h[0]:
            w=list(v);w.remove(a);ans+=dom(h[1:],tuple(w))
    return ans

def rescharge(h,v,p):
    if h[0]<v[0] or h[p]<v[p]:return 0
    return dom(h[1:p],v[1:p])*dom(h[p+1:],v[p+1:])

def Q(x):return sum(comb(z,2) for z in x)

def bal(s,q):
    a,b=divmod(s,q);return (q-b)*comb(a,2)+b*comb(a+1,2)

@lru_cache(None)
def grid(s,z):return sum(sorted(i+j for i in range(s) for j in range(s))[:z])

def gridbal(s,z,q):
    a,b=divmod(z,q);return (q-b)*grid(s,a)+b*grid(s,a+1)

def offcap(q,d):
    # At most q*d bins of each successive marginal price 1,2,...,q-1.
    budget=d*comb(q,2);ans=0
    for t in range(1,q):
        v=min(q*d,budget//t);ans+=v;budget-=v*t
        if v<q*d:break
    return ans

@lru_cache(None)
def splitq(g,s):
    # independent minimal within-cohort collision cost in a split column
    prices=sorted(t for c in g for t in range(c))
    assert 0<=s<=len(prices)
    return sum(prices[:s])

def ttuple(x):return tuple(ttuple(y) for y in x) if isinstance(x,list) else x

class Case:
    def __init__(self,n,m,b,k,level=1):
        self.n=n;self.m=m;self.b=b;self.k=k;self.p=p=m-b;self.a=a=n-m;self.u=u=a-k;self.R=R=(n-1)//2;self.d=d=R-m;self.K=K=b+k;self.N=(u,k,p,b);self.level=level
        self.G={'c':(0,),'rest0':tuple(range(1,p)),'d':(p,),'rest1':tuple(range(p+1,m))}
        self.capQ=R*comb(a,2)-(gridbal(a,a*a-k*k,p)+gridbal(a,k*k,b)+1)//2
        self.cap0=R*comb(u,2)-(gridbal(u,u*u,p)+1)//2-k*bal(u,p)
        self.cap1=R*comb(k,2)-(gridbal(k,k*k,b)+1)//2-u*bal(k,p)
    def rows(self,j):
        n,m,b,k,p,a,u,R,d,K=self.n,self.m,self.b,self.k,self.p,self.a,self.u,self.R,self.d,self.K
        s=K if j in (1,3) else 0
        for x,y in product(shapes(n-s,p),shapes(s,b)):
            h=x+y;g=list(h)
            if j==2:
                if h[0]<m:continue
                g[0]-=m
                if a>p*d and sum(z>d for z in g[:p])!=1:continue
            if j==3:
                if h[0]<p or h[p]<b:continue
                g[0]-=p;g[p]-=b
                if k>b*d and sum(z>d for z in g[p:])!=1:continue
                if a>p*d and a-(p-1)*d>d+b and max(g[:p])>d+b:continue
            if self.level>=2 and j<2:
                if a>p*d:
                    H=a-(p-1)*d
                    if min(h[0],m+H)>R or any(min(h[0],m)+min(z,H)>R for z in h[1:p]):continue
                if k>b*d:
                    H=k-(b-1)*d
                    if min(h[0],p)+min(h[p],b+H)>R:continue
                    if any(min(h[0],p)+min(h[p],b)+min(z,H)>R for z in h[p+1:]):continue
            yield h,tuple(g)
    def cap(self,z):
        n,m,b,k,p,a,u,R,d,K=self.n,self.m,self.b,self.k,self.p,self.a,self.u,self.R,self.d,self.K
        if isinstance(z,tuple):
            if z[0]=='sub':assert sum(z[1])==R+1;v=z[1]
            elif z[0]=='mixed':
                _,kind,t,v=z;assert (kind in (2,3) and t==d+1 or kind==4 and t==d+b+1) and sum(v)==t
            elif z[0]=='supp':
                _,kind,ss,base,ix,t=z;P,L,s=self.struct(kind,ss,base);C=min(2*len(ix),len(ix)+L//t);return (C//2)*s+C%2
            elif z[0]=='layer':
                _,kind,ss,base,rr=z;P,L,s=self.struct(kind,ss,base)
                return P+sum(len(ix)*comb(r+1,2) for ix,t,r in rr)
            else:raise ValueError(z)
            assert len(v)==m and min(v)>=0 and tuple(sorted(v[1:p],reverse=True))==v[1:p] and tuple(sorted(v[p+1:],reverse=True))==v[p+1:]
            return mult(v[1:p])*mult(v[p+1:])
        if z=='mixed-Q':return self.capQ
        if z=='unmarked-Q':assert u>=2;return self.cap0
        if z=='marked-Q':assert k>=2;return self.cap1
        if z=='B0-offowner':assert a>p*d;return offcap(p,d)
        if z=='B1-marked-offowner':assert k>b*d;return offcap(b,d)
        if z in ('B0-owner-c','B0-owner-c-reverse'):assert a>p*d;return 1 if z[-1]=='c' else -1
        if z in ('B1-owner-d-exact','B1-owner-d-reverse'):assert k>b*d;return 1 if z.endswith('-exact') else -1
        if z.startswith('B0-owner-'):assert a>p*d
        if z.startswith('B1-owner-'):assert k>b*d
        assert z.startswith(('total-','A0-B1-','B1-support-','B0-support-','B0-owner-','B1-owner-')),z
        return 0
    def struct(self,kind,ss,base):
        m,b,k,p,R,d,K=self.m,self.b,self.k,self.p,self.R,self.d,self.K
        assert kind in (0,1) and len(ss)==len(set(ss)) and all(self.N[j]>0 and (kind==0 or j>=2) for j in ss)
        s=sum(self.N[j] for j in ss);assert s>=2
        lower=[(0,)*m,tuple(K if b==1 and i==p else 0 for i in range(m)),tuple(m if i==0 else 0 for i in range(m)),tuple(p if i==0 else (K if b==1 else b) if i==p else 0 for i in range(m))] if kind==0 else [(0,)*m]*3+[tuple(k if b==1 and i==p else 0 for i in range(m))]
        assert base==tuple(min(lower[j][i] for j in ss) for i in range(m))
        P=R*comb(s,2) if kind==0 else d*comb(s,2)+(b*self.N[2]*self.N[3] if len(ss)==2 else 0)
        L=R if kind==0 else d+(b if len(ss)==2 else 0)
        return P-sum(base)*comb(s,2),L-sum(base),s
    def coef(self,z,j,h,g):
        n,m,b,k,p,a,u,R,d,K=self.n,self.m,self.b,self.k,self.p,self.a,self.u,self.R,self.d,self.K
        if isinstance(z,tuple):
            if z[0]=='sub':return rescharge(h,z[1],p)
            if z[0]=='mixed':return rescharge(g,z[3],p) if j==z[1] or z[1]==4 and j>=2 else 0
            if z[0]=='supp':
                _,kind,ss,base,ix,t=z
                return sum((h if kind==0 else g)[i]-base[i]>=t for i in ix) if j in ss else 0
            if z[0]=='layer':
                _,kind,ss,base,rr=z;v=h if kind==0 else g
                return sum(r*sum(v[i]-base[i]>=t for i in ix) for ix,t,r in rr) if j in ss else 0
            raise ValueError(z)
        if z=='mixed-Q':return Q(g) if j>=2 else 0
        if z=='unmarked-Q':return splitq(g[:p],u) if j==2 else Q(g[:p]) if j==3 else 0
        if z=='marked-Q':return splitq(g[:p],k) if j==2 else Q(g[p:]) if j==3 else 0
        if z=='B0-offowner':return a-max(g[:p]) if j==2 else 0
        if z=='B1-marked-offowner':return k-max(g[p:]) if j==3 else 0
        if z in ('B0-owner-c','B0-owner-c-reverse'):return (1 if z[-1]=='c' else -1)*int(j==2 and g[0]>d)
        if z in ('B1-owner-d-exact','B1-owner-d-reverse'):return (1 if z.endswith('-exact') else -1)*int(j==3 and g[p]>d)
        if z.startswith('total-'):
            ix=self.G[z[6:]];return sum(g[i] for i in ix) if j>=2 else -sum(h[i] for i in ix)
        if z.startswith('A0-B1-'):
            ix=self.G[z[6:]];return sum(g[i] for i in ix) if j==3 else -sum(h[i] for i in ix) if j==0 else 0
        if z.startswith('B1-support-'):
            ix=self.G[z[11:]];cohort=int(ix[0]>=p);return sum(g[i] for i in ix) if j==3 else -b*sum(h[i]>0 for i in ix) if j==cohort else 0
        if z.startswith('B0-support-'):
            ix=self.G[z[11:]];return sum(g[i] for i in ix) if j==2 else -p*sum(h[i]>0 for i in ix) if j<2 else 0
        if z.startswith('B0-owner-'):
            name,t=z[len('B0-owner-'):].rsplit('-',1) if not z.endswith('--1') else (z[len('B0-owner-'):-3],'-1')
            cohort=int(t);other={-1:0,0:k,1:u}[cohort];ix=tuple(range(p)) if name=='support' else self.G[name]
            if j==2:return sum(max(0,g[i]-other) for i in ix if g[i]>d)
            return -sum(h[i]>0 for i in ix) if j<2 and (cohort==-1 or cohort==j) else 0
        if z.startswith('B1-owner-'):
            name=z[len('B1-owner-'):];ix=tuple(range(p,m)) if name=='marked-support' else self.G[name]
            if j==3:return sum(g[i] for i in ix if g[i]>d)
            return -sum(h[i]>0 for i in ix) if j==1 else 0
        raise ValueError(z)

def verify(x):
    C=Case(*(x[k] for k in ('n','m','b','k')),level=x.get('level',1))
    if x['status']=='empty':
        assert C.N[x['j']]>0 and not next(C.rows(x['j']),None);return None
    assert x['status']=='excluded';ws=[(ttuple(z),w) for z,w in x['weights']];assert all(type(w) is int and w>0 for z,w in ws)
    cap=sum(C.cap(z)*w for z,w in ws)
    mins=[min(sum(w*C.coef(z,j,h,g) for z,w in ws) for h,g in C.rows(j)) if N else 0 for j,N in enumerate(C.N)]
    gap=sum(N*d for N,d in zip(C.N,mins))-cap
    assert gap==x['gap'] and gap>0,(x,gap,mins,cap)
    return gap

def main(path):
    raw=Path(path).read_bytes();records=json.loads(gzip.decompress(base64.b64decode(raw)) if path.endswith('.b64') else raw)
    seen=set();counts=Counter();gaps=[]
    for x in records:
        key=tuple(x[k] for k in ('n','m','b','k'));assert key not in seen;seen.add(key)
        gap=verify(x);counts[key[:2]]+=1
        if gap is not None:gaps.append(gap)
    print('PASS',len(seen),'exactly excluded profiles;',dict(sorted(counts.items())),'minimum positive gap',min(gaps))

if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else str(Path(__file__).with_name('stable-and-mixed-resources11.json.gz.b64')))
