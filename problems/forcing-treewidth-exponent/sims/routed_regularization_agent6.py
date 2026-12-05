#!/usr/bin/env python3
"""Deterministic diagnostic for the Agent6 routed cubic regularization lemma.

No dependency on a forcing solver or the correctness of A38's signature theorem:
this tests the routing, chain structure, exact cubic degree, cluster locality,
and deletion connectivity on literal A38 gadgets. The forcing proof is analytic.
"""
from collections import Counter, defaultdict
from itertools import product
import random


def route(n, arcs):
    """Return directed source-to-sink paths and singleton local pairs."""
    out = [0]*n
    inn = [0]*n
    for u,v in arcs:
        out[u]+=1; inn[v]+=1
    assert all(1<=x<=2 for x in out+inn)
    adj=[set() for _ in range(n)]
    for u,v in arcs: adj[u].add(v)
    paths=[]
    # Maintain net flow on remaining arcs. Reachability guarantees a sink.
    bal=[out[i]-inn[i] for i in range(n)]
    for s in range(n):
        if bal[s]<=0: continue
        prev={s:None}; todo=[s]; t=None
        for u in todo:
            if bal[u]<0:
                t=u; break
            for v in sorted(adj[u]):
                if v not in prev: prev[v]=u; todo.append(v)
        assert t is not None
        path=[t]
        while path[-1]!=s: path.append(prev[path[-1]])
        path.reverse()
        for u,v in zip(path,path[1:]): adj[u].remove(v)
        bal[s]-=1; bal[t]+=1
        paths.append(path)
    assert not any(bal)
    used=Counter(x for p in paths for x in zip(p,p[1:]))
    assert set(used)<=set(arcs) and max(used.values(),default=0)<=1
    paths += [[i] for i in range(n) if inn[i]==out[i]==1]
    assert sorted(p[0] for p in paths)==[i for i in range(n) if inn[i]==1]
    assert sorted(p[-1] for p in paths)==[i for i in range(n) if out[i]==1]
    visits=Counter(i for p in paths for i in p)
    assert max(visits.values(),default=0)<=2
    return paths


def edge(adj,u,v):
    assert u!=v and v not in adj[u]
    adj[u].add(v); adj[v].add(u)


def gadget_zt():
    # L0..L8 are 0..8, R0..R8 are 9..17. Ports a=L6, b=R5.
    masks=[50,50,194,140,289,260,280,137,69]
    a=[set() for _ in range(18)]
    for i,m in enumerate(masks):
        for j in range(9):
            if m>>j&1: edge(a,9+i,j)
    return a,[0]*9+[1]*9,6,14


def gadget_ztd():
    adj=[]; shore=[]
    def vertex(s):
        i=len(adj); adj.append(set()); shore.append(s); return i
    def e(u,v):
        assert shore[u]!=shore[v]; edge(adj,u,v)
    def lock(s):
        # Mirror by s=1. A,B on opposite shore to external vertex x.
        A,B=vertex(1-s),vertex(1-s)
        w,u,v,f,j=[vertex(s) for _ in range(5)]
        M,N=vertex(1-s),vertex(1-s)
        for p in ([A,w,B],[A,u,M,v,B],[A,f,N,j,B]):
            for i,k in zip(p,p[1:]):e(i,k)
        b,c1,c2,d=[vertex(t) for t in (1-s,1-s,1-s,s)]
        for i,k in [(b,u),(c1,w),(c1,v),(c2,f),(c2,j),(d,M),(d,N)]:e(i,k)
        return b,[b,c1,c2,d]
    b,gates1=lock(0); a,gates2=lock(1)
    gates=gates1+gates2
    P=[vertex(i%2) for i in range(16)]
    for i in range(16):
        s=shore[P[i]]; L=[vertex(s) for _ in range(2)]; R=[vertex(1-s) for _ in range(2)]
        p,q=vertex(1-s),vertex(s)
        for u,v in product(L,R):e(u,v)
        for u in L:e(p,u)
        for v in R:e(q,v)
        e(P[i],p);e(P[(i+1)%16],q)
    for s in (0,1):
        prim=[p for p in P if shore[p]==s]
        gs=[g for g in gates if shore[g]==s]
        for i,g in enumerate(gs):
            q=vertex(1-s);e(q,prim[2*i]);e(q,prim[2*i+1]);e(q,g)
    assert len(adj)==146
    return adj,shore,a,b


def connected(adj,removed=None):
    vs=set(range(len(adj)))-{removed}
    if not vs:return True
    todo=[next(iter(vs))];seen=set(todo)
    for u in todo:
        for v in adj[u]:
            if v!=removed and v not in seen:seen.add(v);todo.append(v)
    return seen==vs


def check(n,arcs,kind,layout,delete_checks=False):
    paths=route(n,arcs)
    adj=[set() for _ in range(2*n)];shore=[0]*n+[1]*n
    cluster=[i%n for i in range(2*n)]
    for i in range(n):edge(adj,i,i+n)
    for u,v in arcs:edge(adj,u,v+n)
    original=[set(x) for x in adj]
    gadj,gshore,a,b=kind();h=len(gadj)
    assert [i for i,x in enumerate(gadj) if len(x)==2]==sorted([a,b])
    assert all(len(x) in (2,3) for x in gadj)
    assert connected(gadj) and all(connected(gadj,i) for i in range(h))
    for p in paths:
        prev=p[-1]  # L target, chain traverses reverse directed path
        for i in reversed(p):
            shift=len(adj);adj.extend(set() for _ in gadj);shore.extend(gshore);cluster.extend([i]*h)
            for u,ns in enumerate(gadj):
                for v in ns:
                    if u<v:edge(adj,shift+u,shift+v)
            edge(adj,prev,shift+b);prev=shift+a
        edge(adj,prev,p[0]+n)
    assert all(len(x)==3 for x in adj)
    assert all(shore[u]!=shore[v] for u,ns in enumerate(adj) for v in ns)
    assert all(adj[u]&set(range(2*n))==original[u] for u in range(2*n))
    assert len(adj)==2*n+h*sum(map(len,paths))
    assert max(Counter(cluster).values())<=2+2*h
    base_edges={frozenset((u,v)) for u,v in arcs}
    assert all(cluster[u]==cluster[v] or frozenset((cluster[u],cluster[v])) in base_edges for u,ns in enumerate(adj) for v in ns)
    pos={v:i for i,v in enumerate(layout)}
    B=max(abs(pos[u]-pos[v]) for u,ns in enumerate(original) for v in ns)
    clusters=sorted(range(n),key=lambda u:min(pos[u],pos[u+n]))
    idx=defaultdict(list)
    for v,c in enumerate(cluster):idx[c].append(v)
    new_order=[v for c in clusters for v in idx[c]]
    p2={v:i for i,v in enumerate(new_order)}
    bw=max(abs(p2[u]-p2[v]) for u,ns in enumerate(adj) for v in ns)
    assert bw<=(2+2*h)*(2*B+1)-1
    base2=connected(original) and all(connected(original,i) for i in range(2*n))
    if base2:
        assert connected(adj)
        if delete_checks:assert all(connected(adj,i) for i in range(len(adj)))
    return len(paths),sum(map(len,paths)),len(adj),bw,(len(adj) if base2 and delete_checks else 0)


def main():
    rng=random.Random(6102605)
    cases=[]
    for n in range(2,5):
        all_arcs=[(u,v) for u in range(n) for v in range(n) if u!=v]
        for mask in range(1<<len(all_arcs)):
            arcs=[a for i,a in enumerate(all_arcs) if mask>>i&1]
            out=Counter(u for u,v in arcs);inn=Counter(v for u,v in arcs)
            if all(1<=out[i]<=2 and 1<=inn[i]<=2 for i in range(n)):cases.append((n,arcs))
    # Directed cycle + a subset of a second partial permutation: always degree 1/2.
    for n in range(5,35):
        for _ in range(12):
            perm=list(range(n));rng.shuffle(perm)
            arcs={(perm[i],perm[(i+1)%n]) for i in range(n)}
            q=list(range(n));rng.shuffle(q)
            arcs|={(i,v) for i,v in enumerate(q) if i!=v and rng.random()<.65}
            cases.append((n,sorted(arcs)))
    stats=Counter();longest=0;worst=0
    for j,(n,arcs) in enumerate(cases):
        paths=route(n,arcs);longest=max(longest,max(map(len,paths),default=0))
        layout=list(range(2*n));rng.shuffle(layout)
        for kind in (gadget_zt,gadget_ztd):
            # Deletion replay on a bounded deterministic subset of smallest graphs.
            k,t,N,bw,dels=check(n,arcs,kind,layout,j<10)
            stats['lifts']+=1;stats['chains']+=k;stats['gadgets']+=t;stats['deletions']+=dels
            worst=max(worst,N)
    print('PASS',len(cases),'routings',dict(stats),'longest path',longest,'max lift order',worst)

if __name__=='__main__':main()
