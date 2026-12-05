#!/usr/bin/env python3
"""Exact certificates for the finite cases of the half-radius clique formula.

No third-party packages. Generate forests by the graphic-matroid union augmenting
algorithm; check the resulting partition independently, then construct exact
rational ball centers and check all metric intervals and same-color distances.
"""
from collections import deque
from itertools import combinations
from math import isqrt
import json


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def bmax(c):
    return (1 + isqrt(1 + 8*c*(c-2)))//2


def instance(c, b):
    n=c+b
    group=[i for i in range(c)]+[j%c for j in range(b)]
    special={(c+j,(j+1)%c): j%c for j in range(b)}
    special={tuple(sorted(e)):i for e,i in special.items()}
    edges=[e for e in combinations(range(n),2) if e[1]>=c and e not in special]
    return n,group,special,edges


def path_in_forest(n, edges, start, end):
    adj=[[] for _ in range(n)]
    for u,v in edges:
        adj[u].append(v); adj[v].append(u)
    q=deque([start]); par={start:None}
    while q:
        u=q.popleft()
        if u==end:
            out=[]
            while par[u] is not None:
                v=par[u]; out.append(tuple(sorted((u,v)))); u=v
            return out
        for v in adj[u]:
            if v not in par:
                par[v]=u; q.append(v)
    return None


def check_forest(n, edges):
    roots=list(range(n))
    def root(x):
        while roots[x]!=x:
            x=roots[x]
        return x
    for u,v in edges:
        u,v=root(u),root(v)
        require(u!=v,"cycle")
        roots[u]=v


def partition(c,b):
    n,group,special,edges=instance(c,b)
    F=[set() for _ in range(c)]
    owner={}
    for start in edges:
        q=deque([start]); par={start:None}; sink=None
        while q and sink is None:
            e=q.popleft(); u,v=e
            for i in range(c):
                if i in (group[u],group[v],owner.get(e)):continue
                cycle=path_in_forest(n,F[i],u,v)
                if cycle is None:
                    sink=(e,i); break
                for z in sorted(cycle):
                    if z not in par:
                        par[z]=(e,i); q.append(z)
        require(sink is not None, f"no augmentation c={c} b={b} start={start}")
        e,i=sink
        steps=[(e,i)]
        while par[e] is not None:
            e,i=par[e]; steps.append((e,i))
        # Remove every displaced edge before inserting any replacements.
        for e,i in steps:
            if e in owner:F[owner[e]].remove(e)
        for e,i in steps:
            F[i].add(e);owner[e]=i
        for i in range(c):check_forest(n,F[i])
    require(set(owner)==set(edges),"coverage")
    for e,i in special.items():F[i].add(e)
    verify_partition(c,b,F)
    return F


def verify_partition(c,b,F):
    n,group,special,edges=instance(c,b)
    target=set(edges)|set(special)
    require(len(F)==c,"palette size")
    seen=set()
    for i,forest in enumerate(F):
        require(not (seen & set(forest)),"duplicate support")
        seen.update(forest)
        check_forest(n,forest)
        for e in forest:
            require(e in target,"extraneous support")
            u,v=e
            require(i not in (group[u],group[v]) or special.get(e)==i,"forbidden support")
        for e,j in special.items():
            if j==i:
                require(e in forest,"missing prescribed leaf")
                b_vertex=e[1]
                require(sum(b_vertex in f for f in forest)==1,"prescribed vertex not a leaf")
    require(seen==target,"missing support")


def construct_balls(c,b,F):
    n,group,special,edges=instance(c,b)
    # Units 1/(8n). All ordinary offsets 2..n, all special offsets 1.
    # A vertex-centered ball has offset zero.
    L=8*n
    out=[]
    for i,forest in enumerate(F):
        out.append((i,i,i,0))
        adj=[[] for _ in range(n)]
        for u,v in forest:adj[u].append(v);adj[v].append(u)
        marked={e[1] for e,j in special.items() if j==i}
        par={}
        for r in range(n):
            if r in par or r in marked:continue
            par[r]=None;depth={r:0};q=deque([r])
            while q:
                u=q.popleft()
                for v in adj[u]:
                    if v not in par:
                        par[v]=u;depth[v]=depth[u]+1;q.append(v)
                        t=1 if v in marked else n+1-depth[v]
                        require(0<t<L//2,"offset range")
                        out.append((i,v,u,t))
        require(len(par)==n,"every marked leaf reached")
    require(len(out)==c+len(edges)+len(special),"ball count")
    return L,out


def ends(ball,L):
    _,u,v,t=ball
    return ((u,0),) if u==v else ((u,t),(v,L-t))


def distance(a,b,L):
    d=min(x+y+(0 if u==v else L) for u,x in ends(a,L) for v,y in ends(b,L))
    _,u,v,t=a;_,p,q,s=b
    if u!=v and {u,v}=={p,q}:
        d=min(d,abs(t-(s if u==p else L-s)))
    return d


def interval_on_edge(ball,u,v,L):
    h=L//2
    for w,x in ends(ball,L):
        if w==u and x<=h:yield (0,h-x)
        if w==v and x<=h:yield (L-h+x,L)
    _,p,q,t=ball
    if p!=q and {p,q}=={u,v}:
        x=t if p==u else L-t
        yield max(0,x-h),min(L,x+h)


def verify_balls(n,c,L,balls):
    mind=None
    for a,b in combinations(balls,2):
        if a[0]==b[0]:
            d=distance(a,b,L);require(d>L,"same-color intersection");mind=d if mind is None else min(mind,d)
    for u,v in combinations(range(n),2):
        intervals=sorted(s for ball in balls for s in interval_on_edge(ball,u,v,L))
        reach=0
        for a,b in intervals:
            require(a<=reach,("coverage gap",u,v,a,reach))
            reach=max(reach,b)
        require(reach==L,("coverage missing",u,v,reach))
    return mind


def main():
    cert={}
    for c in range(3,12):
        b=bmax(c)
        F=partition(c,b)
        n=c+b;L,balls=construct_balls(c,b,F)
        mind=verify_balls(n,c,L,balls)
        cert[str(c)]={"b":b,"forests":[sorted(f) for f in F]}
        print(f"c={c} b={b} n={n}: {sum(map(len,F))} supports, {len(balls)} centers, min distance {mind}/{L}, PASS")
        # Deleting B vertices preserves prescribed targets, permitted colors,
        # and forests. Reorient from scratch and verify the resulting coverage.
        for small in range(1,b+1):
            sub=[{e for e in f if e[1]<c+small} for f in F]
            verify_partition(c,small,sub)
            L2,bs=construct_balls(c,small,sub)
            verify_balls(c+small,c,L2,bs)
    with open('forest_partition_certificates.json','w') as f:json.dump(cert,f,separators=(',',':'));f.write('\n')
    print('PASS all maximal and restricted finite cases')

if __name__=='__main__':main()
