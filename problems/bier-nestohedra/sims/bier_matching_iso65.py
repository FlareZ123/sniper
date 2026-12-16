import sys
from collections import defaultdict, Counter
import networkx as nx

n=int(sys.argv[1]); R=(1<<n)-1

def hyper(f):
    g=sum(1<<x for x in range(R+1) if not (f>>(R^x)&1))
    actual=[]; edges=[]
    for side,h in enumerate((f,g)):
        support=sum(1<<i for i in range(n) if h>>(1<<i)&1)
        actual.extend((side,i) for i in range(n) if support>>i&1)
        for x in range(1,R+1):
            if x&support!=x or h>>x&1: continue
            if all(h>>(x^(1<<i))&1 for i in range(n) if x>>i&1):
                edges.append([(side,i) for i in range(n) if x>>i&1])
    edges.extend([(0,i),(1,i)] for i in range(n) if (0,i) in actual and (1,i) in actual)
    H=nx.Graph(); H.add_nodes_from(actual,part=0)
    for j,e in enumerate(edges):
        H.add_node(j,part=1); H.add_edges_from((j,v) for v in e)
    return H

classes=defaultdict(list)
for line in open(sys.argv[2]):
    f,k,a,c,count=map(int,line.split())
    H=hyper(f); key=nx.weisfeiler_lehman_graph_hash(H,node_attr='part')
    for item in classes[key]:
        if nx.is_isomorphic(H,item[0],node_match=lambda x,y:x==y):
            item[1]=min(item[1],a); item[2].append(f); break
    else: classes[key].append([H,a,[f]])
items=[x for group in classes.values() for x in group]
print('n=',n,'canonical ideals=',sum(len(x[2]) for x in items),'abstract types=',len(items),'min a distribution=',dict(sorted(Counter(x[1] for x in items).items())))
for _,a,fs in items:
    if a>=2: print('min a >=2:',a,fs)
