#!/usr/bin/env python3
"""Exact independent checks for Agent42's compact consecutive-star obstructions.

No third-party packages.  Analytic proof is in compact-obstruction-agent42.md.
"""
from itertools import product, combinations

def check_graph(n, edges, k):
    es={tuple(sorted(e)) for e in edges}
    assert len(es)==len(edges) and all(0<=a<b<n for a,b in es)
    adj=[set() for _ in range(n)]
    for a,b in es:
        adj[a].add(b);adj[b].add(a)
    seen={0}; stack=[0]
    while stack:
        for v in adj[stack.pop()]-seen:
            seen.add(v);stack.append(v)
    assert len(seen)==n
    assert min(len(adj[a])+len(adj[b]) for a,b in es)==k*k
    return adj

def legal(k,s):
    return s>=0 and s%k<=s//k

def interval_obstruction(k):
    M=k*(k-1)-1
    assert all(not all(legal(k,r+t) for t in range(k)) for r in range(M+1))

def even_graph(k):
    assert k>=4 and k%2==0
    M=k*(k-1)-1; m=k//2
    edges=[(v,k+x) for v in range(k) for x in range(M)]
    edges += [(2*j,2*j+1) for j in range(m)]
    z=k+M
    for j in range(1,m):
        for _ in range(2):
            edges.extend((v,z) for v in range(2*j,k))
            z+=1
    assert z==k*k+k-3
    assert len(edges)==k*M+k*(k-1)//2
    adj=check_graph(z,edges,k)
    assert all(len(adj[x])==k for x in range(k,k+M))
    assert all(len(adj[x])<k for x in range(k+M,z))
    for j in range(m):
        assert len(adj[2*j])==len(adj[2*j+1])==k*(k-1)+2*j
    return z,len(edges)

def reservoir_graph(k, sparse=False):
    M=k*(k-1)-1
    edges=[(v,k+x) for v in range(k) for x in range(M)]
    edges.append((0,1))
    # Hub index l is l for l=2,...,k-1.
    z0=k+M; h=z0+k-1
    for j in range(1,k):
        z=z0+j-1
        edges.extend((l,z) for l in range(max(2,j),k))
        edges.append((z,h))
    if sparse:
        # h has k-1 z-neighbours plus k(k-1) pendant leaves.
        edges.extend((h,v) for v in range(h+1,h+1+k*(k-1)))
        n=h+1+k*(k-1)
        assert n==2*k*k-1
    else:
        n=h+M+1
        edges.extend(combinations(range(h,n),2))
        assert n==2*k*k-2
    adj=check_graph(n,edges,k)
    assert all(len(adj[x])==k for x in range(k,z0))
    assert all(len(adj[z])<k for z in range(z0,h))
    assert len(adj[0])==len(adj[1])==M+1
    for l in range(2,k):assert len(adj[l])==M+l
    return n,len(edges)

def original_three():
    # 2 copies of pair and hub with five common degree-3 neighbours.
    edges=[]
    for base in (0,8):
        edges.append((base,base+1))
        edges += [(base+j,base+3+i) for j in range(3) for i in range(5)]
        edges += [(base+2,z) for z in (16,17)]
    adj=check_graph(18,edges,3)
    assert len(edges)==36
    states=0
    for xmask in range(1<<10):
        for twinbits in product((0,1),repeat=2):
            scores=[0]*18
            for i,base in enumerate((0,8)):
                scores[base+twinbits[i]]+=1
                scores[base+2]+=2
                for j in range(5):
                    x=base+3+j
                    if xmask>>(5*i+j)&1:
                        for v in range(base,base+3):scores[v]+=1
                    else:scores[x]=3
            states+=1
            assert not all(legal(3,s) for s in scores)
    return states

if __name__=="__main__":
    print("original k=3 exact orientations:",original_three())
    for k in range(3,201):interval_obstruction(k)
    print("arithmetic intervals checked for k=3..200")
    for k in range(4,42,2):even_graph(k)
    print("even one-unit graphs: 19, k=4..40")
    for k in range(3,16):
        reservoir_graph(k)
        reservoir_graph(k,True)
    print("reservoir graphs: 26, k=3..15, dense and sparse")
    print("new k=3 dense witness:",reservoir_graph(3))
