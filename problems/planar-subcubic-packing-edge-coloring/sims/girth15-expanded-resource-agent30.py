#!/usr/bin/env python3
"""Exhaustive abstract cycle surgery + small planar rank charge checks."""
from itertools import product
from random import Random
import networkx as nx

# Vertex types: Z=(0,0), L=(1,0), R=(0,1), C=(1,1 same), D=(1,1 different).
T = {'Z':(0,0), 'L':(1,0), 'R':(0,1), 'C':(1,1), 'D':(1,1)}
CHOICES = {k:[(l,r) for l,r in product(range(a+1),range(b+1))
              if k!='C' or l+r<=1] for k,(a,b) in T.items()}

def check_cycle(types, reservations):
    n=len(types)
    # edge i joins right incidence at i to left at i+1
    count=[reservations[i][1]+reservations[(i+1)%n][0] for i in range(n)]
    if min(count)==0:
        return False
    for i,k in enumerate(types):
        if k!='C': continue
        l,r=reservations[i]
        if l and count[(i-1)%n]==1:
            return True
        if r and count[i]==1:
            return True
    for i in range(n):
        if count[i]==2 and types[i]==types[(i+1)%n]=='C':
            assert n>2
            return True
    raise AssertionError((types,reservations,count))

def main():
    patterns=states=0
    for n in range(2,7):
        for types in product(T,repeat=n):
            if types.count('D')>=types.count('C')+types.count('Z'):continue
            patterns+=1
            for a in product(*(CHOICES[t] for t in types)):
                states+=check_cycle(types,a)
    rng=Random(3013392); cases=0
    for h in (4,6,8):
        for _ in range(250):
            n=rng.randint(2,15)
            g=nx.Graph();g.add_nodes_from(range(n))
            candidates=list(nx.complete_graph(n).edges());rng.shuffle(candidates)
            # Insert only if no cycle shorter than h and planarity persists.
            for u,v in candidates:
                if nx.has_path(g,u,v) and nx.shortest_path_length(g,u,v)<h-1:continue
                g.add_edge(u,v)
                if not nx.check_planarity(g)[0]:g.remove_edge(u,v)
            active={v for v in g if rng.randrange(2)}
            q=nx.Graph();q.add_nodes_from(g);single=0;double=0;ports=0
            for u,v in g.edges():
                k=int(u in active and rng.randrange(2))+int(v in active and rng.randrange(2))
                if k:q.add_edge(u,v);ports+=k;single+=k==1;double+=k==2
            beta=q.number_of_edges()-len(q)+nx.number_connected_components(q)
            assert ports==2*q.number_of_edges()-single
            assert (2*beta-single)*(h-2)<=4*len(active)
            cases+=1
    print(f'{patterns} type words, {states} covered-cycle reservation states, {cases} planar charge models PASS')
if __name__=='__main__':main()
