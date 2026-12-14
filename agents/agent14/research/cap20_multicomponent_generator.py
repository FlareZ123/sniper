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

def witness6():
    E=[]
    for u in range(4):
        for v in range(u+1,4):
            E.append((u,v))
    E.extend([(4,5),(4,6),(4,7),(5,6),(5,7)])
    E.extend([(8,9),(8,10),(9,10)])
    return tuple(sorted(E))

def main():
    target4=signature(witness(),11)
    target6=signature(witness6(),11)
    assert target4==((3,3,(2,2,2)),(4,5,(2,2,3,3)),(4,5,(2,2,3,3)))
    assert target6==((3,3,(2,2,2)),(4,5,(2,2,3,3)),(4,6,(3,3,3,3)))
    catalog4={signature(E,11) for E in c.free_eleven(4)}
    catalog6={signature(E,11) for E in c.free_eleven(6)}
    prototype4={signature(E,11) for E in free_components_multiset(4,11)}
    prototype6={signature(E,11) for E in free_components_multiset(6,11)}
    print("K4_witness_in_catalog_and_prototype:",target4 in catalog4,target4 in prototype4)
    print("K6_witness_in_catalog_and_prototype:",target6 in catalog6,target6 in prototype6)
    print("catalog_signature_counts:",len(catalog4),len(catalog6))
    print("prototype_signature_counts:",len(prototype4),len(prototype6))
    assert target4 in prototype4 and target6 in prototype6
    assert target4 in catalog4 and target6 in catalog6, "The repaired catalog still omits a witness."

if __name__=="__main__":
    main()
