#!/usr/bin/env python3
"""Independent exact checks of the column-clique and partially split line examples."""
from itertools import combinations
from functools import lru_cache

def graph(vertices, edges):
    V=list(vertices);idx={v:i for i,v in enumerate(V)};a=[0]*len(V)
    for u,v in edges:
        i,j=idx[u],idx[v]
        assert i!=j
        a[i]|=1<<j;a[j]|=1<<i
    return V,a

def alpha(a, return_sets=False):
    n=len(a)
    @lru_cache(None)
    def rec(U):
        if not U:return 0
        vs=[i for i in range(n) if U>>i&1]
        v=max(vs,key=lambda i:(a[i]&U).bit_count())
        W=U^(1<<v)
        return max(rec(W),1+rec(W&~a[v]))
    U=(1<<n)-1;s=rec(U)
    if not return_sets:return s
    def generate(U):
        if not U:yield 0;return
        v=max((i for i in range(n) if U>>i&1),key=lambda i:(a[i]&U).bit_count());W=U^(1<<v);r=rec(U)
        if rec(W)==r:yield from generate(W)
        if 1+rec(W&~a[v])==r:
            for z in generate(W&~a[v]):yield z|(1<<v)
    return s,list(generate(U))

def check(V,a,expected,disjoint=False,uncovered=None):
    s,sets=alpha(a,True);assert s==expected
    ed=[(i,j) for i in range(len(V)) for j in range(i+1,len(V)) if a[i]>>j&1]
    assert all(a)
    for i,j in ed:
        b=a.copy();b[i]^=1<<j;b[j]^=1<<i
        assert alpha(b)==s+1,(V[i],V[j])
    pairs=[(x,y) for i,x in enumerate(sets) for y in sets[i+1:] if not x&y]
    assert bool(pairs)==disjoint,(len(V),len(pairs))
    if uncovered is not None:
        mask=1<<V.index(uncovered)
        assert all(not ((x|y)&mask) for x,y in pairs)
    inter=min((x&y).bit_count() for i,x in enumerate(sets) for y in sets[i+1:])
    print(dict(n=len(V),edges=len(ed),alpha=s,max_sets=len(sets),disjoint_pairs=len(pairs),minimum_intersection=inter,critical_deletions=len(ed),uncovered=uncovered))
    return sets

def split_line(E,F):
    E=sorted(tuple(sorted(e)) for e in E);F=set(tuple(sorted(e)) for e in F)
    V=[];inc={};ed=[]
    for e in E:
        if e not in F:
            V.append(('e',e));inc[e[0],e]=inc[e[1],e]=('e',e)
        else:
            u,v=e;a=('p',e,u);b=('p',e,v);c=('c',e)
            V.extend([a,b,c]);inc[u,e]=a;inc[v,e]=b;ed.extend([(a,c),(b,c)])
    for i in sorted({i for e in E for i in e}):
        ed.extend(combinations([inc[i,e] for e in E if i in e],2))
    return graph(V,ed)

def incidence(m,t):
    rows=list(combinations(range(m),t));V=[('c',A) for A in rows];ed=[]
    for j in range(m):
        col=[('v',A,j) for A in rows if j in A];V.extend(col);ed.extend(combinations(col,2))
        ed.extend((('c',A),('v',A,j)) for A in rows if j in A)
    return graph(V,ed)

def main():
    check(*incidence(5,4),8)
    check(*incidence(5,2),12)
    E=list(combinations(range(5),2));F=[(0,1),(0,2),(0,3),(1,2),(1,3)]
    check(*split_line(E,F),7)
    E=list(combinations(range(3),2))+[(i,j) for i in range(3) for j in range(3,7)]+[(3,4),(5,6)]
    F=list(combinations(range(3),2))
    check(*split_line(E,F),6)
    check(*split_line(E,F[:-1]),5,True,('e',(1,2)))

if __name__=='__main__':main()
