#!/usr/bin/env python3
"""Independent BFS and explicit trace for all connected nested-cap formulas."""
from collections import deque
from forcing_caps112 import make

def shortest_port_path(G,L,R):
    T=G.subgraph(v for v in G if isinstance(v,int))
    q=deque(L); prev={v:None for v in L}; ends=set(R)
    while q:
        u=q.popleft()
        if u in ends:
            path=[u]
            while prev[path[-1]] is not None:path.append(prev[path[-1]])
            return list(reversed(path))
        for v in T[u]:
            if v not in prev:prev[v]=u;q.append(v)
    raise AssertionError('tube disconnected')

def closed_formula(r,M):
    if r%4 in (0,3):return M//r
    if r%4==1:return M//(r+1)
    return (M+2)//(r+2)

def check(r,M):
    G,L,R,pivots,caps=make(r,M)
    C,A,_=caps[0]; D,B,_=caps[1]
    path=shortest_port_path(G,L,R)
    assert len(path)-1==closed_formula(r,M),(r,M,path,closed_formula(r,M))
    a=path[0]
    pivot=A[0][1][0];missing_cap=next(v for v in C if v!=pivot)
    omitted=[]
    for k in range(1,len(A)):
        block=A[k][0]-A[k-1][0]
        assert len(block)>=2
        omitted.append(min(block-{a}))
    seed=(set(L)-set(omitted))|(set(C)-{missing_cap})|set(path)
    for _,vs in B:seed.update(vs[1:])
    assert len(seed)==2*r+r%2+len(path)-1
    import networkx as nx
    assert nx.is_connected(G.subgraph(seed))
    blue=set(seed)
    def force(u,v):
        if v in blue:return
        assert u in blue and set(G[u])-blue=={v},(r,M,u,v,set(G[u])-blue)
        blue.add(v)
    force(pivot,missing_cap)
    for k,i in enumerate(omitted,1):force(A[k][1][0],i)
    for t,u in enumerate(pivots):force(u,t)
    for k in range(len(B)-1,-1,-1):
        Y,vs=B[k]
        if k:u=min(Y-B[k-1][0])
        elif Y:u=min(Y)
        else:u=next(v for v in D if v in blue)
        force(u,vs[0])
    assert blue==set(G)

def main():
    checked=0
    for r in range(3,37):
        for M in range(2*r+4,2*r+4+3*(r+2)):
            if r%4==1 and M%2:continue
            if r%4==2 and M%2==0:continue
            check(r,M);checked+=1
    print(f'PASS {checked} all-residue connected witnesses and independent BFS distances')
if __name__=='__main__':main()
