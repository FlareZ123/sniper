"""Pure Python exact census; --width adds NetworkX integral maximum-flow replay."""
import sys
from math import prod

pairs = [(3,3)]*5+[(2,3)]
lengths = [x for pair in pairs for x in pair]+[1]
edges = [(i,i+1) for i in range(6) for _ in range(2)]+[(0,6)]
a,b = [0]*8,[0]*8
weights={}
for mask in range(1<<13):
    p=list(range(7))
    def root(i):
        while p[i]!=i: i=p[i]
        return i
    for i,(u,v) in enumerate(edges):
        if not (mask>>i)&1:
            p[root(u)]=root(v)
    if len({root(i) for i in range(7)})!=1: continue
    w=prod(L for i,L in enumerate(lengths) if (mask>>i)&1)
    weights[mask]=w
    (b if mask>>12&1 else a)[mask.bit_count()]+=w
r=[x+y for x,y in zip(a,b)]
assert a==[1,35,561,5445,34560,140616,330480,338256]
assert b==[0,1,35,510,3960,17280,40176,38880]
assert a[7]+b[6]==378432>max(r)==377136
print('e retained:',a,'\ne deleted:',b,'\nranks:',r,'\nantichain:',a[7]+b[6])
if '--width' in sys.argv:
    import networkx as nx
    W=sum(weights.values())
    g=nx.DiGraph()
    for x,w in weights.items():
        g.add_edge('source',('l',x),capacity=w)
        g.add_edge(('r',x),'sink',capacity=w)
        if x:
            y=(x-1)&x
            while True:
                if y in weights:
                    g.add_edge(('l',y),('r',x),capacity=W+1)
                if y==0: break
                y=(y-1)&x
    width=W-nx.maximum_flow_value(g,'source','sink')
    assert width==378432
    print('exact width:',width)
