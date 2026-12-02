#!/usr/bin/env python3
"""Exact minimum total domination over realizations of a tree degree sequence."""
from itertools import chain
import random
from wowii369 import parts,total_dom,firstzero,modecount

def minimum(ds):
    ds=sorted(ds,reverse=True);h=sum(d>1 for d in ds)
    if h==1:return 2
    e=sum(d-1 for d in ds[2:]);t=h-2
    for s in range(2,h+1):
        if e<=2*(s//2)-2 and (t==0 or e-t<=s//2-2):return s
        e-=ds[s]-1;t-=1
    raise AssertionError('nonleaf core must suffice')

def realize(ds):
    d=sorted(ds,reverse=True);n=len(d)
    assert n>2 and sum(d)==2*n-2 and min(d)>=1
    s=minimum(d);h=sum(x>1 for x in d)
    adj=[[] for _ in d]
    def edge(a,b):adj[a].append(b);adj[b].append(a)
    if h==1:
        for i in range(1,n):edge(0,i)
        return adj,s
    e=sum(x-1 for x in d[s:]);t=h-s
    c=max((e+3)//2,e+2-t if t else 1);m=e+1-c
    assert 1<=c<=s//2 and m>=0
    compsD=[];a=0
    for j in range(c):
        k=2 if j<c-1 else s-a
        V=list(range(a,a+k));compsD.append(V);a+=k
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
    assert all(A) and all(B) and sum(map(len,A))==sum(map(len,B))==len(A)+len(B)-1
    while len(A)>1 and len(B)>1:
        if any(len(x)==1 for x in A):
            i=next(i for i,x in enumerate(A) if len(x)==1);j=next(j for j,x in enumerate(B) if len(x)>=2)
            edge(A.pop(i)[0],B[j].pop())
        else:
            j=next(j for j,x in enumerate(B) if len(x)==1);i=next(i for i,x in enumerate(A) if len(x)>=2)
            edge(B.pop(j)[0],A[i].pop())
    if len(A)==1:
        for x in B:assert len(x)==1;edge(A[0].pop(),x[0])
    else:
        for x in A:assert len(x)==1;edge(x[0],B[0].pop())
    assert [len(x) for x in adj]==d
    assert all(any(v<s for v in x) for x in adj)
    return adj,s

def gap_bound(s):
    E=s-2-s%2;best=0
    for j in range(E+1):
        B=(s+j)//2-1
        if B<1:continue
        if min(j*(x+1)+B+(B+x-1)//x for x in range(1,B+1))<=E:best=j+1
    return best

def check(N=33):
    count=0
    for n in range(3,N+1):
        for p in parts(n-2,n-2):
            ds=tuple(x+1 for x in p)+(1,)*(n-len(p));g,s=realize(ds)
            assert total_dom(g)==s,(ds,s,total_dom(g))
            L=next(j for j in range(2,n) if sum(ds[:j])>=n+j%2)
            assert s-L<=gap_bound(L),(ds,s,L,gap_bound(L))
            count+=1
        print(n,count,flush=True)
    rng=random.Random(123)
    for _ in range(1000):
        n=rng.randrange(3,400);deg=[1]*n
        for _ in range(n-2):deg[rng.randrange(n)]+=1
        g,s=realize(deg);assert total_dom(g)==s
    print('degree-sequence construction PASS',count,'sequences plus 1000 seeded samples')

def check368():
    expected={(4,4,4,4,4,4,1,1,1),(4,4,4,4,4,3,2,1,1),(4,4,4,4,4,3,1,1,1,1)}
    for n in range(3,30):
        survivors=set()
        for p in parts(n-2,n-2):
            d=tuple(x+1 for x in p)+(1,)*(n-len(p))
            L=next(s for s in range(2,n) if sum(d[:s])>=n+s%2)
            if firstzero(d)>=L:survivors.add(p)
        assert survivors==(expected if n==29 else set()),(n,survivors)
    print('WOWII 368 minimum-order partition certificate PASS')

def gap_witness(s):
    delta=gap_bound(s)
    if delta==0:
        return (max(s,2),)*s+(1,)*(s*(max(s,2)-2)+2)
    j=delta-1;B=(s+j)//2-1;E=s-2-s%2
    x=min(range(1,B+1),key=lambda x:j*(x+1)+B+(B+x-1)//x)
    q,r=divmod(B,x);parts_=[x]*(j+q)+([r] if r else [])
    M=s+x+3
    d=(M,)*s+tuple(v+2 for v in parts_)+(1,)*(2+s*(M-2)+sum(parts_))
    assert sum(v+1 for v in parts_)<=E
    return d

def check_gap(N=200):
    for s in range(2,N+1):
        d=gap_witness(s);n=len(d)
        assert sum(d)==2*n-2
        L=next(j for j in range(2,n) if sum(d[:j])>=n+j%2)
        assert L==s,(s,L)
        assert minimum(d)-L==gap_bound(s),(s,L,minimum(d),gap_bound(s))
    print('exact degree-bound gap witnesses PASS',N-1)

if __name__=='__main__':
    check();check368();check_gap()
