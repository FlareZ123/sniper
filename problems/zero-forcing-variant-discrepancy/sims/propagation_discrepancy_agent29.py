"""Reproduce the two propagation-discrepancy counterexamples (Python 3 + NetworkX)."""
import math
import networkx as nx

def trace(G, seeds, skew):
    white=set(G)-set(seeds); rounds=[]
    while white:
        hit=set()
        if skew:
            for v in G:
                x=set(G[v])&white
                if len(x)==1:hit.update(x)
        else:
            for c in nx.connected_components(G.subgraph(white)):
                for v in set(G)-white:
                    x=set(G[v])&c
                    if len(x)==1:hit.update(x)
        if not hit:return None
        rounds.append(sorted(hit));white-=hit
    return rounds

def family(k,L):
    G=nx.Graph();a=[];b=[];c=[];m=[]
    for i in range(k):
        x,y,z=3*i,3*i+1,3*i+2
        a.append(x);b.append(y);c.append(z)
        G.add_edges_from([(x,y),(y,z),(z,x)])
    nextv=3*k
    for i in range(k-1):
        path=[c[i]]+list(range(nextv,nextv+L-1))+[a[i+1]]
        nextv+=L-1;nx.add_path(G,path);m.append(path[L//2])
    return G,{a[0],*b},{a[0],c[-1],*m}

def main():
    G=nx.Graph();G.add_nodes_from(range(7))
    G.add_edges_from([(0,1),(0,4),(1,2),(1,4),(2,5),(3,6),(4,5),(5,6)])
    print('skew witness', nx.to_graph6_bytes(G,header=False).decode().strip())
    assert trace(G,[],True) is None
    traces=[trace(G,[v],True) for v in range(7)]
    for v,T in enumerate(traces):print('seed',v,T)
    assert [None if T is None else len(T) for T in traces]==[None,2,5,4,3,3,None]
    checked=0
    for k in range(2,9):
        for L in range(2,15):
            G,slow,fast=family(k,L)
            n=len(G)
            assert n==2*k+1+(k-1)*L
            assert len(slow)==len(fast)==k+1
            t=len(trace(G,slow,False));s=len(trace(G,fast,False))
            assert t==n-k-1 and s<=math.ceil(L/2)+1
            checked+=1
            if k in (4,5,6) and L==2*k:
                print('PSD',n,k+1,t,s,'difference',t-s,'ordinary bound',math.floor(n-2*math.sqrt(n)+1))
    print('PSD family parameter pairs',checked,'PASS')
if __name__=='__main__':main()
