"""Exact central-block diagnostic of the sharp order-14 example."""
from oneface_certificate81 import components,spanning_cotrees
from collections import Counter

# H consists of direct edge 1-4 and two dipole paths 1-3=2-4,
# 1-5=0-4; = denotes the two parallel edges of a digon.
H=[(0,4),(0,5),(0,5),(1,3),(1,4),(1,5),(2,3),(2,3),(2,4)]
D={0,3}
B=[]; blocks=[];bridges=[]
for i,(u,v) in enumerate(H):
    if i not in D:B.append((u,v));continue
    s=6+len(blocks); B.extend([(u,s),(s,v)])
    p=8+3*len(blocks);q=p+1;r=p+2
    bridges.append((s,p));blocks.append([(p,q),(p,r),(q,r),(q,r)])
G=B+bridges+[e for block in blocks for e in block]
assert len(G)==21 and len(components(14,G))==1
assert Counter(v for e in G for v in e)=={v:3 for v in range(14)}
assert all(len(components(14,[f for f in G if f!=e]))==2 for e in bridges)
T=list(spanning_cotrees(8,B))
no_odd=[x for x in T if sum(s%2 for s in x[0])==0]
two_odd=[x for x in T if sum(s%2 for s in x[0])==2 and any(s%2 and s>=3 for s in x[0])]
assert (len(T),len(no_odd),sum(max(x[0])>=4 for x in no_odd),len(two_odd))==(77,25,0,16)
print('central block spanning trees',len(T),'Xuong',len(no_odd),'heavy Xuong',sum(max(x[0])>=4 for x in no_odd),'heavy two-odd',len(two_odd))
V=set(range(14))-{1,5};assert len(components(14,G,V))==1
assert any(sum(s%2 for s in x[0])==1 for x in spanning_cotrees(8,B,set(range(8))-{1,5}))
print('Explicit 14-vertex graph is ample and Type II only: PASS')
