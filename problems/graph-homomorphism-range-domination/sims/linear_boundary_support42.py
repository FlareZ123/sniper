"""Exact diagnostics for boundary signatures; no inference beyond tested objects."""
from fractions import Fraction as F
from itertools import product
import networkx as nx

def max_dist(G, root):
    E = list(nx.bfs_tree(G, root).edges())
    out = [0] * len(G)
    for signs in product((-1, 1), repeat=len(E)):
        h = {root: 0}
        for (u, v), d in zip(E, signs):
            h[v] = h[u] + d
        if all(abs(h[u]-h[v]) == 1 for u,v in G.edges):
            out[max(h.values())] += 1
    return out

def tree_max_dist(T, root):
    def dfs(v, p):
        a = [1]
        for u in T[v]:
            if u == p:
                continue
            b = dfs(u, v)
            q = [0] * (len(b)+1)
            for i, t in enumerate(b):
                q[max(i-1, 0)] += t
                q[i+1] += t
            aa = [0] * max(len(a), len(q))
            for i,x in enumerate(a):
                for j,y in enumerate(q):
                    aa[max(i,j)] += x*y
            a = aa
        return a
    a = dfs(root, None)
    return a + [0] * (len(T)-len(a))

def polys(x, n):
    p = [F(1)]
    if n > 1:
        p.append(2*x-1)
    while len(p) < n:
        p.append(2*x*p[-1]-p[-2])
    return p

def signatures(D, c):
    x = (1+c*c)/(1-c*c)
    N, s = sum(D), len(D)-1
    a = sum(p*q for p,q in zip(D,polys(x,len(D))))/(N*x**s)
    b = (-1)**s*sum(p*q for p,q in zip(D,polys(-x,len(D))))/(N*x**s)
    return a,b

def main():
    cs = [F(1,100),F(1,20),F(1,10),F(1,5),F(1,3),F(2,5),F(1,2),F(2,3),F(3,4),F(9,10),F(99,100)]
    atlas=[G for G in nx.graph_atlas_g() if len(G) and nx.is_connected(G) and nx.is_bipartite(G)]
    cases = forks = tree_cases = support_cases = atlas_support = 0
    for G in atlas:
        for root in G:
            D = max_dist(G,root)
            ispath = len(G)==1 or (nx.is_tree(G) and max(dict(G.degree()).values())<=2 and G.degree(root)==1)
            if nx.is_tree(G):
                assert D == tree_max_dist(G,root)
            for c in cs:
                a,b=signatures(D,c)
                if ispath:
                    assert (a,b)==(1,1)
                else:
                    assert a+c**3*b<1+c**3 and a-c**3*b<1-c**3
                    assert a*a+c**3*b*b < 1-c**3
                    x=(1+c*c)/(1-c*c)
                    gamma,delta=(3*x-1)/(2*x*x),(3*x+1)/(2*x*x)
                    assert a <= gamma and a+c*c*abs(b) <= gamma+c*c*delta,(len(G),root,c,a,b)
                    atlas_support+=1
                cases += 1
    for n in range(2,11):
        for T in nx.nonisomorphic_trees(n):
            for root in T:
                D=tree_max_dist(T,root)
                branches=sum(T.degree(v)==1 and v!=root for v in T)-1
                for c in cs:
                    x=(1+c*c)/(1-c*c);a,b=signatures(D,c)
                    gamma=(3*x-1)/(2*x*x)
                    assert a <= gamma**branches
                    if branches:
                        delta=(3*x+1)/(2*x*x)
                        assert a+c*c*abs(b) <= gamma+c*c*delta
                        assert a*a+c**3*b*b <= gamma*gamma+c**3*delta*delta < 1-c**3
                        assert a+c**3*abs(b) <= gamma+c**3*delta < 1-c**3
                        support_cases+=1
                    if branches==1:
                        forks+=1
                    tree_cases+=1
    print('PASS atlas signatures',cases,'tree gamma',tree_cases,'one-merge subset',forks,'all nonpath tree support',support_cases,'atlas nonpath support',atlas_support)

if __name__=='__main__':main()
