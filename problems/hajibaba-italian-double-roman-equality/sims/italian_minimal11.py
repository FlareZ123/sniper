#!/usr/bin/env python3
"""Regenerate and check the minimal equality-tree grammar and exact counts."""
from italian_compact11 import IDENT,combine,node,accepting,enumerate_states
from collections import deque
from math import comb,factorial
from pathlib import Path
import string,re

def partition(outputs,trans):
    def canon(xs):
        d={};return [d.setdefault(x,len(d)) for x in xs]
    cls=canon(outputs);rounds=[len(set(cls))]
    while True:
        new=canon((cls[i],tuple(cls[j] for j in row)) for i,row in enumerate(trans))
        if new==cls:return cls,rounds
        cls=new;rounds.append(len(set(cls)))

def close_forest(alphabet):
    M={IDENT};queue=deque([IDENT]);overflow=False
    while queue:
        x=queue.popleft()
        for y in alphabet:
            if x[2]+y[2]>6:overflow=True;continue
            z=combine(x,y)
            if z not in M:M.add(z);queue.append(z)
    return sorted(M)+([None] if overflow else [])

def minimized():
    S0,M0=enumerate_states();S=sorted(S0)+[None];M=sorted(M0)+[None]
    ind={x:i for i,x in enumerate(S)};dead=ind[None]
    def prod(x,y):
        if x is None or y is None or x[2]+y[2]>6:return None
        return combine(x,y)
    def root(x):return None if x is None else node(x)
    transitions=[[ind[root(prod(x,y))] for y in M] for x in S]
    cls,rounds=partition([accepting(x) for x in S],transitions)
    D=cls[dead]
    reps={k:next(x for i,x in enumerate(S) if cls[i]==k) for k in set(cls) if k!=D}
    order=sorted(reps,key=reps.get);R=[None]+[reps[k] for k in order]
    newid={D:0,**{k:i+1 for i,k in enumerate(order)}};cl=[newid[k] for k in cls]
    for i,x in enumerate(S):
        j=ind[R[cl[i]]]
        assert all(cl[a]==cl[b] for a,b in zip(transitions[i],transitions[j]))
    N=close_forest(R[1:]);ni={x:i for i,x in enumerate(N)}
    if None not in ni:N.append(None);ni[None]=len(N)-1
    HT=[[ni[prod(x,y)] for y in R] for x in N]
    outs=[cl[ind[root(x)]] for x in N]
    hc,hrounds=partition(outs,HT)
    H=len(set(hc));hrep=[next(i for i,k in enumerate(hc) if k==j) for j in range(H)]
    step=[[hc[j] for j in HT[i]] for i in hrep];out=[outs[i] for i in hrep];start=hc[ni[IDENT]]
    for i,k in enumerate(hc):
        assert outs[i]==out[k] and [hc[j] for j in HT[i]]==step[k]
    for i in range(H):
        for a in range(len(R)):
            for b in range(a):assert step[step[i][a]][b]==step[step[i][b]][a]
    accept=[i for i,x in enumerate(R) if accepting(x)]
    assert (len(S),len(M),rounds,len(R)-1,len(accept),cl.count(0))==(324,1731,[2,34],33,15,264)
    assert (len(N),hrounds,H,start)==(504,[34,51],51,34)
    print('minimal vertical 34 (33 live,15 accepting); horizontal 51; exact stable partitions PASS')
    return {'vertical_states':len(R),'accept':accept,'horizontal_states':H,'start':start,'output':out,'step':step}

def tree_type(D,G,v,p=-1):
    h=D['start']
    for w in G[v]:
        if w!=p:h=D['step'][h][tree_type(D,G,w,v)]
    return D['output'][h]

def counts(N,D):
    H=D['horizontal_states'];V=D['vertical_states'];step=D['step'];out=D['output']
    R=[[0]*V for _ in range(N+1)];F=[[0]*H for _ in range(N+1)];F[0][D['start']]=1
    E=[0]*(N+1)
    for n in range(1,N+1):
        for h,x in enumerate(F[n-1]):
            if out[h]:R[n][out[h]]+=n*x
        t=sum(R[n][i] for i in D['accept']);assert t%n==0;E[n]=t//n
        for k in range(1,n+1):
            choose=comb(n-1,k-1)
            for i,y in enumerate(R[k]):
                if not y:continue
                for h,x in enumerate(F[n-k]):
                    if x:F[n][step[h][i]]+=choose*x*y
    return E

def check_manuscript(D):
    alpha=string.digits+string.ascii_uppercase+string.ascii_lowercase
    text=(Path(__file__).parent.parent/'im-results'/'minimal-grammar-agent11.md').read_text()
    out=re.search(r'^    output ([0-9A-Za-z]+)$',text,re.M).group(1)
    rows=re.findall(r'^    +(\d+)  ([0-9A-Za-z]{34})$',text,re.M)
    assert out==''.join(alpha[i] for i in D['output'])
    assert len(rows)==51
    for j,(i,row) in enumerate(rows):
        assert int(i)==j and row==''.join(alpha[x] for x in D['step'][j])
    print('published lookup table exact match PASS')

def check_seeds(D):
    u=[D['output'][D['step'][D['start']][i]] for i in range(34)]
    cycle=[13,23,4,33,5,29]
    assert all(u[i]==j for i,j in zip(cycle,cycle[1:]+cycle[:1]))
    data=[(1,0,[],13),(5,2,[(0,3),(1,0),(1,2),(3,4)],5),
      (7,3,[(0,4),(1,0),(1,2),(2,3),(4,5),(5,6)],13),
      (9,3,[(0,6),(1,0),(1,2),(1,4),(2,3),(4,5),(6,7),(7,8)],13),
      (10,3,[(0,6),(0,8),(1,0),(1,2),(1,4),(2,3),(4,5),(6,7),(8,9)],5),
      (12,0,[(0,8),(1,0),(1,2),(1,7),(2,3),(2,5),(3,4),(5,6),(8,9),(9,10),(10,11)],5),
      (14,2,[(0,8),(0,13),(1,0),(1,2),(1,7),(2,3),(3,4),(4,5),(5,6),(8,9),(9,10),(10,11),(11,12)],5)]
    import networkx as nx
    for n,v,e,t in data:
        G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(e)
        assert nx.is_tree(G) and tree_type(D,G,v)==t and t in D['accept']
    print('all residue seeds and unary cycle PASS')

if __name__=='__main__':
    import networkx as nx
    D=minimized();check_manuscript(D);check_seeds(D);E=counts(60,D)
    assert E[1:21]==[1,0,0,0,60,0,3360,0,196560,453600,51891840,878169600,18170792640,497037340800,5968339977600,234887375923200,3924920788588800,237520283820019200,4967093809809331200,261114546831570432000]
    for n in range(1,14):
        A=0
        for G in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            if tree_type(D,G,0) not in D['accept']:continue
            aut=sum(1 for _ in nx.algorithms.isomorphism.GraphMatcher(G,G).isomorphisms_iter())
            A+=factorial(n)//aut
        assert A==E[n],(n,A,E[n])
    assert E[60]==7621322098325827035224170541932334700874625295052031686429003315993359720095231351193600000000
    print('exact labelled counts through 60; all unlabelled tree classes through 13 cross-check PASS')
