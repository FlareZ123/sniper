#!/usr/bin/env python3
"""Exact stability tests on one residual hypergraph; independent bitmask checks."""
from itertools import combinations
from random import Random
from pathlib import Path
import sys
import networkx as nx
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"dd2-certified-domination"/"sims"))
from dd2_residual_agent10 import residual, bits, brute, formula

def rel(g):
    return nx.convert_node_labels_to_integers(g, ordering='sorted')

def all_sets(S,R,U,W,a):
    X = R
    while True:
        if all((a[i] | (1 << i)) & X for i in bits(U)):
            marks = sum(1 << s for s in bits(W) if not (a[s] & R & ~X))
            yield X, marks, X.bit_count() + marks.bit_count()
        if not X:
            break
        X = (X - 1) & R

def criterion(g):
    n = len(g)
    if n <= 2:
        return [True]*n, [1]*n
    S,R,U,W,a = residual(g)
    L = ((1<<n)-1) ^ S ^ R
    feasible = list(all_sets(S,R,U,W,a))
    f0 = min(f for X,P,f in feasible)
    opt = [(X,P) for X,P,f in feasible if f==f0]
    crit,drop = [],[]
    for v in range(n):
        bv = 1 << v
        if S & bv:
            yes = bool(W & bv) and any(P & bv for X,P in opt)
            delta = 1 if yes else None
        elif R & bv:
            yes = bool(U & bv) and any(X & bv and not a[v] & X and
                     all(a[u] & (S | (X ^ bv)) for u in bits(a[v]))
                     for X,P in opt)
            delta = 1 if yes else None
        else:
            assert L & bv
            s = next(bits(a[v])); bs = 1<<s
            leaves = (a[s]&L).bit_count()
            if leaves >= 2:
                if leaves >= 3:
                    delta = 0
                elif n == 3:
                    delta = -1
                else:
                    delta = f0 - min(f + int(not(a[s]&R&~X)) for X,P,f in feasible)
            elif a[s].bit_count() >= 3:
                otherS = S ^ bs
                U0 = sum(1<<u for u in bits(R) if not a[u]&otherS)
                q = W & a[s]
                a_drop = max(f0-f+int(bool(P&bs)) for X,P,f in feasible)
                b_drop = max((1+f0-f+int(bool(P&bs))+(P&q).bit_count()
                      for X,P,f in feasible if a[s]&(otherS|X) and
                      all((a[u]|1<<u)&X for u in bits(U0))), default=-10**9)
                delta = max(a_drop,b_drop)
            else:
                t = next(bits(a[s] & ~bv)); bt = 1<<t
                if S & bt:
                    delta = 2+max(f0-f+int(bool(P&bt)) for X,P,f in feasible)
                else:
                    assert R&bt
                    delta = max(2+f0-f-int(not(a[t]&R&~X))
                                 for X,P,f in feasible if X&bt)
            yes = delta>0
        crit.append(yes);drop.append(delta)
    return crit,drop

def crit3_complement(g):
    n=len(g)
    if n==3 and g.number_of_edges()==1:
        return True
    if n<3:
        return False
    a=[sum(1<<j for j in g[i]) for i in range(n)]
    h=[((1<<n)-1)^a[i]^(1<<i) for i in range(n)]
    seen=0
    for x,y in combinations(range(n),2):
        z=h[x]&h[y]
        if not z:return False
        if not z&(z-1):seen|=z
    return seen==(1<<n)-1

def check(g, check_brute=True):
    n=len(g)
    gc = (brute(g) if check_brute else formula(g))[1]
    actual=[]
    for v in g:
        h=rel(g.subgraph(set(g)-{v}))
        k2=(brute(h) if check_brute else formula(h))[1]
        actual.append(gc-k2)
    pred=[None]*n; delta=[None]*n
    for c in nx.connected_components(g):
        sub=rel(g.subgraph(c)); cc,dd=criterion(sub)
        for i,v in enumerate(sorted(c)):
            pred[v]=cc[i];delta[v]=dd[i]
    assert all(pred[v]==(actual[v]>0) for v in g),(list(g.edges()),pred,actual)
    assert all(delta[v] is None or delta[v]==actual[v] for v in g),(list(g.edges()),delta,actual)
    assert crit3_complement(g)==(gc==3 and all(pred)),(list(g.edges()),gc,actual)
    return len(g),sum(d is not None for d in delta)

def alpha(g):
    n=len(g);a=[sum(1<<j for j in g[i]) for i in range(n)]
    return max(mask.bit_count() for mask in range(1<<n) if all(not (a[i]&mask) for i in bits(mask)))

def join(g,h):
    n=len(g);u=nx.disjoint_union(g,h);u.add_edges_from((i,j) for i in range(n) for j in range(n,len(u)))
    return u

def gadget_test():
    count=0
    atlas=[g for g in nx.graph_atlas_g() if 1<=len(g)<=4]
    for A in atlas:
        for B in atlas:
            aa,bb=alpha(A),alpha(B)
            J=join(nx.disjoint_union(A,nx.empty_graph(1)),nx.disjoint_union(B,nx.empty_graph(1)))
            p=len(A); w=[1+(i==p) for i in J]
            vals=[(sum(w[i] for i in bits(X)),bool(X>>p&1)) for X in range(1<<len(J))
                  if all(X>>i&1 or X>>j&1 for i,j in J.edges())]
            c=min(z for z,b in vals); forced=min(z for z,b in vals if b)
            assert (forced==c)==(bb>aa)
            assert (forced-c<2)==(bb>=aa)
            J=join(nx.disjoint_union(B,nx.path_graph(2)),nx.disjoint_union(A,nx.empty_graph(2)))
            J2=J.copy();J2.remove_edge(len(B),len(B)+1)
            assert (alpha(J2)>alpha(J))==(bb>aa)
            count+=1
    return count

if __name__=='__main__':
    n=verts=drops=0
    for g in nx.graph_atlas_g():
        v,d=check(g);n+=1;verts+=v;drops+=d
    rng=Random(319037)
    for _ in range(300):
        n0=rng.randrange(8,12); p=rng.choice([.08,.17,.25,.5,.75,.9])
        g=nx.gnp_random_graph(n0,p,seed=rng.randrange(2**32));v,d=check(g);n+=1;verts+=v;drops+=d
    print('stability and complement classification:',n,'graphs;',verts,'vertices;',drops,'exact drops')
    print('comparison core gadgets:',gadget_test())
