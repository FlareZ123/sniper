"""All-order max certificate by marked block kernels and monotone deficit pruning.
Python + NetworkX; see linked proof. Default D=14.
"""
import argparse
import collections
import itertools as it
import math
import time
import importlib.util
import sys
from pathlib import Path
import networkx as nx


def load(filename,name):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(filename))
    mod=importlib.util.module_from_spec(spec);sys.modules[name]=mod;spec.loader.exec_module(mod)
    return mod


mc=load('min-kernel-certificate-agent46.py','mincert46')
Unique,cycle_count,base_edges,expand,modify,polynomial=(mc.Unique,mc.cycle_count,mc.base_edges,mc.expand,mc.modify,mc.polynomial)
rt=load('rooted-minima-agent46.py','rooted46')
kernels,partitions=rt.kernels,rt.partitions


def reorder(A,r):
    p=[r]+[i for i in range(len(A)) if i!=r]
    return tuple(tuple(A[i][j] for j in p) for i in p)


def mark_edge(A,u,v):
    k=len(A);B=[list(row)+[0] for row in A]+[[0]*(k+1)]
    B[u][v]-=1;B[v][u]-=1
    B[u][k]=B[k][u]=1;B[v][k]=B[k][v]=1
    return reorder(tuple(map(tuple,B)),k)


def marker(A):
    B=[list(row) for row in A];B[0][0]+=1000
    return tuple(map(tuple,B))


def unmarker(A):
    B=[list(row) for row in A];B[0][0]-=1000
    return tuple(map(tuple,B))


def marked_blocks(D):
    out=collections.defaultdict(Unique);out[1].add(marker(((1,),)))
    count=0
    for c in range(2,(math.isqrt(8*D+1)-1)//2+1):
        U=Unique()
        for k in range(2,2*c-1):
            for excess in partitions(2*c-2-k,k):
                for edges in kernels(tuple(3+x for x in excess)):
                    if k>=3:
                        G=nx.Graph();G.add_nodes_from(range(k));G.add_edges_from((u,v) for u,v,_ in edges)
                        if not nx.is_biconnected(G):continue
                    A=[[0]*k for _ in range(k)]
                    for u,v,m in edges:A[u][v]=A[v][u]=m
                    A=tuple(map(tuple,A));d=cycle_count(A,D)
                    if d>D or not U.add(A):continue
                    count+=1
                    for r in range(k):out[d].add(marker(reorder(A,r)))
                    for u,v,_ in edges:out[d].add(marker(mark_edge(A,u,v)))
    print('marked cyclic-block kernels:',[(d,len(U.items)) for d,U in sorted(out.items())],'unmarked nontriangle',count,flush=True)
    return [(d,unmarker(A)) for d,U in sorted(out.items()) for A in U.items]


def bouquet(arr):
    k=1+sum(len(A)-1 for A in arr);B=[[0]*k for _ in range(k)];idx=1
    for A in arr:
        p=[0]+list(range(idx,idx+len(A)-1));idx+=len(A)-1
        for i in range(len(A)):
            for j in range(len(A)):B[p[i]][p[j]]+=A[i][j]
    return tuple(map(tuple,B))


def marked_bouquets(d,blocks):
    arr=[];out=Unique()
    def go(left,i):
        if left==0:
            A=bouquet(arr);out.add(marker(A));return
        for j in range(i,len(blocks)):
            cost,A=blocks[j]
            if cost>left:break
            arr.append(A);go(left-cost,j);arr.pop()
    go(d,0)
    return [unmarker(A) for A in out.items]


def greedy(d):
    W=0;n=1;ks=[]
    while d:
        k=(math.isqrt(8*d+1)-1)//2
        W+=(1<<k)-1;n+=k+1;ks.append(k);d-=k*(k+1)//2
    return W,n,ks


def graph_code(k,E,p):
    g=expand(k,E);m=len(g)
    g.add_edges_from((0,m+i) for i in range(p))
    return nx.to_graph6_bytes(g,header=False).decode().strip()


def dedup(codes):
    out=[]
    for code in codes:
        g=nx.from_graph6_bytes(code.encode())
        if not any(nx.is_isomorphic(g,nx.from_graph6_bytes(z.encode())) for z in out):out.append(code)
    return out


def check_max(d,blocks):
    W,n0,ks=greedy(d);marked=marked_bouquets(d,blocks)
    small={};equal=[];violations=[];stats=collections.Counter();max_core=0
    def record(n,N,k,E,p):
        if n not in small or N>small[n][0]:small[n]=(N,[graph_code(k,E,p)])
        elif N==small[n][0]:
            code=graph_code(k,E,p)
            if not any(nx.is_isomorphic(nx.from_graph6_bytes(code.encode()),nx.from_graph6_bytes(z.encode())) for z in small[n][1]):small[n][1].append(code)
    for A in marked:
        k=len(A);base=base_edges(A)
        def go(E,last,m):
            nonlocal max_core
            stats['states']+=1;max_core=max(max_core,m)
            N,h=polynomial(k,E,0);u=N-h;delta=(1<<(m-1))-h
            assert delta>=0
            for n in range(m,n0):record(n,(h<<(n-m))+u+n-m,k,E,n-m)
            p0=max(0,n0-m)
            gap=(delta<<p0)+m-1+W-u
            if delta==0:
                stats['universal']+=1
                assert gap>=0
                if gap==0:stats['greedy universal core']+=1
            elif gap<=0:
                p=p0
                while (delta<<p)+m-1+W-u<=0:
                    dif=(delta<<p)+m-1+W-u
                    code=graph_code(k,E,p)
                    if dif<0:violations.append((m+p,-dif,code))
                    else:equal.append((m+p,code))
                    p+=1
            if delta>=u+1 and m>=n0:
                stats['pruned']+=1;return
            assert m<8*d+21,('unpruned past isolation bound',d,m)
            for j in range(last,len(E)):
                go(modify(E,[j]),j,m+1)
        go(base,0,k+sum(t for _,_,t in base))
    eq=collections.defaultdict(list)
    for n,code in equal: eq[n].append(code)
    print('d',d,'greedy',W,'first feasible',n0,'stars',ks,'marked kernels',len(marked),'max core visited',max_core,'stats',dict(stats),flush=True)
    by=collections.defaultdict(list)
    for n,gap,code in violations:by[n].append((gap,code))
    for n,(N,codes) in sorted(small.items()):print('SMALL',n,N,codes,flush=True)
    for n,vals in sorted(by.items()):
        mx=max(g for g,c in vals);N=2**(n-1)+n-1+W+mx
        print('EXCEEDS',n,N,'gap',mx,dedup([c for g,c in vals if g==mx]),flush=True)
    for n,codes in sorted(eq.items()):
        if n in by:continue
        out=[]
        for c in dedup(codes):
            g=nx.from_graph6_bytes(c.encode())
            if max(dict(g.degree()).values())<len(g)-1:out.append(c)
        if out:print('EXTRA TIE',n,2**(n-1)+n-1+W,out,flush=True)
    return small,eq,violations


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--D',type=int,default=14);a=ap.parse_args();start=time.monotonic()
    assert a.D<1000, 'marker sentinel requires D<1000'
    bs=marked_blocks(a.D)
    for d in range(2,a.D+1):check_max(d,bs)
    print('PASS elapsed',time.monotonic()-start,flush=True)


if __name__=='__main__':main()
