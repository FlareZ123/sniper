#!/usr/bin/env python3
"""Exact diagnostics for quotient-seed weighted extension. No external dependencies."""
from collections import Counter
from random import Random
from math import comb


def groups(weights, l):
    n = len(weights)
    q, r = divmod(n, l)
    assert q >= 1
    order = sorted(range(n), key=weights.__getitem__)
    ans = [order[s:q*l:l] for s in range(l)]
    for i, j in enumerate(order[q*l:]):
        ans[l-r+i].append(j)
    return ans


def test_groups():
    rng = Random(4033)
    tested = 0
    for n in range(2, 101):
        for trial in range(15):
            w = rng.sample(range(1, 20000), n)
            T, M = sum(w), max(w)
            for l in {1, n, rng.randrange(1, n+1), max(1, T//(4*M))}:
                g = groups(w, l)
                assert sorted(i for a in g for i in a) == list(range(n))
                sums = [sum(w[i] for i in a) for a in g]
                assert all(x < y for x, y in zip(sums, sums[1:]))
                assert max(sums)-min(sums) <= 2*M
                if T >= 8*M and l == T//(4*M):
                    assert min(sums) > M and max(sums) <= 10*M
                tested += 1
    return tested


class Graph:
    def __init__(self, directed):
        self.directed = directed
        self.colors = []
        self.adj = {}
    def vertex(self, color):
        i = len(self.colors); self.colors.append(color); return i
    def edge(self, u, v, color):
        assert u != v and (u,v) not in self.adj and (v,u) not in self.adj
        self.adj[u,v] = color
        if not self.directed:
            self.adj[v,u] = color


def embeddings(F, G):
    n = len(F.colors)
    candidates = [[u for u,c in enumerate(G.colors) if c == F.colors[v]] for v in range(n)]
    order = sorted(range(n), key=lambda v: (len(candidates[v]), -sum(v in e for e in F.adj)))
    m = {}; used = set()
    def rec(k):
        if k == n:
            yield tuple(m[i] for i in range(n)); return
        v = order[k]
        for u in candidates[v]:
            if u in used: continue
            if any(((v,w) in F.adj and G.adj.get((u,z)) != F.adj[v,w]) or
                   ((w,v) in F.adj and G.adj.get((z,u)) != F.adj[w,v]) for w,z in m.items()):
                continue
            m[v] = u; used.add(u)
            yield from rec(k+1)
            used.remove(u); del m[v]
    yield from rec(0)


def literal_counts(F, G):
    aut = sum(1 for _ in embeddings(F,F))
    assert aut > 0
    counts = Counter(); total = 0
    for emb in embeddings(F,G):
        counts.update(emb); total += 1
    assert total % aut == 0 and all(c % aut == 0 for c in counts.values())
    return total//aut, [counts[i]//aut for i in range(len(G.colors))]


def case(rng, directed, singleton, cross):
    F = Graph(directed); root = F.vertex(0)
    leaves = [F.vertex(1) for _ in range(3)]
    for x in leaves: F.edge(root,x,5)
    if singleton:
        anchor = F.vertex(2); F.edge(root,anchor,6)
    else: anchor = root
    S = Graph(directed); S.colors = F.colors.copy(); S.adj = F.adj.copy()
    G = Graph(directed)
    R = [G.vertex(0) for _ in range(4)]
    L = [G.vertex(1) for _ in range(6)]
    A = [G.vertex(2) for _ in range(3)] if singleton else R
    for i,c in enumerate(R):
        for x in rng.sample(L,3+i): G.edge(c,x,5)
        if singleton:
            for x in rng.sample(A,1+(i%3)): G.edge(c,x,6)
    assert all(any(v in e for e in G.adj) for v in L+A)
    T,w = literal_counts(S,G)
    U = [F.vertex(3) for _ in range(2)]
    V = [F.vertex(4) for _ in range(2)]
    for i in range(2):
        F.edge(anchor,U[i],7); F.edge(U[i],V[i],8)
    if cross:
        F.edge(U[0],U[1],9)
        for v in V: F.edge(root,v,10)
        F.edge(V[0],V[1],11)
    classes = {root:R,anchor:A}; parents = {U[0]:anchor,U[1]:anchor,V[0]:U[0],V[1]:U[1]}
    for v in U+V:
        p = parents[v]; prev = classes[p]
        N = rng.randrange(1, len(prev)+1)
        cls = [G.vertex(F.colors[v]) for _ in range(N)]
        classes[v] = cls
        assignment = list(range(N))+[rng.randrange(N) for _ in range(len(prev)-N)]
        rng.shuffle(assignment)
        new = [0]*N
        for x,j in zip(prev,assignment):
            G.edge(x,cls[j],F.adj[p,v]); new[j] += w[x]
        for u,uc in classes.items():
            if u in (p,v): continue
            if (u,v) in F.adj:
                for x in uc:
                    for y in cls: G.edge(x,y,F.adj[u,v])
            elif (v,u) in F.adj:
                for x in uc:
                    for y in cls: G.edge(y,x,F.adj[v,u])
        w += new
    T2,w2 = literal_counts(F,G)
    assert T==T2 and w==w2, (directed,singleton,cross,T,T2,w,w2)
    return T,len(G.colors)


def test_literal():
    rng = Random(20261205); tested=total=vertices=0
    for directed in (False,True):
        for singleton in (False,True):
            for cross in (False,True):
                for _ in range(10):
                    t,n=case(rng,directed,singleton,cross)
                    tested+=1; total+=t; vertices+=n
    return tested,total,vertices


def star_weights(a,r=3):
    L=r+3; neighborhoods=[]
    for i in range(1,a+1):
        for j in range(1,i+1): neighborhoods.append([i-1]+[a+b-1 for b in range(1,a+1) if b!=j])
    for k in range(1,L+1):
        for j in range(k+1,a+1): neighborhoods.append([a+b-1 for b in range(k+1,a+1) if b!=j])
    for i in range(1,r+1): neighborhoods.append([b-1 for b in range(1,a+1) if b!=i]+list(range(a+1,2*a)))
    d=Counter(u for N in neighborhoods for u in N)
    c=[comb(d[u],r) for u in range(2*a)]
    leaf=[sum(comb(d[u]-1,r-1) for u in N) for N in neighborhoods]
    T=sum(c); allw=c+leaf
    assert min(allw)>0 and len(set(allw))==len(allw) and sum(leaf)==r*T
    return T,c,allw


def compressed_star(a,r=3):
    L=r+3
    b=a*(a+1)//2+sum(a-k for k in range(1,L+1))+r
    da=[i+r-1 if i<=r else i+r for i in range(1,a+1)]
    db=[b-(a-j+1+r*(j==1)+sum((a-k)*(j<=k)+(j>k) for k in range(1,L+1))) for j in range(1,a+1)]
    c=[comb(d,r) for d in da+db]
    A=[comb(d-1,r-1) for d in da]; B=[comb(d-1,r-1) for d in db]
    TA,TB=sum(A),sum(B)
    assert all(x<y for x,y in zip(A,A[1:])) and all(x<y for x,y in zip(B,B[1:]))
    max_leaf=max(TB-B[0]+A[-1],TB-B[0]-B[1],TB-B[0]+TA-A[0])
    return sum(c),c,max(max(c),max_leaf)


def test_weighted_star():
    results=[]
    for a in (60,120,240):
        T,c,w=star_weights(a)
        assert compressed_star(a)==(T,c,max(w))
    for a in (1500,3000,6000,12000):
        T,c,M=compressed_star(a)
        oldM=M; parents=[c,c]; new_classes=[]
        for stage in range(4):
            p=parents[stage] if stage<2 else new_classes[stage-2]
            l=T//(4*M)
            if l<2: break
            g=groups(p,l); new=[sum(p[i] for i in A) for A in g]
            assert min(new)>M and sum(new)==T and len(set(new))==len(new)
            M=max(new); new_classes.append(new)
        assert len(new_classes)==4
        results.append((a,T,[len(c) for c in new_classes],T//M, T//oldM))
    return results


if __name__=='__main__':
    print('weighted partitions:',test_groups())
    print('literal tests / copies / vertices:',test_literal())
    print('compressed star extension (a,T,new sizes,T//M):',test_weighted_star())
