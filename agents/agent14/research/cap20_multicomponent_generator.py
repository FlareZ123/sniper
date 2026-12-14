#!/usr/bin/env python3
"""Prototype complete multicomponent generator for root-free 11-shore missing graphs.

It composes any multiset of connected positive-excess kernels and cycle components.
The existing cap20_catalog kernels/subdivisions routines provide the connected pieces.
"""
from pathlib import Path
import sys

ROOT=Path(__file__).resolve().parents[3]
CATALOG=ROOT/"problems/nonbacktracking-stationary-hitting/sims/cap20_agent57"
sys.path.insert(0,str(CATALOG))
import cap20_catalog as c

def cycle_edges(n):
    assert n>=3
    return tuple(sorted((i,(i+1)%n) if i<(i+1)%n else ((i+1)%n,i) for i in range(n)))

def connected_components(K,n):
    pieces=set()
    for v in range(3,n+1):
        pieces.add((0,v,cycle_edges(v)))
    for h in range(2,K+1,2):
        for kernel in c.kernels(h):
            for E,v in c.subdivisions(kernel):
                if v<=n:
                    pieces.add((h,v,tuple(sorted(E))))
    return sorted(pieces)

def free_components_multiset(K,n):
    """All disjoint unions with n vertices and total excess K."""
    pieces=connected_components(K,n)
    out=set()
    def rec(start,hleft,nleft,offset,edges):
        if hleft==0 and nleft==0:
            out.add(tuple(sorted(edges)))
            return
        for i in range(start,len(pieces)):
            h,v,E=pieces[i]
            if h>hleft or v>nleft:
                continue
            shifted=[(u+offset,w+offset) for u,w in E]
            rec(i,hleft-h,nleft-v,offset+v,edges+shifted)
    rec(0,K,n,0,[])
    return sorted(out)

def signature(E,n):
    adj=[set() for _ in range(n)]
    for u,v in E:
        adj[u].add(v);adj[v].add(u)
    seen=set(); comps=[]
    for root in range(n):
        if root in seen: continue
        stack=[root];seen.add(root);vs=[]
        while stack:
            u=stack.pop();vs.append(u)
            for v in adj[u]:
                if v not in seen:seen.add(v);stack.append(v)
        ds=tuple(sorted(len(adj[v]) for v in vs))
        m=sum(len(adj[v]) for v in vs)//2
        comps.append((len(vs),m,ds))
    return tuple(sorted(comps))

def witness():
    E=[]
    for a in (0,4):
        E.extend([(a,a+1),(a,a+2),(a,a+3),(a+1,a+2),(a+1,a+3)])
    E.extend([(8,9),(8,10),(9,10)])
    return tuple(sorted(E))

def main():
    target=signature(witness(),11)
    assert target==((3,3,(2,2,2)),(4,5,(2,2,3,3)),(4,5,(2,2,3,3)))
    catalog={signature(E,11) for E in c.free_eleven(4)}
    prototype={signature(E,11) for E in free_components_multiset(4,11)}
    print("witness_signature:",target)
    print("present_in_repaired_catalog:",target in catalog)
    print("present_in_multicomponent_prototype:",target in prototype)
    print("repaired_catalog_signatures:",len(catalog))
    print("prototype_signatures:",len(prototype))
    assert target in prototype
    assert target in catalog, "The repaired catalog still omits the witness."

if __name__=="__main__":
    main()
