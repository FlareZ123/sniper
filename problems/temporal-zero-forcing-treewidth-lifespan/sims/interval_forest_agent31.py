#!/usr/bin/env python3
"""Exact interval-forest algorithm and independent brute-force diagnostics."""
from itertools import product, combinations
from random import Random
from math import inf


def compress(n, edges):
    """Keep at most n identical rounds per elementary interval block."""
    bounds=sorted({x for _,_,l,r in edges for x in (l,r+1)})
    coords={};cur=1
    for a,b in zip(bounds,bounds[1:]):
        coords[a]=cur;cur+=min(n,b-a)
    if bounds:coords[bounds[-1]]=cur
    return [(u,v,coords[l],coords[r+1]-1) for u,v,l,r in edges]


def brute(n,edges,weights):
    es=compress(n,edges)
    adj=[[0]*n for _ in range(max((r for _,_,_,r in es),default=0))]
    for u,v,l,r in es:
        for t in range(l-1,r):adj[t][u]|=1<<v;adj[t][v]|=1<<u
    best=inf
    for seeds in range(1<<n):
        cost=sum(w for v,w in enumerate(weights) if seeds>>v&1)
        if cost>=best:continue
        blue=seeds
        for row in adj:
            nxt=blue
            for u,ns in enumerate(row):
                white=ns&~blue
                if blue>>u&1 and white and not white&(white-1):nxt|=white
            blue=nxt
        if blue==(1<<n)-1:best=cost
    return best


def local_intervals(items):
    """items: (start, [(end,marked,cost)]). Empty interval has end=start-1.
    Minimize total costs, with each marked end uncovered by every other interval.
    """
    if not items:return 0
    events=sorted({end for l,opts in items for end,marked,cost in opts if marked and cost<inf})
    by_end={t:[] for t in events}
    for i,(l,opts) in enumerate(items):
        for end,marked,cost in opts:
            if marked and cost<inf:by_end[end].append((i,cost))
    unmarked=[[(e,c) for e,m,c in opts if not m] for _,opts in items]
    if any(not opts for _,opts in items):return inf
    score={0:0}
    for t in events:
        val=inf
        for prev,old in score.items():
            if old==inf:continue
            group=[i for i,(l,_) in enumerate(items) if prev<l<=t]
            allowed={i:min((c for e,c in unmarked[i] if e<t),default=inf) for i in group}
            bad=[i for i,c in allowed.items() if c==inf]
            finite=sum(c for c in allowed.values() if c<inf)
            if len(bad)>1:continue
            for i,c in by_end[t]:
                if i not in allowed or (bad and i!=bad[0]):continue
                val=min(val,old+finite-(allowed[i] if allowed[i]<inf else 0)+c)
        score[t]=val
    return min(old+sum(min((c for e,c in unmarked[i]),default=inf) for i,(l,_) in enumerate(items) if l>prev) for prev,old in score.items())


def local_brute(items):
    best=inf
    for choice in product(*(opts for l,opts in items)):
        if all(not mark or all(i==j or not l<=end<=other[0] for j,((l,_),other) in enumerate(zip(items,choice))) for i,(end,mark,_) in enumerate(choice)):
            best=min(best,sum(c for _,_,c in choice))
    return best


def opt(n,edges,weights):
    es=compress(n,edges)
    adj=[[] for _ in range(n)];labels=[{0} for _ in range(n)]
    for u,v,l,r in es:
        adj[u].append((v,l,r));adj[v].append((u,l,r))
        labels[u].update(range(l,r+1));labels[v].update(range(l,r+1))
    parent=[None]*n;par_iv={};order=[];roots=[]
    for v in range(n):
        if parent[v] is not None:continue
        roots.append(v);parent[v]=-1;stack=[v]
        while stack:
            a=stack.pop();order.append(a)
            for b,l,r in adj[a]:
                if b==parent[a]:continue
                assert parent[b] is None
                parent[b]=a;par_iv[b]=(l,r);stack.append(b)
    mem={}
    def direction(a,b,l,r):
        if a<b and l<=b<=r:return 1
        if b<a and l<=a<=r:return -1
        return 0
    for v in reversed(order):
        ch=[(u,l,r) for u,l,r in adj[v] if parent[u]==v]
        pv=parent[v]
        for a in labels[v]:
            pars=[(None,0)] if pv<0 else [(b,m) for b in labels[pv] for m in {0,direction(a,b,*par_iv[v])}]
            for b,pm in pars:
                # mark +1 from v to neighbor; -1 into v.
                incoming=[None] if a==0 or pm==-1 else [u for u,l,r in ch if l<=a<=r]
                best=inf
                for inc in incoming:
                    items=[]
                    if pv>=0:
                        l,r=par_iv[v];end=max(l-1,min(r,b));items.append((l,[(end,pm==1,0)]))
                    for u,l,r in ch:
                        opts={}
                        for b2 in labels[u]:
                            for m in {0,direction(a,b2,l,r)}:
                                if (m==-1)!=(inc==u):continue
                                c=mem[u,b2,a,-m]
                                if c==inf:continue
                                end=max(l-1,min(r,b2));key=(end,m==1)
                                opts[key]=min(opts.get(key,inf),c)
                        items.append((l,[(e,m,c) for (e,m),c in opts.items()]))
                    best=min(best,local_intervals(items)+(weights[v] if a==0 else 0))
                mem[v,a,b,pm]=best
    return sum(min(mem[v,a,None,0] for a in labels[v]) for v in roots)


def forest(n,edges):
    comp=list(range(n))
    for u,v in edges:
        a,b=comp[u],comp[v]
        if a==b:return False
        comp=[a if c==b else c for c in comp]
    return True


def main():
    rng=Random(3112026);count=0
    for _ in range(3000):
        items=[]
        for i in range(rng.randrange(1,7)):
            l=rng.randrange(1,6);opts=[]
            for __ in range(rng.randrange(1,5)):
                e=rng.randrange(l-1,8);opts.append((e,e>=l and rng.random()<.5,rng.randrange(10)))
            items.append((l,opts))
        assert local_intervals(items)==local_brute(items),(items,local_intervals(items),local_brute(items))
        count+=1
    print('Local interval-factor comparisons:',count,flush=True)
    count=0;iv=[(a,b) for a in range(1,4) for b in range(a,4)]
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if mask>>i&1]
            if not forest(n,E):continue
            for labels in product(iv,repeat=len(E)):
                es=[(*e,*a) for e,a in zip(E,labels)];w=[rng.randrange(7) for _ in range(n)]
                assert opt(n,es,w)==brute(n,es,w),(n,es,w,opt(n,es,w),brute(n,es,w))
                count+=1
    print('Exhaustive interval-forest comparisons:',count,flush=True)
    count=0
    for i in range(800):
        n=rng.randrange(2,9);es=[]
        for v in range(1,n):
            if rng.random()<.85:
                u=rng.randrange(v);l=rng.randrange(1,7);r=rng.randrange(l,8)
                if i%2==0:l=l*10**18;r=r*10**18+3
                es.append((u,v,l,r))
        w=[rng.randrange(10) for _ in range(n)]
        assert opt(n,es,w)==brute(n,es,w),(n,es,w,opt(n,es,w),brute(n,es,w))
        count+=1
    print('Random weighted interval-forest comparisons:',count,flush=True)

if __name__=='__main__':main()
