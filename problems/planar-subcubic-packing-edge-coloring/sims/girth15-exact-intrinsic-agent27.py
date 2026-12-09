#!/usr/bin/env python3
"""Seeded regression for the all-exact descendant cycle and corridor rules.
Only standard library. Usage: python3 girth15-exact-intrinsic-agent27.py [trials].
Nodes carry arbitrary incidence offsets; exterior parent bits/labels are independent.
"""
from collections import defaultdict, deque
from random import Random
import sys


def forest_cycle(n, edges, flexible):
    p = list(range(n))
    def rep(v):
        while v != p[v]:
            v = p[v]
        return v
    tree = [[] for _ in range(n)]
    for i,(u,v,_,_) in enumerate(edges):
        if u < 0 or not flexible[u] or not flexible[v]:
            continue
        ru,rv = rep(u),rep(v)
        if ru != rv:
            p[ru] = rv
            tree[u].append((v,i)); tree[v].append((u,i))
        else:
            # Path u->v in previous spanning forest, followed by new edge v->u.
            q = deque([u]); prev = {u:None}
            while v not in prev:
                x = q.popleft()
                for y,e in tree[x]:
                    if y not in prev:
                        prev[y] = (x,e); q.append(y)
            vs,es = [v],[]
            while vs[-1] != u:
                x,e = prev[vs[-1]]
                vs.append(x); es.append(e)
            return list(reversed(vs)),list(reversed(es))+[i]
    return None


def closure(seed, out, edges):
    include = set(seed)
    q = deque(seed)
    while q:
        u=q.popleft()
        for e in out[u]:
            v=edges[e][1]
            if v not in include:
                include.add(v); q.append(v)
    return include


def cycle_routes(vs, es, edges):
    k=len(vs); routes={}; sinks=set()
    for j,u in enumerate(vs):
        # Both incident edges point outward at a source; choose clockwise route.
        if edges[es[j]][0]!=u or edges[es[(j-1)%k]][0]!=u:
            continue
        l=j
        while edges[es[l]][0]==vs[l]:
            assert vs[l] not in routes
            routes[vs[l]]=es[l]
            l=(l+1)%k
        assert vs[l] not in sinks
        sinks.add(vs[l])
    return routes,sinks


def assign(edges, inc, out, flexible, include, routes, rng, exterior=None):
    labels={}; roots={}; transfers=0; anchored=0
    exterior={} if exterior is None else dict(exterior)
    for v in sorted(include):
        pp=[]
        for e in inc[v]:
            u,_,hu,hv=edges[e]
            if u in include:
                b=int(roots[u]==e); lab=labels[u]^hu
            else:
                if e not in exterior:
                    exterior[e]=(rng.randrange(2),rng.randrange(2))
                b,lab=exterior[e]
            pp.append((e,b,lab^hv))
        selected=[(e,p) for e,b,p in pp if b]
        if not flexible[v]:
            assert len({p for e,p in selected})<=1, (v,selected)
            roots[v]=None
            labels[v]=selected[0][1] if selected else 0
            anchored+=1
        elif len(selected)==0:
            roots[v],_,labels[v]=pp[0]
        elif len(selected)==1:
            roots[v],p=selected[0]; labels[v]=p^1
        elif len(selected)==2 and selected[0][1]!=selected[1][1]:
            roots[v]=selected[0][0]; labels[v]=selected[1][1]
        else:
            assert len(selected)==2 and selected[0][1]==selected[1][1]
            assert v in routes, (v,selected)
            roots[v]=routes[v]; labels[v]=selected[0][1]; transfers+=1
    for e,(u,v,hu,hv) in enumerate(edges):
        if u not in include and v not in include: continue
        assert v in include  # descendant closure
        b=int(roots[v]==e); lv=labels[v]^hv
        if u in include:
            a=int(roots[u]==e); lu=labels[u]^hu
        else:
            a,lu=exterior[e]
        assert (not a and not b) or ((lu^lv)==int(a and b)), (e,u,v,a,b,lu,lv)
    return transfers,anchored


def run(trials=40000):
    rng=Random(2701339); cycles=transfers=intrinsic=parallel=0
    corridors=controlled=0
    for trial in range(trials):
        n=rng.randrange(3,81)
        flexible=[rng.random()<.73 for _ in range(n)]
        edges=[]; inc=[[] for _ in range(n)]; out=[[] for _ in range(n)]
        for v in range(n):
            # Negative parent index is an exterior source. Parallel arcs allowed.
            for _ in range(2):
                u=rng.randrange(-3,v)
                e=len(edges); edges.append((u,v,rng.randrange(2),rng.randrange(2)))
                inc[v].append(e)
                if u>=0:out[u].append(e)
        cyc=forest_cycle(n,edges,flexible)
        if cyc is not None:
            vs,es=cyc
            include=closure(vs,out,edges)
            routes,sinks=cycle_routes(vs,es,edges)
            assert all(flexible[v] for v in routes)
            tr,an=assign(edges,inc,out,flexible,include,routes,rng)
            cycles+=1; transfers+=tr; intrinsic+=an; parallel+=len(vs)==2
        # Model a removed tree patch T as some outgoing ports of one outside node.
        # Include descendants of all its target ports. At most two selected roots,
        # distinct target resources, with an arbitrary fixed label at each root.
        if n>1:
            t=rng.randrange(-3,n-1)
            tports=[e for e,(u,v,_,_) in enumerate(edges) if u==t]
            if tports:
                include=closure([edges[e][1] for e in tports],out,edges)
                reps={}
                for e in tports: reps.setdefault(edges[e][1],e)
                chosen=set(rng.sample(list(reps.values()),rng.randrange(min(2,len(reps))+1)))
                ext={e:(int(e in chosen),rng.randrange(2)) for e in tports}
                for e in chosen:
                    v=edges[e][1]
                    other=next(f for f in inc[v] if f!=e)
                    u=edges[other][0]
                    if u not in include and other not in ext:
                        ext[other]=(0,rng.randrange(2)); controlled+=1
                tr,an=assign(edges,inc,out,flexible,include,{},rng,ext)
                assert tr==0
                corridors+=1
    print('PASS',dict(trials=trials,flexible_cycles=cycles,parallel_cycles=parallel,token_transfers=transfers,intrinsic_descendants=intrinsic,corridor_closures=corridors,controlled_root_ports=controlled))

if __name__=='__main__':run(int(sys.argv[1]) if len(sys.argv)>1 else 40000)
