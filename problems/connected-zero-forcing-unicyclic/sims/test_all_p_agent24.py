"""Independent small-order diagnostic for the general maximal-frontier algorithm."""
from pareto_max_all_p_agent24 import frontier
from pareto_max_three_leaf_agent24 import direct,frontier as f3,dominates
from collections import defaultdict
import networkx as nx
D=defaultdict(set)
for g in nx.graph_atlas_g():
    if len(g)>=3 and g.number_of_edges()==len(g) and nx.is_connected(g):
        p=sum(d==1 for _,d in g.degree());n=len(g)
        if p:D[n,p].add(direct(g))
for (n,p),vs in sorted(D.items()):
    target={v for v in vs if not any(w!=v and dominates(w,v) for w in vs)}
    actual,_=frontier(n,p);assert set(actual)==target,(n,p,len(actual),len(target))
print('direct graph-atlas frontiers',len(D),'PASS',flush=True)
for n in range(6,16):
    f,ct=frontier(n,3);assert set(f)==f3(n),(n,len(f),len(f3(n)))
    print('p3',n,len(f),ct,flush=True)
for n in range(7,19):
    f,ct=frontier(n,4);g,ct2=frontier(n,4,True)
    print('p4',n,len(f),ct,len(g),ct2,'consecutive equality',set(f)==set(g),flush=True)
    assert set(f)==set(g)
