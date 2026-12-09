"""Diagnostics for the degree-ratio and heavy-vertex extension lemmas.
Requires networkx. The mathematical existence proof is independent of tests.
"""
from random import Random
from itertools import product
import networkx as nx

def choose_factor(J,W,B,endpoints):
    def flow(cost=None):
        g=nx.DiGraph(); g.add_node('s',demand=-3*len(J));g.add_node('t',demand=3*len(J))
        for j in J:
            g.add_edge('s',j,capacity=3,weight=0)
            for w in sorted(B[j]):g.add_edge(j,w,capacity=1,weight=(cost or {}).get((j,w),0))
        for w in W:g.add_edge(w,'t',capacity=2,weight=0)
        f=nx.min_cost_flow(g)
        return {j:{w for w in B[j] if f[j][w]} for j in J}
    H=flow(); x,y=endpoints
    def twin(H):
        X={j for j in J if x in H[j]}; Y={j for j in J if y in H[j]}
        return len(X)==2 and X==Y
    if x in W and y in W and twin(H):
        for j in J:
            if x not in B[j]:continue
            H1=flow({(j,x):-1,(j,y):1})
            if not twin(H1):return H1
        for j in J:
            if y not in B[j]:continue
            H1=flow({(j,y):-1,(j,x):1})
            if not twin(H1):return H1
        raise AssertionError('no nontwin factor')
    return H

def prepare(J,W,H,endpoints):
    H0={j:set(H[j]) for j in J}; H={j:set(H[j]) for j in J}
    W=set(W); P=[x for x in endpoints if x in W]; A=[x for x in endpoints if x in H]
    N={w:[j for j in J if w in H[j]] for w in P}
    need=[w for w in P if len(N[w])==2]
    assignments=next(a for a in product(*(N[w] for w in need))
        if len(set(a))==len(a) and (len(a)<2 or H[a[0]]-{need[0]}!=H[a[1]]-{need[1]}))
    bad=set(assignments)
    for w,j in zip(need,assignments):H[j].remove(w)
    dummy={j:('dummy',j) for j in A}
    for j in A:
        if j not in bad:H[j].remove(min(H[j]))
        H[j].add(dummy[j]);bad.discard(j)
    Q=nx.Graph();Q.add_nodes_from(W)
    for j in J:
        for a,b in product(H0[j],repeat=2):
            if a!=b:Q.add_edge(a,b)
    R=set(P)
    for j in bad|set(A):R|=H0[j]
    forbidden=R|{w for v in R for w in Q[v]}
    return H,bad,dummy,Q,forbidden

def extend(J,W,H,endpoints,D,B,rng):
    H,bad,dummy,Q,forbidden=prepare(J,W,H,endpoints)
    available=set(W)-forbidden; targets={}
    for j in D:
        targets[j]=[]
        for _ in range(3):
            cand=sorted(available&set(B[j]))
            if not cand:return False
            w=rng.choice(cand);targets[j].append(w)
            available-=set(nx.single_source_shortest_path_length(Q,w,cutoff=2))
    allJ=list(J)+list(D); newbad=set(bad)
    for j in D:
        H[j]=set()
        for w in targets[j][:2 if j in endpoints else 3]:
            hits=[i for i in J if w in H[i]]
            assert len(hits)<=2
            if len(hits)==2:
                i=hits[0];assert len(H[i])==3 and i not in dummy
                H[i].remove(w);newbad.add(i)
            H[j].add(w)
        if j in endpoints:dummy[j]=('dummy',j);H[j].add(dummy[j])
    E=[dummy.get(x,x) for x in endpoints]; WW=list(W)+list(dummy.values())
    for j in newbad-bad:
        assert not H[j]&set(E)
        assert all(not H[j]&H[i] for i in newbad-{j})
    assert all(len(H[j])==(2 if j in newbad else 3) for j in allJ)
    assert all(sum(w in H[j] for j in allJ)<= (1 if w in E else 2) for w in WW)
    selected={}
    for j in allJ:
        must={dummy[j]} if j in dummy else set()
        selected[j]=must|set(sorted(H[j]-must,key=str)[:2-len(must)])
    def graph():
        g=nx.Graph();g.add_nodes_from(WW+allJ)
        g.add_edges_from((j,w) for j in allJ for w in selected[j]);return g
    def switch(j):
        assert j not in newbad
        old=next(w for w in selected[j] if dummy.get(j)!=w)
        new=next(iter(H[j]-selected[j]));selected[j].remove(old);selected[j].add(new)
    while True:
        g=graph();C=next((c for c in nx.connected_components(g) if all(g.degree(v)==2 for v in c)),None)
        if C is None:break
        switch(next(j for j in allJ if j in C and j not in newbad))
    g=graph()
    if nx.has_path(g,*E):switch(next(j for j in nx.node_connected_component(g,E[0]) if j in H and j not in newbad))
    g=graph();assert not nx.has_path(g,*E)
    assert all(g.degree(j)==2 for j in allJ)
    assert all(g.degree(w)<= (1 if w in E else 2) for w in WW)
    assert nx.is_forest(g)
    assert all(g.has_edge(j,w) for j,w in dummy.items())
    return True

def regular_diagnostics(rng):
    tests=0
    for t in range(1,11):
        J=list(range(4*t)); W=list(range(1000,1000+6*t)); B={j:set(W[6*(j//4):6*(j//4+1)]) for j in J}
        for _ in range(100*t):
            a,b=rng.sample(J,2);x=rng.choice(sorted(B[a]));y=rng.choice(sorted(B[b]))
            if x not in B[b] and y not in B[a]:B[a].remove(x);B[b].remove(y);B[a].add(y);B[b].add(x)
        for _ in range(50):
            ends=rng.sample(J+W,2);H=choose_factor(J,W,B,ends)
            assert extend(J,W,H,ends,[],{},rng);tests+=1
    return tests

def heavy_diagnostics(rng):
    tests=0
    for n in range(20,101,5):
        for _ in range(50):
            J=list(range(n));W=list(range(1000,1000+2*n+40));D=list(range(2000,2000+rng.randint(1,3)))
            caps={w:2 for w in W};H={}
            for j in J:
                H[j]=set(rng.sample([w for w in W if caps[w]],3))
                for w in H[j]:caps[w]-=1
            ends=rng.sample(J+W+D,2)
            if all(x in W for x in ends):
                a,b=({j for j in J if w in H[j]} for w in ends)
                if len(a)==2 and a==b:continue
            B={j:set(W) for j in D}
            if extend(J,W,H,ends,D,B,rng):tests+=1
    return tests

if __name__=='__main__':
    rng=Random(20261202)
    a=regular_diagnostics(rng);b=heavy_diagnostics(rng)
    assert (5*(2070-1)+2)==10347
    assert 10346+(4*10346+32)//6==17248
    assert 3*612<2000
    print('regular endpoint factors:',a,'PASS; heavy insertion factors:',b,'PASS')
