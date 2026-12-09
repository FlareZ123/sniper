#!/usr/bin/env python3
"""Exact minimum ordinary/total domination over positive forest degree sequences."""
from itertools import chain,combinations
from wowii369 import parts,total_dom
from degree_realization_agent30 import gap_bound

def minimum(ds,total=True):
    ds=sorted(ds,reverse=True);n=len(ds);C=n-sum(ds)//2;h=sum(d>1 for d in ds);g=2 if total else 1
    if h<=g*C:return g*C
    e=sum(d-1 for d in ds[g*C:]);t=h-g*C
    for s in range(g*C,h+1):
        if e<=2*(s//g-C) and (t==0 or e-t<=s//g-C-1):return s
        e-=ds[s]-1;t-=1
    raise AssertionError('nonleaf core must suffice')

def realize(ds,total=True):
    d=sorted(ds,reverse=True);n=len(d);C=n-sum(d)//2;h=sum(x>1 for x in d);g=2 if total else 1
    assert n>=2 and sum(d)%2==0 and C>=1 and min(d)>=1
    s=minimum(d,total);adj=[[] for _ in d]
    def edge(a,b):adj[a].append(b);adj[b].append(a)
    if h<=g*C:
        if total:
            for i in range(0,s,2):edge(i,i+1)
        V=iter(range(s,n))
        for i in range(s):
            for _ in range(d[i]-len(adj[i])):edge(i,next(V))
        assert next(V,None) is None
        return adj,s
    e=sum(x-1 for x in d[s:]);t=h-s
    a=max(C+(e+1)//2,e+C+1-t if t else C);m=e+C-a
    assert C<=a<=s//g and m>=0
    compsD=[];i=0
    for j in range(a):
        k=g if j<a-1 else s-i
        V=list(range(i,i+k));compsD.append(V);i+=k
        for u,v in zip(V,V[1:]):edge(u,v)
    if m:
        w=min(t,2*m);internal={v:1 for v in range(s,s+w)};extra=2*m-w
        for v in internal:
            x=min(extra,d[v]-2);internal[v]+=x;extra-=x
        assert extra==0
        while any(x>=2 for x in internal.values()):
            v=next(v for v,x in internal.items() if x>=2)
            u=next(u for u,x in internal.items() if x==1)
            edge(u,v);del internal[u];internal[v]-=1
        V=list(internal)
        assert len(V)%2==0
        for u,v in zip(V[::2],V[1::2]):edge(u,v)
    compsU=[];seen=set()
    for i in range(s,n):
        if i in seen:continue
        V=[i];seen.add(i)
        for u in V:
            for v in adj[u]:
                if v not in seen:seen.add(v);V.append(v)
        compsU.append(V)
    assert len(compsU)==n-s-m
    def stubs(V):return list(chain.from_iterable([v]*(d[v]-len(adj[v])) for v in V))
    A=[stubs(V) for V in compsD];B=[stubs(V) for V in compsU]
    assert all(A) and all(B) and sum(map(len,A))==sum(map(len,B))==len(A)+len(B)-C
    while A:
        if all(len(x)==1 for x in A):
            V=iter(x[0] for x in A)
            for x in B:
                for v in x:edge(next(V),v)
            assert next(V,None) is None;break
        if all(len(x)==1 for x in B):
            V=iter(x[0] for x in B)
            for x in A:
                for v in x:edge(v,next(V))
            assert next(V,None) is None;break
        if any(len(x)==1 for x in A):
            i=next(i for i,x in enumerate(A) if len(x)==1);j=next(j for j,x in enumerate(B) if len(x)>=2)
            edge(A.pop(i)[0],B[j].pop())
        else:
            j=next(j for j,x in enumerate(B) if len(x)==1);i=next(i for i,x in enumerate(A) if len(x)>=2)
            edge(B.pop(j)[0],A[i].pop())
    assert [len(x) for x in adj]==d
    return adj,s

def components(adj):
    seen=set()
    for i in range(len(adj)):
        if i in seen:continue
        V=[i];seen.add(i)
        for u in V:
            for v in adj[u]:
                if v not in seen:seen.add(v);V.append(v)
        assert sum(len(adj[v]) for v in V)==2*(len(V)-1)
        idx={v:j for j,v in enumerate(V)}
        yield [[idx[v] for v in adj[u]] for u in V]

def ordinary(adj):
    n=len(adj)
    for k in range(1,n+1):
        for I in combinations(range(n),k):
            S=set(I)
            if all(i in S or any(v in S for v in adj[i]) for i in range(n)):return k

def check(N=25):
    count=0
    for n in range(2,N+1):
        for C in range(1,n//2+1):
            for p in parts(n-2*C,n-2*C):
                d=tuple(x+1 for x in p)+(1,)*(n-len(p))
                for total in (True,False):
                    adj,s=realize(d,total);cs=list(components(adj));assert len(cs)==C
                    assert sorted(map(len,adj),reverse=True)==list(d)
                    assert all((not total and i<s) or any(v<s for v in x) for i,x in enumerate(adj))
                    if total:assert sum(total_dom(x) for x in cs)==s
                    elif n<=16:assert sum(ordinary(x) for x in cs)==s
                count+=1
    print('forest realization PASS',count)
    for s in range(2,500):
        p=s%2
        got=0 if s<4 else 1+max(2*((s-2-p)//28),2*((s-5*p-14)//28)+1)
        assert got==gap_bound(s)
    for m in range(1,500):
        b=0
        for j in range(2*m+1):
            B=m+j
            if min(j*(x+1)+B+(B+x-1)//x for x in range(1,B+1))<=2*m:b=j+1
        assert b==1+m//8
    print('997 closed-gap comparisons PASS')

if __name__=='__main__':check()
