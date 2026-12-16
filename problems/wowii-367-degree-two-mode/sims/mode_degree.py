"""Exact WOWII 367 minima for unique and tied degree-two modes."""
import sys,math,collections,networkx as nx
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2] / "wowii-348-total-domination-boundary" / "sims"))
from sharp_total_domination import total_domination

def minimum(r,strict):
    z=r*(r-1)//2+3+int(strict)
    s=(z+1)//2
    if s+2*(s//2)<z:s+=1
    return s

def extremal(r,strict):
    s=minimum(r,strict);c=s//2
    pattern=[]
    for i in range(c):
        if i:pattern.extend([0,0])
        pattern.extend([1]*(2+(i==0 and s%2==1)))
    g=nx.path_graph(len(pattern));D={v for v,x in enumerate(pattern) if x}
    for v in (0,len(pattern)-1):g.add_edge(v,len(g))
    for j,v in enumerate(sorted(D)[:r-2],3):
        for _ in range(j-2):g.add_edge(v,len(g))
    assert all(set(g[v])&D for v in g)
    return g

def parameters(g):
    f=collections.Counter(dict(g.degree()).values());return len(f),f[2],f[1],total_domination(g)

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 17
    count=0;ties=0;uniq=0
    for n in range(3,N+1):
        for g in nx.nonisomorphic_trees(n):
            r,n2,L,s=parameters(g);count+=1
            if n2>=L:
                assert s>=minimum(r,n2>L),(n,r,n2,L,s);ties+=1
                if n2>L:
                    assert 3*s>=4*r;uniq+=1
    for r in range(2,101):
        for strict in (False,True):
            g=extremal(r,strict);q,n2,L,s=parameters(g)
            assert q==r and n2>=L+int(strict) and s==minimum(r,strict),(r,strict,q,n2,L,s)
    print(count,'trees;',ties,'degree-two modes incl ties;',uniq,'unique; 198 exact constructions PASS')
