"""Independent exact-rational checks of the sharp stationary gap theorem.
Dependency: NetworkX (3.6.1 tested); standard-library Fraction elimination.
No experimental result is used as a premise of the analytic proof.
"""
from fractions import Fraction as F
import networkx as nx


def solve(a, b):
    n = len(b)
    a = [[F(x) for x in row] + [F(y)] for row, y in zip(a, b)]
    for i in range(n):
        p = next(j for j in range(i, n) if a[j][i])
        a[i], a[p] = a[p], a[i]
        q = a[i][i]
        a[i] = [x / q for x in a[i]]
        for j in range(n):
            if i != j and a[j][i]:
                q = a[j][i]
                a[j] = [x - q*y for x, y in zip(a[j], a[i])]
    return [r[-1] for r in a]


def target_means(g, v):
    d = dict(g.degree())
    q = sum(d.values())
    S = [x for x in g if x != v]
    h = solve([[F(x == y) - (F(1, d[x]) if g.has_edge(x, y) else 0)
                for y in S] for x in S], [1]*len(S))
    srw = sum(F(d[x], q)*h[i] for i, x in enumerate(S))
    arcs = [(x, y) for x in S for y in g[x] if y != v]
    # z_(x,y) = additional hitting time given the traversed arc x->y.
    a = [[F(i == j) for j in range(len(arcs))] for i in range(len(arcs))]
    idx = {e:i for i,e in enumerate(arcs)}
    for i,(x,y) in enumerate(arcs):
        nbr = [w for w in g[y] if w != x] if d[y] > 1 else [x]
        for w in nbr:
            if w != v:
                a[i][idx[y,w]] -= F(1,len(nbr))
    z = solve(a,[1]*len(arcs))
    nbrw = F(q-d[v],q) + sum(z)/q
    return srw,nbrw


def check(g):
    n=g.number_of_nodes(); m=g.number_of_edges(); q=2*m
    d=dict(g.degree()); diff=F(0)
    for v in g:
        a,b=target_means(g,v)
        assert a-b >= F((q-2*d[v])**2,q*d[v]*(n-2)), (g,v,a-b)
        diff+=F(d[v],q)*(a-b)
    assert diff>=F(n-2,n)
    assert (diff==F(n-2,n)) == (m==n*(n-1)//2), (g,diff)
    if len(set(d.values()))==1:
        k=next(iter(d.values()))
        assert diff>=F((n-2)**2,n*(k-1))
    return diff


if __name__ == '__main__':
    graphs=[g for g in nx.graph_atlas_g() if 3<=len(g)<=6 and nx.is_connected(g)]
    ng=nt=0; equal=[]
    for g in graphs:
        v=check(g); ng+=1; nt+=len(g)
        if v==F(len(g)-2,len(g)): equal.append(len(g))
    for n in range(7,11):
        for seed in range(4):
            g=nx.gnp_random_graph(n, F(2+seed,6), seed=100*n+seed)
            if nx.is_connected(g): check(g); ng+=1; nt+=len(g)
        check(nx.complete_graph(n)); ng+=1; nt+=n
    print(f'PASS graphs={ng} target_cases={nt}, atlas equality complete orders={equal}')
