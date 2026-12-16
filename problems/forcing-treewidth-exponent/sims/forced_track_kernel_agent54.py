#!/usr/bin/env python3
"""Independent diagnostic for leaf-saturated forced-track ZF kernel.
Abstract vertices (track,position); track ends and subdivision added by literal_graph.
No external packages. Analytic proof does not depend on tests.
"""
from collections import defaultdict, deque
from itertools import combinations, product
from random import Random

def canonical_edge(u,v):
    assert u[0]!=v[0]
    return (u,v) if u[0]<v[0] else (v,u)

def endpoints(e): return dict(e)

def comparison_dag(edges, signs, tracks=None):
    E=tuple(sorted(edges)); by=defaultdict(list)
    if tracks is None: tracks=set(range(len(signs)))
    adj={e:set() for e in E}
    for e in E:
        for i,p in e:
            if i in tracks: by[i].append((p*signs[i],e))
    for es in by.values():
        for (p,e),(q,f) in combinations(es,2):
            if p<q: adj[e].add(f)
            elif q<p: adj[f].add(e)
    return adj

def acyclic(adj):
    indeg={v:0 for v in adj}
    for ns in adj.values():
        for v in ns: indeg[v]+=1
    todo=[v for v in indeg if not indeg[v]]; ct=0
    while todo:
        u=todo.pop(); ct+=1
        for v in adj[u]:
            indeg[v]-=1
            if not indeg[v]: todo.append(v)
    return ct==len(adj)

def reachable(adj,s):
    seen={s}; stack=[s]
    while stack:
        u=stack.pop()
        for v in adj[u]-seen: seen.add(v); stack.append(v)
    return seen

def feasible(k,edges):
    return any(acyclic(comparison_dag(edges,sgn)) for sgn in product((1,-1),repeat=k))

def kernel(k,edges):
    """Return retained subset, or None for a certified NO."""
    edges=set(edges); by=defaultdict(list)
    for e in sorted(edges): by[(e[0][0],e[1][0])].append(e)
    parity=defaultdict(list); pair_witness={}
    for (i,j),es in by.items():
        vals={}
        for e,f in combinations(es,2):
            a=e[0][1]-f[0][1]; b=e[1][1]-f[1][1]
            if a and b: vals[1 if a*b>0 else -1]=(e,f)
        if len(vals)>1: return None
        if vals:
            v,ef=next(iter(vals.items())); parity[i].append((j,v)); parity[j].append((i,v))
            pair_witness[i,j]=ef
    signs=[0]*k; comps=[]; comp_id=[None]*k; keep=set()
    for r in range(k):
        if signs[r]: continue
        ci=len(comps); signs[r]=1; comp_id[r]=ci; C={r}; stack=[r]
        while stack:
            i=stack.pop()
            for j,v in parity[i]:
                s=signs[i]*v
                if signs[j]:
                    if signs[j]!=s: return None
                else:
                    signs[j]=s; comp_id[j]=ci; C.add(j); stack.append(j)
                    keep.update(pair_witness[min(i,j),max(i,j)])
        comps.append(C)
    boundary=[set() for _ in comps]
    local=[set() for _ in comps]
    for (i,j),es in by.items():
        a,b=comp_id[i],comp_id[j]
        if a==b:
            local[a].update(es); continue
        if len(es)==1: retain=es
        else:
            # Absence of parity edge means all edges share an endpoint.
            if len({e[0] for e in es})==1: varying=1
            else:
                assert len({e[1] for e in es})==1; varying=0
            retain=[min(es,key=lambda e:e[varying][1]),max(es,key=lambda e:e[varying][1])]
        keep.update(retain); boundary[a].update(retain); boundary[b].update(retain)
        local[a].update(retain); local[b].update(retain)
    for C,B,E in zip(comps,boundary,local):
        adj=comparison_dag(E,signs,C)
        if not acyclic(adj): return None
        for s in B:
            reached=reachable(adj,s)
            mins={}
            # Prefer source itself at tied minimum on its incident tracks.
            for e in [s]+sorted(reached-{s}):
                for i,p in e:
                    if i not in C: continue
                    q=p*signs[i]
                    if i not in mins or q<mins[i][0]: mins[i]=(q,e)
            selected={e for _,e in mins.values()}
            keep.update(selected)
            # Check the proof's strong witness assertion directly for this source.
            small=comparison_dag(B|selected,signs,C)
            assert (reachable(small,s)&B)==(reached&B)
    assert len(keep)<=2*k+ k*(k-1)*(2*k+1)
    return keep

def literal_graph(k,edges,compress=False):
    """One subdivision per gap, cross endpoints alternate shore via track bipartite choices if possible."""
    E=set(edges); positions=[set() for _ in range(k)]
    for e in E:
        for i,p in e: positions[i].add(p)
    adj=[]; tracks=[]; ids={}
    def add(): adj.append(set()); return len(adj)-1
    def edge(u,v): adj[u].add(v); adj[v].add(u)
    for i,ps in enumerate(positions):
        # compress uses only retained endpoints; full uses all original positions up to maximum.
        ps=sorted(ps) if compress else list(range(1,max(ps,default=0)+1))
        row=[add()]
        for p in ps:
            mid=add(); u=add(); edge(row[-1],mid); edge(mid,u); row.extend((mid,u)); ids[i,p]=u
        mid=add(); tail=add(); edge(row[-1],mid); edge(mid,tail); row.extend((mid,tail)); tracks.append(row)
    for u,v in E: edge(ids[u],ids[v])
    return adj,tracks

def closure(adj,seed):
    blue=set(seed); todo=True
    while todo:
        todo=False
        for u in list(blue):
            w=adj[u]-blue
            if len(w)==1: blue.update(w); todo=True
    return len(blue)==len(adj)

def literal_feasible(k,edges,compress=False):
    adj,paths=literal_graph(k,edges,compress)
    assert sum(len(a)==1 for a in adj)==2*k
    return any(closure(adj,[p[0] if s==1 else p[-1] for p,s in zip(paths,sgn)]) for sgn in product((1,-1),repeat=k))

def all_edges(k,n):
    return [((i,p),(j,q)) for i,j in combinations(range(k),2) for p in range(1,n+1) for q in range(1,n+1)]

def structured(rng,k,n,groups):
    # Generate a valid global schedule of active positions, then choose internal edges and inter-group stars.
    current=[1]*k; snapshots=[tuple(current)]
    todo=[i for i in range(k) for _ in range(n-1)]; rng.shuffle(todo)
    for i in todo: current[i]+=1; snapshots.append(tuple(current))
    edges=set()
    for i,j in combinations(range(k),2):
        possible={((i,s[i]),(j,s[j])) for s in snapshots}
        if groups[i]==groups[j]:
            edges.update(e for e in possible if rng.random()<.6)
        else:
            center=rng.choice((0,1)); witness=rng.choice(sorted(possible)); anchor=witness[center]
            edges.update(e for e in possible if e[center]==anchor and rng.random()<.8)
    flip=[rng.choice((False,True)) for _ in range(k)]
    return {tuple((i,n+1-p if flip[i] else p) for i,p in e) for e in edges}

def check(k,E,do_literal=False,known=None):
    truth=feasible(k,E) if known is None else known
    K=kernel(k,E)
    result=False if K is None else feasible(k,K)
    assert truth==result,(k,E,K,truth,result)
    if do_literal:
        assert literal_feasible(k,E)==truth
        if K is not None: assert literal_feasible(k,K,True)==truth
    return truth,len(E),0 if K is None else len(K)

def main():
    E=all_edges(3,2); small=0; sy=0
    for mask in range(1<<len(E)):
        es={e for i,e in enumerate(E) if mask>>i&1}
        truth,_,_=check(3,es,do_literal=True); small+=1; sy+=truth
    rng=Random(541397200); structured_count=0; large_removed=0; random_count=0; literal_count=small
    for _ in range(180):
        k=rng.randrange(2,8); n=rng.randrange(3,15); groups=[rng.randrange(1+max(1,k//2)) for _ in range(k)]
        E=structured(rng,k,n,groups)
        truth,b,a=check(k,E,do_literal=True,known=True); structured_count+=1; literal_count+=1; large_removed+=b-a
        if E:
            E=set(E); e=rng.choice(sorted(E)); i,p=e[0]; j,q=e[1]; E.add(((i,p),(j,rng.randrange(1,n+1))))
            truth,b,a=check(k,E,do_literal=True); random_count+=1; literal_count+=1; large_removed+=b-a
    # A large positive instance with internal parity component and several external stars.
    k=9;n=140;E=structured(rng,k,n,[0,0,0,0,0,1,1,2,2]); K=kernel(k,E)
    assert K is not None and feasible(k,K); structured_count+=1; large_removed+=len(E)-len(K)
    print(f'PASS {small} exhaustive track graphs ({sy} yes), {structured_count} structured yes, {random_count} perturbed, {literal_count} literal graph pairs; removed {large_removed} cross edges')
    print(f'large instance: {len(E)} -> {len(K)} retained cross edges')
if __name__=='__main__': main()
