#!/usr/bin/env python3
"""Diagnostic for beta=n-max fractional linear-forest LP.
Independent exhaustive forest inequalities and spanning-tree separation LP.
Requires numpy, scipy, networkx. Numerical diagnostic only, not a proof.
"""
import numpy as np
import networkx as nx
from scipy.optimize import linprog
from GraphicalChain20 import graph,profile

def rank_tree(n, edges, b):
    p=list(range(n+1)); deg=[0]*n
    def find(a):
        while p[a]!=a:
            p[a]=p[p[a]];a=p[a]
        return a
    ew=[(b[i]+b[j],i,j) for i,j in edges]+[(b[i],i,n) for i in range(n)]
    for w,i,j in sorted(ew,reverse=True):
        x,y=find(i),find(j)
        if x!=y:
            p[x]=y;deg[i]+=1
            if j<n:deg[j]+=1
    return tuple(2-d for d in deg)

def beta(n,edges):
    C=[tuple([1]*n)]
    for _ in range(500):
        A=np.array([[-d for d in c]+[1] for c in C])
        res=linprog([0]*n+[-1],A_ub=A,b_ub=np.zeros(len(A)),bounds=[(0,1)]*n+[(None,None)],method='highs')
        assert res.success
        b=res.x[:-1]; v=res.x[-1]
        c=rank_tree(n,edges,b);w=np.dot(c,b)
        if w>=v-1e-8:return v,b,len(C)
        assert c not in C,(b,v,w,c)
        C.append(c)
    raise Exception

def forest_lp(n,E):
    m=len(E)
    if m==0:return 0
    A=[];rhs=[]
    for i in range(n):A.append([int(i==u or i==v) for u,v in E]);rhs.append(2)
    for S in range(1,1<<n):
        if S.bit_count()<2:continue
        A.append([int((S>>u)&1 and (S>>v)&1) for u,v in E]);rhs.append(S.bit_count()-1)
    res=linprog([-1]*m,A_ub=np.asarray(A),b_ub=np.asarray(rhs),bounds=[(0,None)]*m,method='highs')
    assert res.success
    return -res.fun

def main():
    count=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n>7 or n==0:continue
        E=list(G.edges());v,_,_=beta(n,E);w=n-forest_lp(n,E)
        assert abs(v-w)<1e-7,(E,v,w)
        count+=1
    print('PASS',count,'independent LP comparisons')
    for t in (1,2):
        n,E=graph(t);v=n-forest_lp(n,E)
        assert abs(v-float(sum(profile(t)[0])))<1e-7
    print('PASS 2 gadget-chain LP comparisons')

if __name__=='__main__':main()
