#!/usr/bin/env python3
"""Exact GF(2) diagnostics for the A4 square-incidence theorem.
No external libraries. Every rank is computed by XOR elimination.
The analytic theorem, not this finite run, proves all graph orders.
"""
from itertools import combinations
from math import comb
from random import Random
import argparse


def rank(vectors):
    pivots = {}
    for x in vectors:
        while x:
            h = x.bit_length() - 1
            if h in pivots:
                x ^= pivots[h]
            else:
                pivots[h] = x
                break
    return len(pivots)


def pairs(n):
    return list(combinations(range(n), 2))


def graph_from_mask(n, mask):
    return {e for i, e in enumerate(pairs(n)) if mask >> i & 1}


def components(n, edges):
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    groups = []
    remaining = set(range(n))
    while remaining:
        s = remaining.pop()
        stack = [s]
        group = [s]
        while stack:
            u = stack.pop()
            for v in adj[u] & remaining:
                remaining.remove(v)
                stack.append(v)
                group.append(v)
        groups.append(group)
    return adj, groups


def statistics(n, edges):
    E = pairs(n)
    ix = {e:i for i,e in enumerate(E)}
    T = list(combinations(range(n),3))
    Q = list(combinations(range(n),4))
    Ti = {t:i for i,t in enumerate(T)}
    Qi = {q:i for i,q in enumerate(Q)}
    triangles = {t for t in T if all(e in edges for e in combinations(t,2))}
    bearing = {q for q in Q if any(t in triangles for t in combinations(q,3))}
    complete = {q for q in Q if all(t in triangles for t in combinations(q,3))}
    cols = [sum(1<<Ti[t] for t in combinations(q,3) if t not in triangles)
            for q in bearing]
    actual = len(cols) - rank(cols)
    bs = [sum(1<<ix[e] for e in combinations(t,2)) for t in triangles]
    br = rank(bs)
    z2 = len(triangles)-br
    adj, groups = components(n,edges)
    beta1 = len(edges)-n+len(groups)-br
    # Compute rank Phi in C1(G)^V / B^V; this is precisely its rank in H1^V.
    base = [x << (v*len(E)) for v in range(n) for x in bs]
    phi, local, diamonds = [], 0, 0
    for u,v in E:
        if (u,v) in edges:
            continue
        c = sorted(adj[u] & adj[v])
        diamonds += sum(e in edges for e in combinations(c,2))
        if not c:
            continue
        local += len(c)-1
        for w in c[1:]:
            cycle = sum(1<<ix[tuple(sorted(e))]
                        for e in [(u,c[0]),(v,c[0]),(u,w),(v,w)])
            phi.append((cycle << (u*len(E))) ^ (cycle << (v*len(E))))
    rp = rank(base + phi)-n*br
    predicted = n*z2-diamonds-3*len(complete)+local-rp
    assert predicted == actual, (n, edges, actual, predicted)
    assert len(bearing)==(n-3)*len(triangles)-diamonds-3*len(complete)
    # Independent exploratory test of the false elementary-generator claim.
    basis = [1<<Qi[q] for q in complete]
    for s in combinations(range(n),5):
        if all(q in bearing for q in combinations(s,4)):
            basis.append(sum(1<<Qi[q] for q in combinations(s,4)))
    return dict(b4=actual, z2=z2, beta1=beta1, rank_phi=rp,
                triangles=len(triangles), k4=len(complete), diamonds=diamonds,
                bearing=len(bearing), local=local, unspanned=actual-rank(basis))


def join(n, E, m, F):
    return E | {(u+n,v+n) for u,v in F} | {(u,v+n) for u in range(n) for v in range(m)}


def join_phi(n,E,m,F):
    A=components(n,E)[1]
    B=components(m,F)[1]
    return ((len(B)-1)*sum(len(a)+len(b)-1 for a,b in combinations(A,2))
           +(len(A)-1)*sum(len(a)+len(b)-1 for a,b in combinations(B,2)))


def multipartite(sizes):
    labels=[i for i,a in enumerate(sizes) for _ in range(a)]
    return {(u,v) for u,v in pairs(len(labels)) if labels[u]!=labels[v]}


def clique_cycle_rank(n,E,k):
    # Nullity of kth-dimensional simplicial boundary, basis (k+1)-cliques.
    prev=list(combinations(range(n),k))
    ix={s:i for i,s in enumerate(prev)}
    cliques=[s for s in combinations(range(n),k+1)
             if all(e in E for e in combinations(s,2))]
    return len(cliques)-rank(sum(1<<ix[t] for t in combinations(s,k)) for s in cliques)


def tree_from_prufer(seq):
    n=len(seq)+2
    deg=[1]*n
    for v in seq:deg[v]+=1
    E=set()
    for v in seq:
        u=next(i for i,d in enumerate(deg) if d==1)
        E.add(tuple(sorted((u,v))))
        deg[u]-=1;deg[v]-=1
    E.add(tuple(i for i,d in enumerate(deg) if d==1))
    return E


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-n',type=int,default=6)
    ap.add_argument('--random',type=int,default=1200)
    args=ap.parse_args()
    total=0
    for n in range(1,args.max_n+1):
        count=1<<comb(n,2)
        fail=sum(statistics(n,graph_from_mask(n,mask))['unspanned']>0
                 for mask in range(count))
        total+=count
        print('all graphs',n,count,'elementary span failures',fail,flush=True)
    rng=Random(361204)
    for k in range(args.random):
        n=rng.randrange(7,13)
        statistics(n,graph_from_mask(n,rng.randrange(1<<comb(n,2))))
    print('general',total,args.random,'PASS',flush=True)
    count=0
    for n in range(1,5):
        for m in range(1,5):
            for i in range(1<<comb(n,2)):
                E=graph_from_mask(n,i)
                for j in range(1<<comb(m,2)):
                    F=graph_from_mask(m,j)
                    s=statistics(n+m,join(n,E,m,F))
                    assert s['rank_phi']==join_phi(n,E,m,F)
                    count+=1
    for _ in range(300):
        n,m=rng.randrange(1,8),rng.randrange(1,8)
        E=graph_from_mask(n,rng.randrange(1<<comb(n,2)))
        F=graph_from_mask(m,rng.randrange(1<<comb(m,2)))
        s=statistics(n+m,join(n,E,m,F))
        assert s['rank_phi']==join_phi(n,E,m,F)
        count+=1
    print('join',count,'PASS',flush=True)
    count=0
    from itertools import product
    for a,b,c in product(range(1,5),repeat=3):
        n=a+b+c
        s=statistics(n,multipartite((a,b,c)))
        assert 2*s['b4']==n*(a-1)*(b-1)*(c-1)
        count+=1
    for n in range(2,7):
        for seq in product(range(n),repeat=n-2):
            E=tree_from_prufer(seq)
            adj,_=components(n,E)
            expect=comb(n-1,2)-sum(comb(len(a),2) for a in adj)
            for p in (1,2,3):
                assert statistics(n+p,join(n,E,p,set()))['b4']==(p-1)*expect
                count+=1
    print('multipartite and tree suspensions',count,'PASS',flush=True)
    # Signed A6 corrections and the smallest elementary-span obstruction.
    for k in range(1,7):
        for r,sign in ((4,1),(5,-1)):
            sizes=[2]*(r-1)+[k+1]
            n=sum(sizes);E=multipartite(sizes)
            k5=sum(all(e in E for e in combinations(q,2)) for q in combinations(range(n),5))
            assert clique_cycle_rank(n,E,3)-k5==sign*k
    s=statistics(6,multipartite((2,2,2)))
    assert s['b4']==s['unspanned']==3
    print('A6 signed correction and octahedral obstruction PASS',flush=True)

if __name__=='__main__':main()
