"""Exact rational potential diagnostics for the 25/17 smallest-last bound."""
from fractions import Fraction as Q
from itertools import combinations
from random import Random
import networkx as nx
from verify_greedy_agent17 import costs,matrix
C=Q(17,25)
B=Q(2,5)

def f_grid(j):
    if j<=1:return Q(0)
    return C*Q(j*(2*j+1),6)-B/(j+1)

def f(x):
    j=int(2*x)
    t=2*x-j
    return (1-t)*f_grid(j)+t*f_grid(j+1)

def loads(g):
    # The union of maximum-density sets is the highest-load class.
    # Edges from a removed high class are fixed demand at lower endpoints.
    left=list(g)
    base={v:0 for v in g}
    ans={}
    while left:
        best=Q(-1); top=set()
        for k in range(1,len(left)+1):
            for sub in combinations(left,k):
                den=Q(sum(base[v] for v in sub)+sum(g.has_edge(v,w) for v,w in combinations(sub,2)),k)
                if den>best:best=den;top=set(sub)
                elif den==best:top.update(sub)
        for v in top:ans[v]=best
        left=[v for v in left if v not in top]
        for v in left:base[v]+=sum(g.has_edge(v,w) for w in top)
    assert sum(ans.values())==g.number_of_edges()
    return ans

def credited(g):
    if len(g)<3:return False
    return g.number_of_edges()==len(g)*(len(g)-1)//2 or all(d==2 for _,d in g.degree())

def psi(g):
    assert all(d>=2 for _,d in g.degree())
    lam=loads(g)
    return sum(map(f,lam.values()))+B*sum(credited(g.subgraph(s)) for s in nx.connected_components(g))

def core(g):return nx.k_core(g,k=2)

def diagnostics(g):
    H=core(g)
    if not H:return 0
    before=psi(H)
    old=loads(H)
    d=min(dict(H.degree()).values())
    count=0
    for v in H:
        if H.degree(v)!=d:continue
        H1=H.copy();H1.remove_node(v)
        after=loads(H1)
        assert all(after[w]<=old[w] for w in H1)
        for s in nx.connected_components(H1):
            q=sum(H.has_edge(v,w) for w in s)
            deficit=sum(max(0,Q(d,2)-after[w]) for w in s)
            assert deficit<=Q(q,2)
        H2=core(H1)
        l=H1.number_of_edges()-H2.number_of_edges()
        assert before-psi(H2)>=C*(d*d+l),(list(H.edges),v,d,l,before,psi(H2))
        count+=1
    return count

def run():
    for d in range(3,1001):
        assert (d+1)*f_grid(d)-d*f_grid(d-1)==C*d*d
        J=2*(f_grid(d+1)-2*f_grid(d)+f_grid(d-1))
        assert J>=2*B
    for j in range(2,1001,2):assert f_grid(j)<=Q(j*j,4)
    atlas=nx.graph_atlas_g();local=0;pot=0
    for g in atlas:
        o,d,_,_=costs(matrix(g))
        assert 17*d<=25*o
        H=core(g);l=g.number_of_edges()-H.number_of_edges()
        assert C*d<=psi(H)+l<=o,(list(g.edges),o,d,psi(H),l)
        local+=diagnostics(g);pot+=1
    rng=Random(12517);random_count=0;random_local=0
    for n in range(4,11):
        for _ in range(20):
            p=rng.choice([.2,.35,.5,.65,.8])
            g=nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32))
            o,d,_,_=costs(matrix(g))
            H=core(g);l=g.number_of_edges()-H.number_of_edges()
            assert C*d<=psi(H)+l<=o
            random_local+=diagnostics(g);random_count+=1
    print(f'PASS rational grid d=3..1000; {pot} Atlas potential bounds and {local} local minimum-degree batches; {random_count} random graphs and {random_local} local batches')

if __name__=='__main__':run()
