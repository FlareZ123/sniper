#!/usr/bin/env python3
"""Exact diagnostics for weighted two-activation stars and the degree-2 hardness gadget."""
from itertools import combinations, product
from random import Random
from math import inf


def run_star(snapshots, blue):
    for active in snapshots:
        if blue & 1:
            white = active & ~blue
            if white and white & (white-1) == 0: blue |= white
        elif active & blue:
            blue |= 1
    return blue


def oracle(acts, weights):
    n=len(acts)+1; t=max((max(a) for a in acts),default=-1)+1
    snaps=[sum(1<<j for j,a in enumerate(acts,1) if i in a) for i in range(t)]
    return min(sum(w for i,w in enumerate(weights) if b>>i&1)
               for b in range(1<<n) if run_star(snaps,b)==(1<<n)-1)


def graph(acts):
    actual=sorted({t for a in acts for t in a}); ix={t:i for i,t in enumerate(actual)}
    m=len(actual); B=0; edges=[]
    for a in acts:
        x=ix[min(a)]
        if len(a)==1:
            y=m; B|=1<<m; m+=1
        else: y=ix[max(a)]
        edges.append((x,y))
    return m, B, edges


def adjacency(m, edges, weights):
    adj=[{} for _ in range(m)]
    for (a,b),w in zip(edges,weights):
        adj[a][b]=max(w,adj[a].get(b,-inf)); adj[b][a]=max(w,adj[b].get(a,-inf))
    return adj


def score(x, rx, bits, adj, B):
    if rx: return 0
    if B>>x&1: return -inf
    return max((w for y,w in adj[x].items() if y>x or bits.get(y,0)),default=-inf)


def root_brute(m, edges, weights, B):
    adj=adjacency(m,edges,weights)
    return max(sum(score(x,R>>x&1,{y:R>>y&1 for y in adj[x]},adj,B) for x in range(m))
               for R in range(1<<m) if R&B==B)


def root_path(m, edges, weights, B):
    adj=adjacency(m,edges,weights); assert all(len(a)<=2 for a in adj)
    left=set(range(m)); total=0
    while left:
        start=min(left); stack=[start]; comp={start}
        while stack:
            x=stack.pop()
            for y in adj[x]:
                if y not in comp: comp.add(y); stack.append(y)
        left-=comp
        ends=[x for x in comp if len(adj[x])<2]; cycle=not ends
        x=ends[0] if ends else start; seq=[x]; prev=-1
        while True:
            nxt=[y for y in adj[x] if y!=prev and y not in seq]
            if not nxt: break
            prev,x=x,nxt[0]; seq.append(x)
        assert set(seq)==comp
        n=len(seq)
        def local(i,a,b,c):
            x=seq[i]; bits={}
            if i or cycle: bits[seq[(i-1)%n]]=a
            if i+1<n or cycle: bits[seq[(i+1)%n]]=c
            return score(x,b,bits,adj,B)
        if n==1: total+=max(local(0,0,b,0) for b in (0,1)); continue
        best=-inf
        for f,g in product((0,1),repeat=2):
            tab={(f,g):0 if cycle else local(0,0,f,g)}
            for i in range(2,n):
                out={}
                for (a,b),z in tab.items():
                    for c in (0,1): out[b,c]=max(out.get((b,c),-inf),z+local(i-1,a,b,c))
                tab=out
            for (a,b),z in tab.items():
                z+=local(n-1,a,b,f if cycle else 0)
                if cycle: z+=local(0,b,f,g)
                best=max(best,z)
        total+=best
    return total


def weighted_formula(acts, weights, solve):
    m,B,E=graph(acts); leaf=weights[1:]; W=sum(leaf)
    best=weights[0]+W-solve(m,E,leaf,B)
    for j,(a,b) in enumerate(E):
        best=min(best,W-solve(m,E[:j]+E[j+1:],leaf[:j]+leaf[j+1:],B|((1<<(a+1))-1)))
    return best


def matching(n, edges):
    inc=[[i for i,e in enumerate(edges) if v in e] for v in range(n)]; own={}
    def aug(v,seen):
        for e in inc[v]:
            if e in seen: continue
            seen.add(e)
            if e not in own or aug(own[e],seen): own[e]=v; return True
        return False
    assert all(aug(v,set()) for v in range(n))
    return {v:e for e,v in own.items()}


def gadget(n, edges):
    assign=matching(n,edges); h=list(range(1,n+1)); nextid=n+1
    p={}
    for e,(u,v) in enumerate(edges):
        for x in (u,v):
            if assign[x]!=e: p[x,e]=nextid; nextid+=1
    elem=list(range(nextid,nextid+len(edges))); nextid+=len(edges)
    phases=[]
    def pair(a,b): return (1<<a)|(1<<b)
    phases += [pair(h[v],z) for (v,e),z in p.items()]
    phases += [pair(z,elem[e]) for (v,e),z in p.items()]
    phases += [pair(h[v],elem[assign[v]]) for v in range(n)]
    pre=phases[:]; limit=nextid
    clean=list(range(nextid,nextid+len(p))); nextid+=len(p)
    if clean:
        phases.append(1<<clean[0])
        for i,(c,z) in enumerate(zip(clean,p.values())):
            phases.append(pair(c,z))
            if i+1<len(clean): phases.append(pair(c,clean[i+1]))
    counts=[sum(a>>v&1 for a in phases) for v in range(1,nextid)]
    assert max(counts,default=0)<=3 and all(a.bit_count()<=2 for a in phases)
    witness={h[v]:v for v in range(n)}; witness.update({z:v for (v,e),z in p.items()})
    witness.update({elem[e]:u for e,(u,v) in enumerate(edges)})
    return h,elem,pre,phases,limit,nextid,witness


def hard_test(n,edges,rng,exhaustive=False):
    h,elem,pre,phases,limit,size,wit=gadget(n,edges)
    cover=lambda mask:all(mask>>u&1 or mask>>v&1 for u,v in edges)
    vc=min(b.bit_count() for b in range(1<<n) if cover(b))
    cnt=0; minseed=inf
    for b in range(1<<n):
        if cover(b):
            seeds=1|sum(1<<h[v] for v in range(n) if b>>v&1)
            assert run_star(phases,seeds)==(1<<size)-1; cnt+=1
    if exhaustive:
        seeds=(1|(b<<1) for b in range(1<<(limit-1)))
    else:
        small=(1|sum(1<<j for j in c) for k in range(vc+1) for c in combinations(range(1,limit),k))
        seeds=iter(list(small)+[1|(rng.randrange(1<<(limit-1))<<1) for _ in range(2000)])
    target=sum(1<<x for x in elem)
    for s in seeds:
        if run_star(pre,s)&target==target:
            b=0
            for x,v in wit.items():
                if s>>x&1: b|=1<<v
            assert cover(b)
            minseed=min(minseed,s.bit_count()-1)
        cnt+=1
    assert minseed==vc
    return cnt


def main():
    rng=Random(31120261202); cnt=0; pathcnt=0
    for m in range(1,5):
        choices=[(x,) for x in range(m)]+list(combinations(range(m),2))
        for mask in range(1<<len(choices)):
            a=[x for i,x in enumerate(choices) if mask>>i&1]
            w=[rng.randrange(7) for _ in range(len(a)+1)]
            expected=oracle(a,w); assert weighted_formula(a,w,root_brute)==expected
            cnt+=1
            if all(sum(t in x for x in a)<=2 for t in range(m)):
                assert weighted_formula(a,w,root_path)==expected; pathcnt+=1
    for _ in range(300):
        m=rng.randrange(1,7); choices=[(x,) for x in range(m)]+list(combinations(range(m),2))
        a=[rng.choice(choices) for _ in range(rng.randrange(0,9))]; w=[rng.randrange(11) for _ in range(len(a)+1)]
        expected=oracle(a,w); assert weighted_formula(a,w,root_brute)==expected;cnt+=1
        if all(sum(t in x for x in a)<=2 for t in range(m)):
            assert weighted_formula(a,w,root_path)==expected;pathcnt+=1
    print('Weighted ordered-root formulas:',cnt,'path/cycle DP:',pathcnt,flush=True)
    k4=list(combinations(range(4),2)); k33=[(u,v) for u in range(3) for v in range(3,6)]
    prism=[(0,1),(1,2),(0,2),(3,4),(4,5),(3,5),(0,3),(1,4),(2,5)]
    cube=[(u,v) for u in range(8) for v in range(u+1,8) if (u^v).bit_count()==1]
    cnt=sum(hard_test(n,e,rng,n==4) for n,e in [(4,k4),(6,k33),(6,prism),(8,cube)])
    print('Three-activation hardness gadget exact diagnostics:',cnt,flush=True)

if __name__=='__main__': main()
