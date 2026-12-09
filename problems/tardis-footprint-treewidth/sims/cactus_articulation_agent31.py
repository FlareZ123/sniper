"""Exact small-instance diagnostics for cactus articulation compression.
Blocks are rooted at their first vertex; child blocks may share only their root.
The outer oracle enumerates block labelings and summary options, not the full
polynomial-state contact-profile optimization in the manuscript.
"""
from itertools import combinations, product
from random import Random
from math import inf


def edges_of(block):
    if len(block)==2:
        return [(block[0],block[1])]
    return list(zip(block,block[1:]+block[:1]))


def arrivals(vertices, events, sources, strict):
    a={v:sources.get(v,inf) for v in vertices}
    bytime={}
    for u,v,t in events:
        bytime.setdefault(t,[]).append((u,v))
    for t, edges in sorted(bytime.items()):
        if strict:
            new={v for u,v in edges if a[u]<t}|{u for u,v in edges if a[v]<t}
            for v in new:a[v]=min(a[v],t)
        else:
            while True:
                new={v for u,v in edges if a[u]<=t<a[v]}|{u for u,v in edges if a[v]<=t<a[u]}
                if not new:break
                for v in new:a[v]=t
    return a


def meets(a, deadlines):
    return all(a[v]<inf and a[v]<=d for v,d in deadlines.items())


def brute_cost(vertices, events, allowed, deadlines, sources, strict):
    for k in range(len(allowed)+1):
        for s in combinations(allowed,k):
            a=arrivals(vertices,events,{**sources,**{v:0 for v in s}},strict)
            if meets(a,deadlines):return k
    return inf


def line_hit(order, arcs, allowed):
    pos={v:i for i,v in enumerate(order) if v in allowed}
    iv=[]
    for arc in arcs:
        p=[pos[v] for v in arc if v in pos]
        if not p:return inf
        assert all(i in p for i in pos.values() if min(p)<=i<=max(p))
        iv.append((max(p),min(p)))
    cnt=0;last=-1
    for r,l in sorted(iv):
        if last<l:last=r;cnt+=1
    return cnt


def circular_hit(order, arcs, allowed):
    if not arcs:return 0
    if len(order)==2:return line_hit(order,arcs,allowed)
    ans=inf
    for x in arcs[0]&set(allowed):
        j=order.index(x)
        remaining=order[j+1:]+order[:j]
        ans=min(ans,1+line_hit(remaining,[a for a in arcs if x not in a],allowed))
    return ans


def block_cost(block, events, free, deadlines, strict, external=inf, root_deadline=None):
    v=block[0];allowed=block[1:]
    src=dict(free)
    if external<inf:src[v]=min(src.get(v,inf),external)
    ds=dict(deadlines)
    if root_deadline is not None:ds[v]=root_deadline
    av=arrivals(block,events,src,strict)
    seedarr={u:arrivals(block,events,{u:0},strict) for u in block}
    arcs=[{u for u in block if seedarr[u][w]<inf and seedarr[u][w]<=d}
          for w,d in ds.items() if not (av[w]<inf and av[w]<=d)]
    return circular_hit(block,arcs,allowed)


def summarize(cost,T):
    B=cost(0,None)
    assert B<inf
    if cost(inf,None)==B:
        a=next((r for r in range(T+1) if cost(inf,r)==B),inf)
        return B,a,inf
    d=max(t for t in range(T+1) if cost(t,None)==B)
    return B,inf,d


def aggregate(summaries):
    return (sum(s[0] for s in summaries),min((s[1] for s in summaries),default=inf),
            min((s[2] for s in summaries),default=inf))


def root_cost(summaries):
    B,a,d=aggregate(summaries)
    return B+int(a==inf or a>d)


def fixed_case(blocks, event_lists, T, strict, check=True):
    n=1+max(v for b in blocks for v in b) if blocks else 1
    children=[[] for _ in range(n)]
    for j,b in enumerate(blocks):children[b[0]].append(j)
    sums={}; branch={}; nchecks=0
    for j in reversed(range(len(blocks))):
        b=blocks[j];v=b[0]
        combined={u:aggregate([sums[k] for k in children[u]]) for u in b[1:]}
        offset=sum(s[0] for s in combined.values())
        free={u:s[1] for u,s in combined.items() if s[1]<inf}
        deadlines={u:s[2] for u,s in combined.items()}
        def cost(t,r):return block_cost(b,event_lists[j],free,deadlines,strict,t,r)
        B,a,d=summarize(cost,T);sums[j]=(B+offset,a,d)
        ev=list(event_lists[j]);vs=set(b)
        for u in b[1:]:
            for k in children[u]:
                ev.extend(branch[k][1]);vs.update(branch[k][0])
        branch[j]=vs,ev
        if check:
            def oracle(t,r):
                ds={u:inf for u in vs if u!=v}
                if r is not None:ds[v]=r
                return brute_cost(vs,ev,sorted(vs-{v}),ds,({v:t} if t<inf else {}),strict)
            z=summarize(oracle,T)
            assert sums[j]==z,(blocks,event_lists,j,strict,sums[j],z)
            nchecks+=1
    val=root_cost([sums[k] for k in children[0]])
    if check:
        z=brute_cost(list(range(n)),sum(event_lists,[]),list(range(n)),{u:inf for u in range(n)},{},strict)
        assert val==z,(blocks,event_lists,strict,val,z)
    return val,nchecks


def outer_case(blocks,T,strict):
    # strict=True here means Happy proper single labels, not arbitrary Strict MaxMin.
    n=1+max(v for b in blocks for v in b) if blocks else 1
    children=[[] for _ in range(n)]
    for j,b in enumerate(blocks):children[b[0]].append(j)
    tab={}
    def combine(v,parent_times):
        best={}
        for xs in product(*(list(tab[k].items()) for k in children[v])):
            alltimes=list(parent_times)
            sums=[]
            for (a,d,rt),B in xs:
                alltimes+=list(rt);sums.append((B,a,d))
            if strict and len(set(alltimes))!=len(alltimes):continue
            B,a,d=aggregate(sums)
            best[a,d]=max(best.get((a,d),-1),B)
        return [(B,a,d) for (a,d),B in best.items()]
    for j in reversed(range(len(blocks))):
        b=blocks[j];ed=edges_of(b);out={}
        for times in product(range(1,T+1),repeat=len(ed)):
            inc={u:[t for (x,y),t in zip(ed,times) if u in (x,y)] for u in b}
            if strict and any(len(set(ts))!=len(ts) for ts in inc.values()):continue
            ev=[(u,v,t) for (u,v),t in zip(ed,times)]
            opts=[combine(u,inc[u]) for u in b[1:]]
            for cs in product(*opts):
                off=sum(s[0] for s in cs)
                free={u:s[1] for u,s in zip(b[1:],cs) if s[1]<inf}
                ds={u:s[2] for u,s in zip(b[1:],cs)}
                B,a,d=summarize(lambda t,r:block_cost(b,ev,free,ds,strict,t,r),T)
                key=(a,d,tuple(inc[b[0]]))
                out[key]=max(out.get(key,-1),off+B)
        tab[j]=out
    val=max((B+int(a==inf or a>d) for B,a,d in combine(0,[])),default=-1)
    ed=sum((edges_of(b) for b in blocks),[]);best=-1
    for times in product(range(1,T+1),repeat=len(ed)):
        if strict:
            inc=[[] for _ in range(n)]
            for (u,v),t in zip(ed,times):inc[u].append(t);inc[v].append(t)
            if any(len(set(ts))!=len(ts) for ts in inc):continue
        ev=[(u,v,t) for (u,v),t in zip(ed,times)]
        k=brute_cost(list(range(n)),ev,list(range(n)),{u:inf for u in range(n)},{},strict)
        best=max(best,k)
    assert val==best,(blocks,T,strict,val,best)
    return val


def random_blocks(rng, n, prob_cycle=.5):
    blocks=[];used=1
    while used<n:
        k=rng.randint(2,min(4,n-used)) if n-used>=2 and rng.random()<prob_cycle else 1
        blocks.append([rng.randrange(used)]+list(range(used,used+k)))
        used+=k
    return blocks


def main():
    rng=Random(3112026);checks=0;fixed=0;outer=0
    for i in range(160):
        n=rng.randint(2,10);T=rng.randint(1,5);bs=random_blocks(rng,n)
        evs=[[(u,v,t) for u,v in edges_of(b) for t in rng.sample(range(1,T+1),rng.randint(1,min(3,T)))] for b in bs]
        for strict in (False,True):
            _,k=fixed_case(bs,evs,T,strict);checks+=k;fixed+=1
    print('fixed cactus comparisons',fixed,'branch summaries',checks,flush=True)
    cases=[([[0,1,2],[0,3,4]],3),([[0,1,2],[1,3],[2,4]],3),([[0,1],[1,2,3],[1,4]],3),([[0,1,2,3,4]],3),([[0,1],[0,2],[0,3],[0,4]],4)]
    cases += [(random_blocks(rng,rng.randint(2,5)),rng.randint(1,3)) for _ in range(12)]
    for bs,T in cases:
        for strict in (False,True):
            outer_case(bs,T,strict);outer+=1
    print('outer max-min comparisons',outer,flush=True)


if __name__=='__main__':main()
