"""Exact small-profile check and constructive tests for all-odd 3-edge-connected theorem.
Dependency: networkx, only for literal graph tests. Finite profile check is stdlib.
"""
from itertools import product, combinations
from collections import Counter
import random
import networkx as nx

def splits(n):
    return [(x,y) for x in range(n+1) for y in range(n-x+1)]

def extras(d,k,a,hx,hy,lx,ly):
    if d==3 and a==-3 and k==1:
        return [2*(hx+hy)]
    if d==3 and a==-3 and k==0:
        return ([4] if lx+ly>0 else [])+([0] if lx+ly<3 else [])
    return [0]

def profiles(d,k,a):
    lo=10**6; count=0
    for (cx,cy),(hx,hy),(lx,ly) in product([(0,0),(1,0),(0,1)],splits(k),splits(d-k)):
        cp=a*(cx-cy)+3*(hx-hy)-(lx-ly)
        if cp>=-3: continue
        budget=-4-cp
        for fx in range(budget//3+1):
            for fy in range(budget-3*fx+1):
                for fxa,fya in product(range(fx+1),range(fy+1)):
                    for extra in extras(d,k,a,hx,hy,lx,ly):
                        pin=hx+hy+lx+ly
                        cen=cx+cy
                        z=cen+pin+fx+fy
                        za=cen+fxa+fya
                        zb=z-za
                        dz=d*z+extra
                        delta=max(3,dz-2*((za-cen)*zb+cen*pin),pin if cen==0 else d-pin)
                        e0=cx*(hy+ly)+cy*(hx+lx)
                        same=fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)
                        b0=dz-2*same
                        C=cp+3*fx+fy
                        Q=max(delta+2*e0,b0)+4*e0+3*C
                        assert Q>-12,(d,k,a,cx,cy,hx,hy,lx,ly,fx,fy,fxa,fya,extra,Q)
                        lo=min(lo,Q); count+=1
    return lo,count

def factor(G,g,f):
    K=nx.Graph()
    for u,v in G.edges():
        K.add_edge(('i',u,v),('i',v,u))
    for v in G:
        I=[('i',v,u) for u in G[v]]
        M=[('m',v,j) for j in range(G.degree(v)-f[v])]
        O=[('o',v,j) for j in range(f[v]-g[v])]
        K.add_nodes_from(M+O)
        K.add_edges_from(product(I,M+O))
        K.add_edges_from(combinations(O,2))
    M=nx.max_weight_matching(K,maxcardinality=True)
    assert 2*len(M)==len(K)
    red={tuple(sorted((a[1],b[1]))) for a,b in M if a[0]==b[0]=='i'}
    r=Counter(v for e in red for v in e)
    assert all(g[v]<=r[v]<=f[v] and (r[v]-g[v])%2==0 for v in G)
    return red

def construct(G):
    assert nx.edge_connectivity(G)>=3 and nx.is_bipartite(G)
    assert all(G.degree(v)%2 for v in G)
    c=nx.bipartite.color(G)
    assert sum(c.values())%2==0
    assert sum(G.degree(v)//2 for v in G)%2==1
    d=min(dict(G.degree()).values())
    vs=[v for v in G if G.degree(v)==d and (d!=3 or any(G.degree(u)>3 for u in G[v]))]
    v=vs[0]
    chi={u:1 if c[u]==c[v] else -1 for u in G}
    same={u for u in G[v] if G.degree(u)%4==d%4}
    a=1 if len(same)<=d//2 else -3
    high=same if a==1 else set(G[v])-same
    g={};f={}
    for u in G:
        ts=[a] if u==v else [3] if u in high else [-1] if u in G[v] else [-1,3]
        rs=[(G.degree(u)+chi[u]*t)//2 for t in ts]
        g[u]=min(rs);f[u]=max(rs)
    red=factor(G,g,f)
    r=Counter(u for e in red for u in e)
    W={u:(G.degree(u)+2*r[u])%8 for u in G}
    assert all(W[u]!=W[w] for u,w in G.edges())
    return d,a,len(high),len(red)

def random_odd_graph(m,n,p,rng):
    G=nx.Graph();G.add_nodes_from(range(m+n))
    for i in range(m-1):
        for j in range(n-1):
            if rng.random()<p:G.add_edge(i,m+j)
        if G.degree(i)%2==0:G.add_edge(i,m+n-1)
    for j in range(n-1):
        if G.degree(m+j)%2==0:G.add_edge(m-1,m+j)
    if G.degree(m-1)%2==0:G.add_edge(m-1,m+n-1)
    assert all(G.degree(v)%2 for v in G)
    return G

def main():
    count=0
    for d in [3,5,7]:
        for k,a in product(range(d//2+1),[1,-3]):
            lo,num=profiles(d,k,a);count+=num
            print('profile',d,k,a,'minQ',lo,'checks',num)
    print('finite profiles PASS',count)
    rng=random.Random(360411236); ct=Counter(); trials=0
    for m,n,p in [(4,6,.83),(6,8,.75),(8,10,.88),(10,12,.91),(12,14,.91),(14,16,.91)]:
        made=0
        for _ in range(600):
            G=random_odd_graph(m,n,p,rng);trials+=1
            if min(dict(G.degree()).values())<3 or nx.edge_connectivity(G)<3:continue
            d,a,k,r=construct(G);ct[(d,a)]+=1;made+=1
            if made>=12:break
    for d in [9,11,13,15]:
        m,n=d+1,d+3
        G=nx.complete_bipartite_graph(m,n)
        G.remove_edges_from((0,m+j) for j in range(3))
        G.remove_edges_from((i,m+i+2) for i in range(1,m))
        dd,a,k,r=construct(G);assert dd==d;ct[(dd,a)]+=1;trials+=1
    print('literal graph constructions PASS',sum(ct.values()),'of',trials,'trials',sorted(ct.items()))

if __name__=='__main__':main()
