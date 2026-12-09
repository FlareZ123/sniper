#!/usr/bin/env python3
"""Independent graph-ring SNF checks and rooted bundle-tree recurrence.
Python 3; sympy. Run directly. No native or floating point calculations.
"""
from collections import Counter, deque
from itertools import product
import random
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def mul(p,q):
    z=Counter()
    for i,c in p.items():
        for j,e in q.items():z[i+j]+=c*e
    return +z


def shift(p,k):return Counter({i+k:c for i,c in p.items()})


def path(m,l):
    d=m-1
    p=Counter();T=Counter(range(d));F=Counter(range(d-1))
    for k in range(1,l):
        p=mul(p,T)
        if k%2:p+=shift(F,(k//2)*(d-1))
    return p,Counter({(l//2)*(d-1):1})


def bundle(m,ls):
    # Types E=0, diagonal=1, edge=2, mixed=3; parallel is bitwise OR.
    q=Counter({(0,0):1})
    for l in ls:
        p,r=path(m,l);z=Counter()
        for (u,s),c in q.items():
            for k,e in p.items():z[u,s+k]+=c*e
            for k,e in r.items():z[u|(2 if l%2 else 1),s+k]+=c*e
        q=z
    return q


def transfer(m,u,a):
    d=m-1
    if u==0:return [(m,i) if i<a else (0,i) for i in range(m)]
    if u==1:return [(a,0)]
    if u==3:return [(min(a,d),0)]
    if a==0 or a==m:return [(a,i) for i in range(d)]
    return ([(m,i) for i in range(a-1)]+[(m-a,a-1)]+
            [(0,i) for i in range(a,d)])


def merge(q,r):
    z=Counter()
    for (a,i),c in q.items():
        for (b,j),e in r.items():z[min(a,b),i+j]+=c*e
    return z


def predict(m,n,edges,decor):
    # edges are (u,v,tuple of positive path lengths), skeleton is a forest.
    adj=[[] for _ in range(n)]
    for u,v,ls in edges:
        b=bundle(m,ls);adj[u].append((v,b));adj[v].append((u,b))
    seen=set()
    def dfs(v,parent):
        assert v not in seen;seen.add(v)
        q=Counter({(decor.get(v,m),0):1})
        for w,b in adj[v]:
            if w==parent:continue
            child=dfs(w,v);r=Counter()
            for (a,i),c in child.items():
                for (u,j),e in b.items():
                    for h,k in transfer(m,u,a):r[h,i+j+k]+=c*e
            q=merge(q,r)
        return q
    f=Counter({0:1});t=Counter()
    for v in range(n):
        if v in seen:continue
        q=dfs(v,-1);ff=Counter();tt=Counter()
        for (a,s),c in q.items():
            for k in range(m):(ff if k<a else tt)[s+k]+=c
        t=mul(t,ff)+mul(f,tt)+mul(t,tt);f=mul(f,ff)
    return f,t


def expand(n,bundles):
    ed=[]
    for u,v,ls in bundles:
        assert ls and all(l>=1 for l in ls) and ls.count(1)<=1
        for l in ls:
            p=u
            for k in range(l-1):
                ed.append((p,n));p=n;n+=1
            ed.append((p,v))
    assert len(set(tuple(sorted(e)) for e in ed))==len(ed)
    return n,ed


def vecs(n,d,k):
    if n==0:
        if k==0:yield ()
        return
    for a in range(max(0,k-d*(n-1)),min(d,k)+1):
        for b in vecs(n-1,d,k-a):yield (a,)+b


def literal(m,n,edges,decor):
    """Integer graph-ring presentation; direct h-relations plus m*x^a.
    Sparse unit pivoting is unimodular, then exact SNF over ZZ.
    Returns free ranks and full nonunit invariant-factor lists per grade.
    """
    d=m-1;f=Counter();t={};maxrows=0
    for k in range(n*d+1):
        b=list(vecs(n,d,k));N=len(b);maxrows=max(maxrows,N)
        ids={x:i for i,x in enumerate(b)};cols=[]
        for u,v in edges:
            for a in vecs(n-1,d,k-d):
                j=a[0];others=iter(a[1:]);z=[0 if i in (u,v) else next(others) for i in range(n)]
                col={}
                for i in range(j,d+1):
                    z[u]=i;z[v]=d+j-i;col[ids[tuple(z)]]=1
                cols.append(col)
        for v,a in decor.items():
            if a<m:
                cols.extend({i:m} for i,z in enumerate(b) if z[v]>=a)
        incidence=[set() for _ in range(N)]
        for i,col in enumerate(cols):
            for r in col:incidence[r].add(i)
        q=deque(range(len(cols)));piv=0
        while q:
            i=q.popleft();c=cols[i]
            if not c:continue
            units=[r for r,z in c.items() if abs(z)==1]
            if not units:continue
            r=min(units,key=lambda r:len(incidence[r]));a=c[r]
            for j in list(incidence[r]):
                if j==i:continue
                cj=cols[j];v=cj[r]*a
                for s,w in c.items():
                    x=cj.get(s,0)-v*w
                    if x:cj[s]=x;incidence[s].add(j)
                    elif s in cj:del cj[s];incidence[s].discard(j)
                q.append(j)
            for s in c:incidence[s].remove(i)
            c.clear();piv+=1
        rem=[c for c in cols if c];rank=piv;fac=[]
        if rem:
            rr=sorted(set().union(*(c.keys() for c in rem)))
            M=Matrix(len(rr),len(rem),lambda i,j:rem[j].get(rr[i],0));S=smith_normal_form(M,domain=ZZ)
            diag=[abs(int(S[i,i])) for i in range(min(S.shape))]
            rank+=sum(x!=0 for x in diag);fac=[x for x in diag if x>1]
        if N>rank:f[k]=N-rank
        if fac:t[k]=fac
    return f,t,maxrows


def endpoints(m,ls):
    d=m-1
    if not ls:return Counter()
    g=Counter({0:1});p=Counter({0:1})
    for l in ls:
        x,y=path(m,l);g=mul(g,x+y);p=mul(p,x)
    g=g-p
    if d==1:
        assert g==Counter({0:1});return g
    direct=1 in ls;rest=[l for l in ls if l>1]
    u=[(l-1)*d-l for l in rest];s=[(l//2)*(d-1) for l in rest]
    diff=[a-b for a,b in zip(s,u)];zero=diff.count(0)
    if direct:
        lo=0;lc=1;hi=sum(u);hc=2**zero
    else:
        lo=min(s);lc=s.count(lo)
        if max(diff)>0:
            hi=sum(u)+sum(max(0,x) for x in diff);hc=2**zero
        elif max(diff)==0:
            hi=sum(u);hc=2**zero-1
        else:
            hi=sum(u)+max(diff);hc=diff.count(max(diff))
    assert set(g)==set(range(lo,hi+1)),(m,ls,g,lo,hi)
    assert g[lo]==lc and g[hi]==hc,(m,ls,g,lc,hc)
    return g


def main():
    stats=Counter();rng=random.Random(13741354)
    for m in range(2,8):
        for parity in (0,1):
            lens=list(range(2 if parity==0 else 3,14,2))
            for _ in range(200):
                ls=[rng.choice(lens) for _ in range(rng.randint(1,5))]
                if parity and rng.randrange(2):ls.append(1)
                endpoints(m,ls);stats['endpoint_polynomials']+=1
    def check(m,n,b,dec):
        N,e=expand(n,b);f,t=predict(m,n,b,dec);f0,t0,rows=literal(m,N,e,dec)
        assert f==f0 and {k:[m]*v for k,v in t.items()}==t0,(m,n,b,dec,f,t,f0,t0)
        stats['graph_presentations']+=1;stats['grades']+=N*(m-1)+1
        stats['max_rows']=max(stats['max_rows'],rows)
    # Exact edge transfer in combination with every possible parent quotient.
    for m in range(2,9):
        for a,b in product(range(m+1),repeat=2):check(m,2,[(0,1,(1,))],{0:a,1:b})
    # Single and multiple bundles, connected or disconnected; decorated leaves.
    for m in range(2,6):
        for ls in [(1,),(2,),(3,),(1,2),(1,3),(2,2),(2,3),(1,2,2)]:
            for dec in ({},{0:m-1},{1:1,0:0}):check(m,2,[(0,1,ls)],dec)
    for m in range(2,5):
        for _ in range(30):
            n=rng.randint(1,4);b=[]
            for v in range(1,n):
                if rng.randrange(5):b.append((v,rng.randrange(v),rng.choice([(1,),(2,),(1,2),(2,2)])))
            N,_=expand(n,b)
            if N> (8 if m<=3 else 6):continue
            dec={v:rng.randrange(m+1) for v in range(n) if rng.randrange(2)}
            check(m,n,b,dec)
    print(dict(stats));print('ALL EXACT CHECKS PASSED')

if __name__=='__main__':main()
