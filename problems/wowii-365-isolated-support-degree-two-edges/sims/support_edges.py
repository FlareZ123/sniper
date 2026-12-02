"""Exact diagnostics for WOWII 365. Python 3, networkx >=3.0."""
import sys
from pathlib import Path
import networkx as nx
sys.path.insert(0,str(Path(__file__).resolve().parents[2] / "wowii-348-total-domination-boundary" / "sims"))
from sharp_total_domination import total_domination


def parameters(g):
    s = total_domination(g)
    S = {v for v in g if any(g.degree(w) == 1 for w in g[v])}
    I = {v for v in S if not (set(g[v]) & S)}
    e = sum(g.degree(u) == g.degree(v) == 2 for u, v in g.edges())
    return s-len(I), e


def envelope(k):
    assert k >= 1
    return 3*k - (1 if k <= 2 else 2)


def extremal(k):
    if k <= 2:
        return nx.path_graph(3*k+2)
    g = nx.Graph()
    g.add_edge(0,1)
    def arm(length):
        prev = 0
        for _ in range(length):
            v = len(g); g.add_edge(prev,v); prev = v
    arm(3)
    for _ in range(k-1):
        arm(5)
    return g


def main():
    limit = int(sys.argv[1]) if len(sys.argv)>1 else 17
    count=0
    for n in range(3,limit+1):
        num=0
        for g in nx.nonisomorphic_trees(n):
            k,e=parameters(g)
            assert e <= envelope(k),(n,list(g.edges()),k,e)
            num+=1
        count+=num
        print(f'n={n}: {num} trees PASS',flush=True)
    for k in range(1,201):
        g=extremal(k)
        assert nx.is_tree(g)
        assert parameters(g)==(k,envelope(k)),(k,parameters(g))
    print(f'{count} nonisomorphic trees, 200 sharp constructions PASS')


if __name__=='__main__':main()
