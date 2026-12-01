#!/usr/bin/env python3
"""Exact subset checks of rooted minimal-fort gluing and decorated cycles."""
from dataclasses import dataclass
from itertools import product
import networkx as nx

def data(G,root=None):
    G=nx.convert_node_labels_to_integers(G,ordering='default')
    n=len(G)
    N=[sum(1<<j for j in G[i]) for i in range(n)]
    order=sorted(range(1,1<<n),key=int.bit_count)
    forts=[]
    for S in order:
        if any(F&S==F for F in forts):continue
        if all((N[i]&S).bit_count()!=1 for i in range(n) if not S>>i&1):forts.append(S)
    if root is None:return len(forts)
    D=[]
    for S in order:
        if S>>root&1 or (N[root]&S).bit_count()!=1:continue
        if any(F&S==F for F in forts) or any(T&S==T for T in D):continue
        if all((N[i]&S).bit_count()!=1 for i in range(n) if i!=root and not S>>i&1):D.append(S)
    A=[F for F in forts if F>>root&1]
    E=[F for F in A if not any(T&F==T for T in D)]
    return Stats(n,len(A),len(forts)-len(A),len(D),len(E))

@dataclass(frozen=True)
class Stats:
    n:int
    a:int
    b:int
    d:int
    e:int
    @property
    def m(self):return self.a+self.b
    @property
    def c(self):return self.a-self.e

def join_count(x,y):
    return x.b+y.b+x.a*y.a-x.c*y.c+x.d*y.d

def bridge_count(x,y):
    return x.b+y.b+x.a*y.d+x.d*y.a+x.e*y.e

def one_sum(A,r,B,s):
    H=nx.disjoint_union(A,B)
    return nx.contracted_nodes(H,r,len(A)+s,self_loops=False)

def bridge(A,r,B,s):
    H=nx.disjoint_union(A,B);H.add_edge(r,len(A)+s);return H

def leaf_graph(G,arms):
    H=G.copy()
    for i,yes in enumerate(arms):
        if yes:H.add_edge(i,len(H))
    return H

def cycle_candidates(k,arms):
    candidates=[]
    for x in range(1,1<<k):
        f=x;valid=True
        for i in range(k):
            if x>>i&1:
                if arms[i]:f |= 1<<(k+i)
            elif ((x>>((i-1)%k))&1)+((x>>((i+1)%k))&1)==1:
                if not arms[i]:valid=False;break
                f |= 1<<(k+i)
        if valid:candidates.append(f)
    fs=[]
    for f in sorted(candidates,key=int.bit_count):
        if not any(g&f==g for g in fs):fs.append(f)
    return fs

def cyclic_pattern_count(k,arms):
    chosen=set()
    if k%2:
        for i in range(k):
            x=(1<<i)|(1<<((i+1)%k))
            for j in range(3,k,2):x |= 1<<((i+j)%k)
            chosen.add(x)
        assert len(chosen)==k
    else:
        for parity in range(2):chosen.add(sum(1<<i for i in range(parity,k,2)))
        for i in range(k):
            if not arms[i]:continue
            for j in range(k):
                d=(j-i)%k
                if not arms[j] or not d or d%2:continue
                chosen.add(sum(1<<((i+t)%k) for t in range(1,d,2)))
        for i in range(k):
            for j in range(i+1,k):
                d=j-i
                if d%2==0 or not 3<=d<=k-3:continue
                if arms[(i+1)%k] and arms[j]:continue
                if arms[(j+1)%k] and arms[i]:continue
                x=sum(1<<((i+t)%k) for t in range(1,d+1,2))
                x |= sum(1<<((j+t)%k) for t in range(1,k-d+1,2))
                chosen.add(x)
    fs=cycle_candidates(k,arms)
    masks={f&((1<<k)-1) for f in fs}
    assert chosen<=masks,(k,arms,chosen-masks)
    assert 3*len(chosen)>=k+sum(arms),(k,arms,len(chosen))
    return len(chosen),len(fs)

def main():
    atlas=[G for G in nx.graph_atlas_g() if len(G)>0]
    rooted=[]
    tested_roots=0
    for G in atlas:
        for r in G:
            x=data(G,r); H=G.copy();H.remove_node(r)
            assert data(H)<=x.b+x.d
            assert x.a or x.d
            tested_roots+=1
            if len(G)<=4:rooted.append((G,r,x))
    pairs=0
    for i,(A,r,x) in enumerate(rooted):
        for B,s,y in rooted[i:]:
            assert data(one_sum(A,r,B,s))==join_count(x,y),(A.edges(),r,B.edges(),s,x,y)
            assert data(bridge(A,r,B,s))==bridge_count(x,y),(A.edges(),r,B.edges(),s,x,y)
            pairs+=1
    cycle_n=0
    for k in range(3,11):
        for arms in product((False,True),repeat=k):
            w,m=cyclic_pattern_count(k,arms)
            if k<=6:assert m==data(leaf_graph(nx.cycle_graph(k),arms))
            cycle_n+=1
    print('atlas rooted instances:',tested_roots)
    print('rooted pair instances, each one-sum and bridge:',pairs)
    print('decorated cycles, canonical fort and witness checks:',cycle_n)
    print('PASS')

if __name__=='__main__':main()
