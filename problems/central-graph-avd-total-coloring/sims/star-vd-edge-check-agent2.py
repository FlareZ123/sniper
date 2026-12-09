#!/usr/bin/env python3
"""Finite regression for star detachment and explicit cyclic edge constructions."""
from itertools import combinations

def forest(m, indeg):
    d=list(indeg); active=set(range(m)); edges=[]
    assert sum(d)==m and sum(d[m:])>0
    while active:
        u=min(x for x in active if d[x]==0)
        candidates=[x for x in active if d[x]>0]
        v=min(candidates) if candidates else next(x for x in range(m,len(d)) if d[x]>0)
        d[v]-=1;active.remove(u);edges.append((u,v))
    assert not any(d)
    assert len({frozenset(e) for e in edges})==m
    assert all(u!=v for u,v in edges)
    f=dict(edges)
    for u in f:
        seen=set()
        while u in f:
            assert u not in seen; seen.add(u);u=f[u]
    return edges

def compositions(total,k):
    if k==1:
        yield (total,);return
    for a in range(total+1):
        for b in compositions(total-a,k-1):yield (a,)+b

def check(n,m,kind):
    even=n%2==0;q=n+1 if even else n
    V=list(range(1,q)) if even else list(range(q))
    pairs=[]; repl={}
    if kind=='matching':
        if even:
            for i in range(1,m+1):
                u=i
                if q%3==0:
                    a=q//3
                    if i==1:u=a
                    elif i==a:u=1
                v=q-u;pairs.append((u,v));repl[(u,v,u)]=u
                if m==n//2:repl[(u,v,v)]=v
        else:
            assert m in (1,2)
            for i in range(m):
                u,v=2*i,2*i+1;pairs.append((u,v));repl[(u,v,u)]=q
    else:
        if even:
            u=q//3 if q%3==0 else 1
            leaves=[v for v in V if v not in (u,q-u)][:m-1]+[q-u]
            for i,v in enumerate(leaves):
                pairs.append((u,v));repl[(u,v,u)]=u if i==0 else (u+leaves[i-1])%q
        else:
            u=0;leaves=list(range(1,m+1))
            for i,v in enumerate(leaves):
                pairs.append((u,v));repl[(u,v,u)]=leaves[i-1] if m>=3 else (q if i==0 else leaves[i-1])
    lookup={frozenset(p):p for p in pairs}; rows={v:[] for v in V}; subs=[]
    for u,v in combinations(V,2):
        c=(u+v)%q;p=lookup.get(frozenset((u,v)))
        if p:
            a,b=p;ca=repl.get((a,b,a),c);cb=repl.get((a,b,b),c)
            rows[a].append(ca);rows[b].append(cb);subs.append(frozenset((ca,cb)))
        else:rows[u].append(c);rows[v].append(c)
    assert all(len(set(r))==len(r)==n-1 for r in rows.values())
    assert len({frozenset(r) for r in rows.values()})==n
    assert len(set(subs))==m and all(len(s)==2 for s in subs)
    if kind=='matching' and even and m==n//2:assert all(0 not in r for r in rows.values())

def main():
    forests=0
    for m in range(1,7):
        for roots in range(1,5):
            for d in compositions(m,m+roots):
                if sum(d[m:])>0:forest(m,d);forests+=1
    cyclic=0
    for n in range(4,51):
        for m in range(1,n):check(n,m,'star');cyclic+=1
        for m in (range(1,n//2+1) if n%2==0 else [1,2]):check(n,m,'matching');cyclic+=1
    print(f'{forests} forest degree sequences; {cyclic} cyclic row checks; all passed')
if __name__=='__main__':main()
