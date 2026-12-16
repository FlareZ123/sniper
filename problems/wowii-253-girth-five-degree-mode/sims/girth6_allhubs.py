#!/usr/bin/env python3
"""Generate every unlabeled girth>=6 hub graph (no isolated vertices).
Generate rooted tree codes recursively; unroot at all vertices; augment
connected trees by safe edges.  WL hash is only a bucket key; isomorphism
is checked explicitly.  Requires networkx.  Imports independent necessary
profile test from girth6_structure_stdlib.py.
"""
from collections import defaultdict
from itertools import product,combinations,combinations_with_replacement
import networkx as nx
from girth6_structure_stdlib import necessary,bits

def rooted(n,R):
    if n==1:return ['()']
    choices=sorted((m,c) for m in range(1,n) for c in R[m])
    def gen(rest,lo):
        if rest==0:yield '';return
        for i in range(lo,len(choices)):
            m,c=choices[i]
            if m>rest:break
            for tail in gen(rest-m,i):yield c+tail
    return ['('+s+')' for s in gen(n-1,0)]

def parse(code):
    A=[];stack=[]
    for c in code:
        if c=='(':
            i=len(A);A.append(0)
            if stack:
                j=stack[-1];A[i]|=1<<j;A[j]|=1<<i
            stack.append(i)
        else:stack.pop()
    return A

def treecode(A):
    def f(i,p):return '('+''.join(sorted(f(j,i) for j in bits(A[i]) if j!=p))+')'
    return min(f(i,-1) for i in range(len(A)))

def graph(A):
    G=nx.Graph();G.add_nodes_from(range(len(A)));G.add_edges_from((i,j) for i in range(len(A)) for j in bits(A[i]) if i<j);return G

def connected(n,R):
    T={treecode(parse(c)):parse(c) for c in R[n]}
    seen=defaultdict(list);level=[graph(A) for A in T.values()]
    all_g=level[:]
    while level:
        nxt=[]
        for G in level:
            dist=dict(nx.all_pairs_shortest_path_length(G,cutoff=4))
            for i,j in combinations(range(n),2):
                if j in dist[i]:continue
                H=G.copy();H.add_edge(i,j)
                key=(H.number_of_edges(),tuple(sorted(d for _,d in H.degree())),nx.weisfeiler_lehman_graph_hash(H))
                if any(nx.is_isomorphic(H,K) for K in seen[key]):continue
                seen[key].append(H);nxt.append(H)
        all_g+=nxt;level=nxt
    return [[sum(1<<j for j in G[i]) for i in range(n)] for G in all_g]

def parts(n,m):
    if n==0:yield ()
    for a in range(m,n+1):
        for p in parts(n-a,a):yield (a,)+p

def all_hubs(k,C):
    for p in parts(k,2):
        choices=[list(combinations_with_replacement(C[a],p.count(a))) for a in sorted(set(p))]
        for pick in product(*choices):
            A=[]
            for group in pick:
                for block in group:
                    o=len(A);A.extend(x<<o for x in block)
            yield A

if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 12
    R={};C={}
    for n in range(1,lim+1):
        R[n]=rooted(n,R)
        if n<2:continue
        C[n]=connected(n,R)
        gs=list(all_hubs(n,C));bad=[]
        for A in gs:
            yes,H=necessary(A)
            if not yes:bad.append((A,H))
        print(n,'rooted',len(R[n]),'connected',len(C[n]),'all',len(gs),'survivors',len(bad),flush=True)
        if bad:
            for a,h in bad[:3]:print(' ',a,h,flush=True)
