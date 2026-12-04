#!/usr/bin/env python3
"""Bitset shelling search; every returned order is independently checked by caller."""
from itertools import combinations
import random,time,networkx as nx,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"cochordal-cactus-vertex-decomposability"/"sims"))
from modular_connected_ideals_agent3 import graph,connected,bits,maskset,generators,lq,greedy_disconnected_elimination

class Sheller:
    def __init__(self,adj,r):
        self.n=len(adj); self.gs=generators(adj,r); self.m=len(self.gs); self.full=(1<<self.m)-1
        pos={a:i for i,a in enumerate(self.gs)}
        contain=[0]*self.n
        for i,b in enumerate(self.gs):
            for x in bits(b): contain[x]|=1<<i
        self.contain=contain
        self.groups=[]
        for i,b in enumerate(self.gs):
            g=[]
            for x in range(self.n):
                if b>>x&1: continue
                q=[pos[c] for y in bits(b) if (c:=(b^(1<<y))|(1<<x)) in pos]
                if q:g.append((sum(1<<h for h in q),contain[x]))
            self.groups.append(g)
    def appendable(self,i,S):
        S2=0
        for neighbors,cover in self.groups[i]:
            if neighbors&S:S2|=cover
        return not(S&~S2)
    def dfs(self,rng,maxstates=100000):
        failed=set();best=0;nodes=0
        def visit(S):
            nonlocal best,nodes
            if not S:return []
            if S in failed:return None
            nodes+=1
            if nodes>maxstates:raise RuntimeError('state limit')
            best=max(best,self.m-S.bit_count())
            valid=[i for i in bits(S) if self.appendable(i,S^(1<<i))]
            rng.shuffle(valid)
            for i in valid:
                res=visit(S^(1<<i))
                if res is not None:return res+[self.gs[i]]
            failed.add(S);return None
        try:return visit(self.full),nodes,best,True
        except RuntimeError:return None,nodes,best,False

def adj_from_nx(G):
    G=nx.convert_node_labels_to_integers(G,ordering='sorted')
    return graph(len(G),G.edges())
