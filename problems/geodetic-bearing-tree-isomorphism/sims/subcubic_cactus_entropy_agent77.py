#!/usr/bin/env python3
"""Exact recurrence and independent finite orbit check for subcubic cactus completions."""
from functools import lru_cache
from itertools import permutations
from collections import deque

WITNESS = '((((((()()))())((())()))((((()()))())(()())))(((((()()))())((())()))(((())())(()()))))'


def parse(s):
    def go(i):
        assert s[i] == '('
        i += 1
        kids = []
        while s[i] != ')':
            child, i = go(i)
            kids.append(child)
        assert len(kids) <= 2
        return tuple(sorted(kids)), i+1
    t, i = go(0)
    assert i == len(s)
    return t


@lru_cache(None)
def size(t):
    return 1+sum(map(size,t))


@lru_cache(None)
def trees(n):
    if n == 1:
        return ((),)
    out = [(t,) for t in trees(n-1)]
    for i in range(1,(n-1)//2+1):
        j = n-1-i
        for a in trees(i):
            for b in trees(j):
                if i < j or a <= b:
                    out.append(tuple(sorted((a,b))))
    return tuple(out)


@lru_cache(None)
def dp(t):
    if not t:
        return 1,(1,)
    a,p = dp(t[0])
    if len(t) == 1:
        return a,(a,)+p
    b,q = dp(t[1])
    if t[0] == t[1]:
        return a*(a+1)//2+sum(x*(x+1)//2 for x in p),(0,)+tuple(x*a for x in p)
    return a*b+sum(x*y for x,y in zip(p,q)),(0,)+tuple(
        (p[i]*b if i<len(p) else 0)+(q[i]*a if i<len(q) else 0)
        for i in range(max(len(p),len(q))))


def direct(t):
    # Independent exhaustive enumeration of all allowed chords; canonicalize
    # vertex markings by actual rooted-tree automorphism permutations.
    parent=[]; depth=[]; children=[]
    def walk(s,p,d):
        i=len(parent);parent.append(p);depth.append(d);children.append([])
        for c in s:
            children[i].append(walk(c,i,d+1))
        return i
    walk(t,-1,0)
    n=len(parent)
    def code(v):
        return tuple(sorted(code(w) for w in children[v]))
    def iso(v,w):
        if code(v)!=code(w):return []
        if not children[v]:return [{v:w}]
        ans=[]
        for p in permutations(children[w]):
            maps=[{v:w}]
            for x,y in zip(children[v],p):
                maps=[dict(m,**{})|q for m in maps for q in iso(x,y)]
            ans.extend(maps)
        return ans
    autos=iso(0,0)
    paths=[]
    for v in range(n):
        for w in range(v):
            if depth[v]!=depth[w] or max(len(children[v]),len(children[w]))>1:continue
            x,y=v,w;used={x,y}
            while x!=y:
                x,y=parent[x],parent[y];used.update((x,y))
            paths.append(((w,v),sum(1<<i for i in used)))
    def sets(i,used,chords):
        if i==len(paths):
            yield tuple(chords);return
        yield from sets(i+1,used,chords)
        e,mask=paths[i]
        if not used&mask:
            yield from sets(i+1,used|mask,chords+[e])
    def canon(chords,terminal=-1):
        return min((a[terminal] if terminal>=0 else -1,tuple(sorted(tuple(sorted((a[v],a[w]))) for v,w in chords))) for a in autos)
    completions=set(); open_types=[set() for _ in range(max(depth)+1)]
    for c in sets(0,0,[]):
        completions.add(canon(c))
        # Verify geodeticity directly, and recover the original rooted tree.
        adj=[set() for _ in range(n)]
        for v in range(1,n):adj[v].add(parent[v]);adj[parent[v]].add(v)
        for v,w in c:adj[v].add(w);adj[w].add(v)
        assert all(len(a)<=3 for a in adj)
        for r in range(n):
            d=[-1]*n;cnt=[0]*n;d[r]=0;cnt[r]=1;q=deque([r])
            while q:
                v=q.popleft()
                for w in adj[v]:
                    if d[w]<0:d[w]=d[v]+1;q.append(w)
                    if d[w]==d[v]+1:cnt[w]+=cnt[v]
            assert all(x==1 for x in cnt)
            if r==0:assert d==depth
        used=0
        for e,mask in paths:
            if e in c:used|=mask
        for v in range(n):
            if len(children[v])>1:continue
            x=v;mask=0
            while x>=0:mask|=1<<x;x=parent[x]
            if not used&mask:open_types[depth[v]].add(canon(c,v))
    return len(completions),tuple(map(len,open_types))


def main():
    t=parse(WITNESS)
    assert size(t)==43 and dp(t)==(154688,(0,0,0,0,151296,31328,15856))
    assert 154688**3>2**43
    print('Witness:',size(t),dp(t),'base',154688**(1/43))
    nt=0
    for n in range(1,12):
        ts=trees(n)
        for t in ts:
            assert direct(t)==dp(t),(t,direct(t),dp(t))
        nt+=len(ts)
        print(n,len(ts),max(dp(t)[0] for t in ts),flush=True)
    print('PASS: independent exhaustive chord-orbit and BFS check on',nt,'trees')

if __name__=='__main__':main()
