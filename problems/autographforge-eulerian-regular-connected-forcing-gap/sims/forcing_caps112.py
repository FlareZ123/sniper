#!/usr/bin/env python3
"""Independent exact integer checks for the nested-cap chordal Eulerian family.
Uses networkx only for independent graph-class and small-instance vertex-connectivity checks.
No finite computation is used as an all-order proof.
"""
from math import ceil
import networkx as nx

def lifetime(r, i):
    if r % 4 in (0, 3):
        return r
    return r+2 if i % 2 == 0 else r-2

def retirement(r, i):
    return i + lifetime(r, i)

def active(r, t):
    return [i for i in range(t-r-2, t) if retirement(r,i) >= t]

def cap_counts(r, ports, left, M):
    j = {i: retirement(r,i) if left else M-1-i for i in ports}
    upper = {i:r+2-j[i] for i in ports}
    c = {}
    for parity in (0,1):
        seq = sorted((i for i in ports if (r+j[i])%2==parity),key=lambda i:-j[i])
        for k in range(0,len(seq)-1,2):
            c[seq[k]]=c[seq[k+1]]=min(upper[seq[k]],upper[seq[k+1]])
        if len(seq)%2:
            assert r%2==1 and parity==0
            c[seq[-1]]=r+1
    assert len(c)==r and all(0<c[i]<=upper[i] and c[i]%2==(r+j[i])%2 for i in ports)
    assert all(sum(x<=q for x in c.values())<=q for q in range(r+1))
    return c

def make(r,M):
    assert r>=3 and M>=2*r
    if r%4==1: assert M%2==0
    if r%4==2: assert M%2==1
    L,R=active(r,0),active(r,M)
    assert len(L)==len(R)==r and not set(L)&set(R)
    G=nx.Graph(); G.add_nodes_from(L+list(range(M)))
    G.add_edges_from((u,v) for k,u in enumerate(L) for v in L[k+1:])
    pivots=[]
    for t in range(M):
        A=active(r,t); assert len(A)==r
        assert all(G.has_edge(u,v) for k,u in enumerate(A) for v in A[k+1:])
        G.add_edges_from((u,t) for u in A)
        pivots.append(next(u for u in A if retirement(r,u)==t))
    cap_data=[]
    for side,ports,left in [('L',L,True),('R',R,False)]:
        c=cap_counts(r,ports,left,M)
        cap=[(side,k) for k in range(1,r+2)]
        G.add_nodes_from(cap); G.add_edges_from((u,v) for k,u in enumerate(cap) for v in cap[k+1:])
        for i,k in c.items(): G.add_edges_from((i,v) for v in cap[:k])
        by_neigh={}
        for v in cap:
            Y=frozenset(i for i in ports if G.has_edge(i,v))
            by_neigh.setdefault(Y,[]).append(v)
        groups=sorted(by_neigh.items(),key=lambda z:len(z[0]))
        assert len(groups)==r//2+1 if r%2==0 else len(groups)==(r+1)//2
        assert len(groups[-1][1])>=2
        assert all(len(Y)%2==r%2 for Y,_ in groups)
        assert groups[-1][0]==frozenset(ports)
        cap_data.append((cap,groups,c))
    return G,L,R,pivots,cap_data

def witness(G,L,R,pivots,cap_data,connected=False,r=None,M=None):
    C,A,_=cap_data[0]; D,B,_=cap_data[1]
    pivot=A[0][1][0]; missing_cap=next(v for v in C if v!=pivot)
    missing_ports=[min(A[k][0]-A[k-1][0]) for k in range(1,len(A))]
    seed=(set(L)-set(missing_ports))|(set(C)-{missing_cap})
    for _,vs in B: seed.update(vs[1:])
    if connected:
        assert r and M and M%r==0
        seed.update(range(0,M,r))
        assert nx.is_connected(G.subgraph(seed))
    assert all(any(v in seed for v in G[u]) for u in seed)
    blue=set(seed)
    def force(u,v):
        if v in blue:return
        assert u in blue and set(G[u])-blue=={v},(u,v,set(G[u])-blue)
        blue.add(v)
    force(pivot,missing_cap)
    for k,i in enumerate(missing_ports,1):force(A[k][1][0],i)
    for t,u in enumerate(pivots):force(u,t)
    for k in range(len(B)-1,-1,-1):
        Y,vs=B[k]
        if k: u=min(Y-B[k-1][0])
        elif Y: u=min(Y)
        else: u=next(v for v in D if v in blue)
        force(u,vs[0])
    assert blue==set(G)
    return len(seed)

def main():
    checked=0
    connectivity_checked=0
    for r in range(3,25):
        for M in (2*r+5,4*r+7,7*r+9):
            if r%4==1 and M%2: M+=1
            if r%4==2 and M%2==0: M+=1
            G,L,R,pivots,caps=make(r,M)
            assert all(d%2==0 for _,d in G.degree())
            assert max(dict(G.degree()).values())==2*r+2
            assert nx.is_chordal(G)
            if r <= 10 and M <= 50:
                assert nx.node_connectivity(G)==r
                connectivity_checked+=1
            assert witness(G,L,R,pivots,caps)==2*r+r%2
            checked+=1
        if r%4 in (0,3):
            for m in (2,3,7):
                M=m*r
                G,L,R,pivots,caps=make(r,M)
                assert witness(G,L,R,pivots,caps,True,r,M)==m+2*r+r%2
                checked+=1
    print(f'PASS {checked} graph/trace instances; {connectivity_checked} exact NetworkX connectivity checks; r=3..24, all residues')
if __name__=='__main__':main()
