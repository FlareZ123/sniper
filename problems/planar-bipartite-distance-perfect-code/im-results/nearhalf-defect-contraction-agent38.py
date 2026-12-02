"""Finite exact contraction/inclusion-exclusion diagnostic, not FPT DP."""
from itertools import combinations
from collections import Counter
import importlib.util
from pathlib import Path
import networkx as nx
spec=importlib.util.spec_from_file_location('defect_cut',Path(__file__).with_name('nearhalf-defect-cut-agent38.py'))
dc=importlib.util.module_from_spec(spec);spec.loader.exec_module(dc)
p=dc.p

def count_contract(G,h,k,F,color,order):
    F={frozenset(e) for e in F}; q=3*h+1
    H=nx.Graph();H.add_nodes_from(G);H.add_edges_from(tuple(e) for e in F)
    comps=list(nx.connected_components(H));cid={v:j for j,C in enumerate(comps) for v in C}
    reps=[min(C) for C in comps];maps={};domains=[]
    for j,C in enumerate(comps):
        root=reps[j];dom=set();paths=list(nx.bfs_edges(H,root))
        for s in range(q):
            x={root:s}
            for u,v in paths:x[v]=p.perm(u,v,x[u],h,color,order)
            if all(x[v]==p.perm(u,v,x[u],h,color,order) for u,v in H.subgraph(C).edges()):
                dom.add(s)
                for v in C:maps[v,s]=x[v]
        if not dom:return 0
        domains.append(dom)
    unary=[{s:0 for s in D} for D in domains];rel={}
    for u,v in G.edges():
        if frozenset((u,v)) in F:continue
        i,j=cid[u],cid[v]
        if i>j:i,j,u,v=j,i,v,u
        if i==j:
            for s in list(domains[i]):
                x,y=maps[u,s],maps[v,s]
                pi=p.perm(u,v,x,h,color,order);si=p.perm(u,v,x,h,color,order,True)
                if y not in (pi,si):domains[i].remove(s)
                else:unary[i][s]+=int(y!=pi)
        else:
            R=rel.get((i,j),{(s,t):0 for s in domains[i] for t in domains[j]})
            R2={}
            for (s,t),c in R.items():
                if s not in domains[i] or t not in domains[j]:continue
                x,y=maps[u,s],maps[v,t]
                pi=p.perm(u,v,x,h,color,order);si=p.perm(u,v,x,h,color,order,True)
                if y in (pi,si):R2[s,t]=c+int(y!=pi)
            rel[i,j]=R2
    for i,D in enumerate(domains):domains[i]={s for s in D if unary[i][s]<=k}
    def go(D):
        if not all(D):return 0
        while True:
            change=False;lower=sum(min(unary[i][s] for s in d) for i,d in enumerate(D))
            for (i,j),R in rel.items():
                pairs=[(s,t,c) for (s,t),c in R.items() if s in D[i] and t in D[j] and c<=k]
                if not pairs:return 0
                lower+=min(c for s,t,c in pairs)
                a={s for s,t,c in pairs};b={t for s,t,c in pairs}
                if a!=D[i] or b!=D[j]:D[i]=a;D[j]=b;change=True
            if lower>k:return 0
            if not change:break
        if all(len(d)==1 for d in D):return 1
        i=min((i for i,d in enumerate(D) if len(d)>1),key=lambda i:len(D[i]))
        return sum(go(D[:i]+[{s}]+D[i+1:]) for s in D[i])
    return go(domains)

def partition_edges(G,n):
    faces,ef=dc.face_data(G)
    dual=nx.Graph();dual.add_nodes_from(range(len(faces)))
    dual.add_edges_from((ef[u,v],ef[v,u]) for u,v in G.edges())
    d=nx.single_source_shortest_path_length(dual,0)
    E=[[] for _ in range(n)]
    for u,v in G.edges():E[min(d[ef[u,v]],d[ef[v,u]])%n].append((u,v))
    return E

def count_ie(G,h,k):
    color,order=p.embedding_data(G);P=partition_edges(G,k+1);out=0
    for mask in range(1,1<<len(P)):
        F=[e for j,Q in enumerate(P) if mask>>j&1 for e in Q]
        out+=(-1)**(mask.bit_count()+1)*count_contract(G,h,k,F,color,order)
    return out

def direct(G,h):
    color,order=p.embedding_data(G);a=len(G)//(6*h+2);A=[v for v in G if not color[v]];C=Counter()
    for X in combinations(A,a):
        ht=nx.multi_source_dijkstra_path_length(G,X)
        if p.valid_height(G,ht,h,color):C[len(p.defects(G,p.encode(G,ht,h,color,order),h,color,order))]+=1
    return C

if __name__=='__main__':
    for G,h,k in [(p.sharp(2,1)[0],2,2),(p.sharp(3,1)[0],3,2),(p.sharp(2,2)[0],2,3),(dc.d4()[0],2,4),(p.switch(1)[0],2,6)]:
        C=direct(G,h);print('direct',len(G),h,C,flush=True)
        for b in sorted({0,min(2,k),k}):
            got=count_ie(G,h,b);exp=sum(v for d,v in C.items() if d<=b)
            assert got==exp,(len(G),h,b,got,exp)
            print('IE',b,got,flush=True)
