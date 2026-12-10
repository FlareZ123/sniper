import sys, networkx as nx
for n in range(int(sys.argv[1]),int(sys.argv[2])+1):
    for t in nx.nonisomorphic_trees(n):
        print(n,*[x for e in t.edges for x in e])
