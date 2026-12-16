#!/usr/bin/env python3
"""Finite diagnostics for the all-radius three-state planar rigidity theorem."""
from itertools import product
from collections import defaultdict

def mate(h,x):
    return h-x if x>=0 else -(h+1+x)
def flux(x,y):
    if x==y:return 0
    if x>=0 and y>=0:return (1 if y>x else -1)*(-2)**abs(y-x)
    if x<0 and y<0:
        r,s=-x,-y
        return (1 if s>r else -1)*(-2)**(abs(s-r)-1)
    if x>=0:return -flux(y,x)
    r,s=-x,y
    return (-2)**(s-r) if s>=r else (-2)**(r-s)//2
def rows(h):
    return [(0,0,0)]+[tuple(r if j==i else -r for j in range(3))
                       for r in range(1,h+1) for i in range(3)]
def cyclic_vertices(adj):
    nodes=set(adj)
    for vs in adj.values():nodes.update(vs)
    cyc=set()
    for u in nodes:
        seen=set();queue=list(adj.get(u,()))
        while queue:
            v=queue.pop()
            if v in seen:continue
            seen.add(v)
            if v==u:cyc.add(u);break
            queue.extend(adj.get(v,()))
    return cyc
def check_flux():
    pairs=labels=0
    for h in range(1,51):
        D=range(-h,h+1);Q=rows(h)
        for x,y in product(D,repeat=2):
            assert flux(x,y)==-flux(y,x)
            assert flux(mate(h,x),mate(h,y))==-flux(x,y)
            assert (flux(x,y)==0)==(x==y)
            labels+=1
        for a,b in product(Q,repeat=2):
            assert sum(map(flux,a,b))==0
            pairs+=1
        assert all(flux(-r,r)==1 for r in range(1,h+1))
        assert all(flux(-r,r+1)==-2 for r in range(1,h))
    return pairs,labels
def check_rainbows():
    triples=transitions=cycle_edges=0
    for h in range(2,16):
        Q=rows(h);adj=defaultdict(set);annotations=defaultdict(set)
        for a,b,c in product(Q,repeat=3):
            if len({a,b,c})!=3:continue
            mags=tuple(abs(x[0]) for x in (a,b,c))
            if len(set(mags))==3:continue
            triples+=1
            P=tuple(zip(a,b,c));sizes=tuple(len(set(z)) for z in P)
            if len(set(mags))==1:
                assert sizes==(2,2,2)
                assert {next(i for i in range(3) if p[i]>0) for p in P}=={0,1,2}
                continue
            assert sorted(sizes)==[2,3,3]
            j=sizes.index(2);i,k=[i for i in range(3) if i!=j]
            p=P[j];co=next(x for x in p if p.count(x)==2)
            exc=next(i for i in range(3) if p[i]!=co)
            for i,k in ((i,k),(k,i)):
                u=P[i];v=tuple(mate(h,x) for x in P[k])
                adj[u].add(v);annotations[u,v].add((co,p[exc],exc))
        transitions+=len(annotations);C=cyclic_vertices(adj)
        for u in C:
            out=adj[u]&C
            assert len(out)==1
            v=next(iter(out));lab=annotations[u,v]
            assert len(lab)==1
            co,ex,c=next(iter(lab));assert co<0 and ex==1-co
            w=next(iter(adj[v]&C));c2=next(iter(annotations[v,w]))[2]
            z=next(iter(adj[w]&C));c3=next(iter(annotations[w,z]))[2]
            assert len({c,c2,c3})==3
            cycle_edges+=1
    return triples,transitions,cycle_edges
if __name__=='__main__':
    print('flux local pairs and label pairs:',check_flux())
    print('rainbow triples, transitions, cyclic transitions:',check_rainbows())
    print('PASS')
