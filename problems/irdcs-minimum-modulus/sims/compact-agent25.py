#!/usr/bin/env python3
"""Positive replay of 40 explicit seeds. No solver or external dependency."""
from collections import defaultdict
from pathlib import Path
from functools import lru_cache
MAX=128

def unpack(n,ms):
    todo=set(range(n));c={}
    for m in ms:
        assert m not in c and m>=2
        r=min(todo);assert r<m and r+m<n
        p=set(range(r,n,m));assert p<=todo
        todo-=p;c[m]=r
    assert not todo
    return c

def verify(n,c):
    s=set(range(n))
    for m,r in c.items():
        assert 0<=r<m and m>=2 and r+m<n
        p=set(range(r,n,m));assert p<=s;s-=p
    assert not s
    return c

def shifted(n,c):
    good=lambda x:sum(x%m==r for m,r in c.items())==1
    lo=0;hi=n
    while lo>-128 and good(lo-1):lo-=1
    while hi<n+128 and good(hi):hi+=1
    done=set()
    for s in range(lo,hi):
        d={m:(r-s)%m for m,r in c.items()}
        low=max(m+r+1 for m,r in d.items())
        for k in range(low,min(MAX,hi-s)+1):
            if k not in done:
                done.add(k);yield k,verify(k,d)

def split(n,c):
    for k in (2,3,4):
        if any(m%k for m in c):continue
        for r in range(k):
            d={m//k:a//k for m,a in c.items() if a%k==r}
            if not d or 1 in d:continue
            j=(n+k-1-r)//k
            yield j,verify(j,d)

def preprocess(n,c):
    pools=defaultdict(dict);stack=[(n,c)];seen=set()
    while stack:
        n,c=stack.pop();key=(n,tuple(sorted(c.items())))
        if key in seen:continue
        seen.add(key)
        for k,d in shifted(n,c):
            S=frozenset(d)
            if S not in pools[k]:
                pools[k][S]=d;stack.extend(split(k,d))
    return pools

def lift(c,k,r):return {k*m:k*a+r for m,a in c.items()}

def closure(Ps,cap=3000):
    D=[{} for _ in range(MAX+1)]
    for p in Ps:
        for n,pool in p.items():D[n].update(pool)
    def add(n,c):
        if len(D[n])>=cap:return
        D[n].setdefault(frozenset(c),c)
    for n in range(2,MAX+1):
        for r in range(2):
            j=(n+1-r)//2
            if j<n and (n+r)//2>=2:
                for c in D[j].values():add(n,{2:1-r,**lift(c,2,r)})
        a=(n+1)//2;b=n//2
        for U,c in D[a].items():
            if len(D[n])>=cap:break
            for V,d in D[b].items():
                if U.isdisjoint(V):add(n,{**lift(c,2,0),**lift(d,2,1)})
                if len(D[n])>=cap:break
        sizes=[(n+2-r)//3 for r in range(3)]
        seen=set()
        for t in range(3):
            r,s=[i for i in range(3) if i!=t]
            a,b=sizes[r],sizes[s]
            if sizes[t]<2 or (a,b) in seen:continue
            seen.add((a,b))
            for U,c in D[a].items():
                if len(D[n])>=cap:break
                for V,d in D[b].items():
                    if U.isdisjoint(V):add(n,{3:t,**lift(c,3,r),**lift(d,3,s)})
                    if len(D[n])>=cap:break
    for n in range(2,MAX+1):
        for c in D[n].values():verify(n,c)
    return D

def main():
    records=[]
    for line in Path(__file__).with_name('compact-agent25.txt').read_text().splitlines():
        tag,n,*ms=line.split();records.append((tag,int(n),unpack(int(n),map(int,ms))))
    assert len(records)==40 and len({t for t,_,_ in records})==40
    Ps=[preprocess(n,c) for tag,n,c in records]
    D=closure(Ps)
    print('preprocess entries',sum(sum(map(len,p.values())) for p in Ps),'closure',sum(map(len,D)),'max pool',max(map(len,D)))
    A={};P={};S={}
    for n in range(41,82):
        A[n]=next(c for U,c in D[n].items() if all(m%3 for m in U));verify(n,A[n])
    for n in range(43,129):
        u,v=next((c,d) for U,c in D[n].items() if 2 in U for V,d in D[n].items() if 3 in V and U.isdisjoint(V))
        P[n]=verify(n,u),verify(n,v);assert 2 in u and 3 in v and u.keys().isdisjoint(v)
    for n in range(17,129):
        S[n]=next(c for U,c in D[n].items() if min(U)>=3 and (n<25 or {3,6,9}<=U));verify(n,S[n])
    @lru_cache(None)
    def a(n):
        if n<=81:return A[n]
        return {2:0,**lift(a(n//2),2,1)}
    @lru_cache(None)
    def f(n):
        assert n>=129
        sizes=[(n+2-r)//3 for r in range(3)]
        r,s=next((r,s) for r in range(3) for s in range(r+1,3) if sizes[r]==sizes[s]);m=sizes[r];t=3-r-s
        u,v=P[m] if m<=128 else (a(m),f(m));assert u.keys().isdisjoint(v.keys()) and 2 in u and 3 in v
        return {3:t,**lift(u,3,r),**lift(v,3,s)}
    for n in [*range(17,2001),10001,10002,10003,100000]:
        c=S[n] if n<=128 else f(n);verify(n,c);assert min(c)>=3
        if n>=25:
            assert {3,6,9}<=c.keys()
            ok=lambda d:any(all((x+j)%m==d[m] for j,m in enumerate((9,6,3))) for x in range(n-2))
            if not ok(c):c={m:(n-1-r)%m for m,r in c.items()};verify(n,c)
            assert ok(c)
    print('PASS 40 records all 239 target lengths and 1988 recursion diagnostics')
if __name__=='__main__':main()
