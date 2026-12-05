#!/usr/bin/env python3
"""Finite diagnostics for median routing and blockwise full component AC."""
import random
from itertools import combinations

def paths(adj):
    p={}
    for r in range(len(adj)):
        todo=[r]; p[r,r]=[r]
        for v in todo:
            for w in adj[v]:
                if (r,w) not in p:p[r,w]=p[r,v]+[w];todo.append(w)
    return p

def tree(rng,m):
    a=[set() for _ in range(m)]
    for t in range(1,m):
        s=rng.randrange(t);a[t].add(s);a[s].add(t)
    return a,paths(a)

def layout(h,e,p,m):
    link={};tunnel=[0]*m
    for u,v in e:
        route=p[h[u],h[v]]
        for t in route[1:-1]:tunnel[t]+=1
        for t,s in zip(route,route[1:]):
            l=tuple(sorted((t,s)));link[l]=link.get(l,0)+1
    return link,tunnel,max(list(link.values())+[h.count(t)+tunnel[t] for t in range(m)])

def median_trial(rng):
    m=rng.randrange(1,12);a,p=tree(rng,m);n=rng.randrange(2,22);tr=[]
    for _ in range(n):
        s={rng.randrange(m)}
        for _ in range(rng.randrange(m+1)):
            nbr=set().union(*(a[t] for t in s))-s
            if nbr:s.add(rng.choice(sorted(nbr)))
        tr.append(s)
    b=[{v for v in range(n) if t in tr[v]} for t in range(m)]
    if any(b[t]==b[s] for t in range(m) for s in a[t]):return None
    q=max(map(len,b));deg=[0]*n;marginal=set();contacts=[[] for _ in range(n)];e=[]
    pairs=list(combinations(range(n),2));rng.shuffle(pairs);cap=rng.choice([3,3,3,4,5,7])
    for u,v in pairs:
        if deg[u]>=cap or deg[v]>=cap or rng.random()<.30:continue
        common=tr[u]&tr[v]
        if common:s=t=rng.choice(sorted(common))
        else:
            cand=[(s,t) for s in tr[u] for t in tr[v] if t in a[s]]
            if not cand:continue
            assert len(cand)==1;s,t=cand[0];l=tuple(sorted((s,t)))
            if l in marginal:continue
            marginal.add(l)
        e.append((u,v));contacts[u].append(s);contacts[v].append(t);deg[u]+=1;deg[v]+=1
    h=[min(tr[v],key=lambda t:(sum(len(p[t,c])-1 for c in contacts[v]),t)) for v in range(n)]
    links,tunnel,w=layout(h,e,p,m)
    for (t,s),load in links.items():assert load<=1+sum(deg[v]//2 for v in b[t]&b[s])
    for t in range(m):assert tunnel[t]<=sum(deg[v]//2 for v in b[t] if h[v]!=t)
    assert w<=max(1,max(deg)//2)*q
    if max(deg)<=3:assert w<=q
    return max(deg)<=3,bool(marginal)

def domains(n,e,k):
    full=(1<<n)-1;a=[0]*n
    for u,v in e:a[u]|=1<<v;a[v]|=1<<u
    ds=[]
    for deleted in combinations(range(n),k-1):
        remaining=full ^ sum(1<<v for v in deleted);components=[]
        while remaining:
            todo=remaining&-remaining;component=0
            while todo:
                x=todo&-todo;todo^=x
                if component&x:continue
                component|=x;todo|=a[x.bit_length()-1]&remaining&~component
            remaining^=component;components.append(component)
        ds.append(set(components))
    cuts=[s for s in range(1,full,2) if sum(bool(s&(1<<u))!=bool(s&(1<<v)) for u,v in e)<k]
    vals=set().union(*ds)
    bad={u:{v for v in vals if any((u&s==u and not v&s) or (v&s==v and not u&s) for s in cuts)} for u in vals}
    return ds,bad

def close(ds,bad):
    while True:
        if any(not d for d in ds):return False
        new=[{v for v in d if all(not e<=bad[v] for e in ds)} for d in ds]
        if new==ds:return True
        ds=new

def solve(ds,bad):
    if not ds:return True
    d,*rest=sorted(ds,key=len)
    for v in d:
        new=[e-bad[v] for e in rest]
        if all(new) and solve(new,bad):return True
    return False

def blockwise_trial(rng):
    motifs=[(2,[(0,1)]),(2,[(0,1)]*2),(2,[(0,1)]*3),(3,[(0,1),(1,2),(2,0)]),(3,[(0,1),(0,1),(1,2),(2,0)]),(4,[(0,1),(1,2),(2,3),(3,0),(0,2)]),(4,list(combinations(range(4),2)))]
    n=1;e=[]
    for _ in range(rng.randrange(1,5)):
        r,edges=rng.choice(motifs)
        if n+r-1>9:continue
        v=rng.randrange(n);mp=[v]+list(range(n,n+r-1));n+=r-1;e.extend((mp[u],mp[w]) for u,w in edges)
    return n,e

def main():
    rng=random.Random(16122026);stats=[0,0,0,0]
    for _ in range(6000):
        x=median_trial(rng)
        if x is None:continue
        cubic,marginal=x;stats[0]+=1;stats[1]+=cubic;stats[2]+=marginal;stats[3]+=cubic and marginal
    print('median routes (all, subcubic, marginal, subcubic+marginal):',stats,flush=True)
    count=0;high=0
    for _ in range(180):
        n,e=blockwise_trial(rng);high+=max(sum(v in x for x in e) for v in range(n))>3
        for k in range(2,n+1):
            ds,bad=domains(n,e,k);assert close(ds,bad)==solve(ds,bad),(n,e,k);count+=1
    print('blockwise multigraphs 180; high degree',high,'thresholds',count,flush=True)
    count=0
    for _ in range(400):
        n=rng.randrange(2,10);m=rng.randrange(1,7);a,p=tree(rng,m);h=[rng.randrange(m) for _ in range(n)];e=[]
        for u,v in combinations(range(n),2):
            if rng.random()<.25:e.extend([(u,v)]*rng.randrange(1,3))
        _,_,w=layout(h,e,p,m)
        if w>=n:continue
        ds,bad=domains(n,e,w+1);assert not close(ds,bad),(n,e,h,w);count+=1
    print('arbitrary tree-cut width AC rejection cases:',count,flush=True)
    print('PASS',flush=True)

if __name__=='__main__':main()
