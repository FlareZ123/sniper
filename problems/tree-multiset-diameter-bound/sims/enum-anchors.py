import sys
import networkx as nx
lo,hi=map(int,sys.argv[1:])
assert 3<=lo<=hi<=20
for n in range(lo,hi+1):
    for g in nx.nonisomorphic_trees(n):
        print(n,*[v for e in g.edges() for v in e])
