#!/usr/bin/env python3
"""Exact attainment and attained frequency hull extrema."""
from collections import Counter,defaultdict,deque
from itertools import permutations
from fractions import Fraction as F
from factorial_entropy_agent27 import graph,mean,face_ranges

def attainment(A,d,patterns=None):
    N,g,E,initial,accept=graph(A,d,details=True)
    alpha,_=mean(g,E)
    if not accept:return alpha,None,None
    a,b=alpha.numerator,alpha.denominator
    h=[None]*g
    for u,(r,ps) in initial.items():h[u]=b*r-a*d
    for _ in range(g):
        hh=h.copy()
        for u,v,r,p in E:
            if h[u] is None:continue
            z=h[u]+b*r-a
            if hh[v] is None or z>hh[v]:hh[v]=z
        if hh==h:break
        h=hh
    else:raise AssertionError('positive transformed cycle')
    best=max(h[v] for v in accept)
    assert best<=0
    if best<0 or patterns is None:return alpha,F(-best,b),None
    initial={u:ps for u,(r,ps) in initial.items() if h[u]==b*r-a*d}
    accept={u for u in accept if h[u]==0}
    T=[(u,v,r,p) for u,v,r,p in E if h[v]==h[u]+b*r-a]
    def reached(starts,edges):
        adj=defaultdict(list)
        for u,v,r,p in edges:adj[u].append(v)
        good=set(starts);q=deque(good)
        while q:
            for v in adj[q.popleft()]:
                if v not in good:good.add(v);q.append(v)
        return good
    good=reached(initial,T)&reached(accept,[(v,u,r,p) for u,v,r,p in T])
    I={u:i for i,u in enumerate(sorted(good))};n=len(I)
    T=[(I[u],I[v],r,p) for u,v,r,p in T if u in good and v in good]
    initial={I[u]:ps for u,ps in initial.items() if u in good};accept={I[u] for u in accept if u in good}
    def maximum(pat,neg):
        def w(p):return int((p==pat)!=neg)
        E2=[(u,v,w(p),p) for u,v,r,p in T];ans=mean(n,E2)[0]
        a=[-n-d-1]*n
        for u,ps in initial.items():a[u]=sum(w(p) for p in ps)
        for t in range(n):
            c=max(a[v] for v in accept)
            if c>=0:ans=max(ans,F(c,t+d))
            nxt=[-n-d-1]*n
            for u,v,r,p in E2:
                if a[u]>=0:nxt[v]=max(nxt[v],a[u]+r)
            a=nxt
        return ans
    R=tuple((1-maximum(p,True),maximum(p,False)) for p in patterns)
    return alpha,F(0),R

if __name__=='__main__':
    P=list(permutations(range(1,4)));C=Counter();examples=[];strict=[]
    for mask in range(64):
        A={p for i,p in enumerate(P) if mask>>i&1};a,deficit,R=attainment(A,2,P)
        C[a,deficit]+=1
        if deficit:examples.append((mask,deficit))
        if R is not None:
            N,g,E=graph(A,2);b,S=face_ranges(g,E,P)
            assert a==b and all(x<=z<=w<=y for (x,y),(z,w) in zip(S,R))
            if R!=S:strict.append((mask,R,S))
    assert C==Counter({(F(0),F(0)):27,(F(1),F(0)):18,(F(1,2),F(0)):8,(F(0),None):7,(F(1,2),F(1,2)):4})
    assert examples==[(13,F(1,2)),(19,F(1,2)),(44,F(1,2)),(50,F(1,2))]
    assert not strict
    print(C);print('nonattained',examples);print('strict hull shrinkage among triple supports',len(strict))
    print('ALL 64 EXACT ATTAINMENT CHECKS PASS')
