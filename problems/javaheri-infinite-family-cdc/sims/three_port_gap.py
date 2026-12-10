#!/usr/bin/env python3
"""Independent exact certificate for the three-port half-integral gap.
Only Python standard library. Enumerates all 2^10 matching switchings,
all alternating simple circuits, both exact factor partitions, and checks
the rational witness, oriented embedding, and FIFO liveness schedule.
"""
from collections import Counter, defaultdict
from itertools import product
from functools import lru_cache

F=[(0,1),(0,2),(1,2),(3,4),(3,5),(4,5),(6,7),(6,19),(7,8),(8,9),
   (9,10),(10,11),(11,12),(12,13),(13,14),(14,15),(15,16),(16,17),(17,18),(18,19)]
M=[(0,10),(1,11),(2,18),(3,12),(4,15),(5,17),(6,16),(7,14),(8,13),(9,19)]
P=((0,1),(0,2),(1,2)); I=(10,11,18); O=(12,15,17)
FS=set(F); MS=set(M); assert not FS&MS
fadj={v:[u if v==w else w for u,w in F if v in (u,w)] for v in range(20)}
mate={v:u if v==w else w for u,w in M for v in (u,w)}
assert len(mate)==20 and all(len(x)==2 for x in fadj.values())

def edges(c):return [tuple(sorted((c[i],c[(i+1)%len(c)]))) for i in range(len(c))]
def mask(c):return sum(1<<j for j,e in enumerate(F) if e in edges(c))
def valid(c):
    E=edges(c)
    return len(c)>=4 and len(set(c))==len(c) and all(0<=v<20 for v in c) and all(
        (e in FS and E[(i+1)%len(E)] in MS) or (e in MS and E[(i+1)%len(E)] in FS)
        for i,e in enumerate(E))
def pair(c):
    C=edges(c)
    a=[i for i in range(3) if F[i] in C]; b=[i for i in range(3) if F[i+3] in C]
    assert len(a)<=1 and len(b)<=1
    return a[0] if a else 3,b[0] if b else 3

# Independent exhaustive circuit generation: start with each oriented factor
# edge in each direction and then alternate with its matching mate.
cycles={}
def dfs(path):
    s=path[0];v=path[-1]
    for u in fadj[v]:
        if u in path:continue
        z=mate[u]
        if z==s:
            c=tuple(path+[u]);assert valid(c);cycles[mask(c)]=c
        elif z not in path:dfs(path+[u,z])
for a,b in F:
    dfs([a,b,mate[b]]);dfs([b,a,mate[a]])
assert len(cycles)==13
full=(1<<len(F))-1
@lru_cache(None)
def partitions(rem):
    if rem==0:return ((),)
    bit=rem&-rem
    return tuple((m,)+p for m in sorted(cycles) if m&bit and m&rem==m for p in partitions(rem^m))
parts=partitions(full)
assert len(parts)==2
assert all([(2,1)]==[pair(cycles[m]) for m in p if m&4] for p in parts)
print('all alternating simple circuits:',len(cycles),'exact factor partitions:',parts)

# Second exhaustive integral method: at each matching edge there are exactly
# two ways to biject its factor stubs. A component using both links of one
# matching edge is not an original simple circuit and is rejected.
inc=lambda v:tuple(i for i,e in enumerate(F) if v in e)
port=[(inc(a),inc(b)) for a,b in M]
switch_parts=set()
for bits in product((0,1),repeat=len(M)):
    adj=defaultdict(list)
    for (p,q),b in zip(port,bits):
        for j in (0,1):adj[p[j]].append(q[j^b]);adj[q[j^b]].append(p[j])
    assert all(len(adj[i])==2 for i in range(len(F)))
    comp={};cc=[]
    for i in range(len(F)):
        if i in comp:continue
        st=[i];comp[i]=len(cc);m=0
        for v in st:
            m|=1<<v
            for u in adj[v]:
                if u not in comp:comp[u]=comp[i];st.append(u)
        cc.append(m)
    if any(comp[p[0]]==comp[p[1]] for p,_ in port):continue
    switch_parts.add(tuple(sorted(cc)))
assert switch_parts=={tuple(sorted(p)) for p in parts}
print('all 1024 switchings: same two valid partitions')

W=[(2,[10,0,1,11]),(1,[13,8,7,14]),(1,[14,7,8,13,12,3,4,15]),
   (1,[16,6,19,9,8,13,12,3,5,17]),(1,[16,6,7,14,15,4,5,17]),
   (1,[17,5,3,12,11,1,2,18]),(1,[17,5,4,15,16,6,19,9,10,0,2,18]),
   (1,[18,2,0,10,9,19]),(1,[18,2,1,11,12,3,4,15,16,6,7,14,13,8,9,19])]
counts=Counter();T=[[0]*4 for _ in range(4)]
for n,c in W:
    assert valid(c) and mask(c) in cycles
    for e in edges(c):counts[e]+=n
    p,q=pair(c);T[p][q]+=n
assert all(counts[e]==2 for e in F) and all(counts[e]==4 for e in M)
assert T==[[0,0,0,2],[0,0,1,1],[1,1,0,0],[1,1,1,1]]
print('doubled witness counts and transfer table PASS')

faces=[[0,2,1],[0,10,9,19,18,2],[0,1,11,10],[1,2,18,17,5,3,12,11],
       [3,4,15,14,13,12],[3,5,4],[4,5,17,16,15],[6,19,9,8,7],
       [6,16,17,18,19],[6,7,14,15,16],[7,8,13,14],[8,9,10,11,12,13]]
darts=Counter((c[i],c[(i+1)%len(c)]) for c in faces for i in range(len(c)))
assert darts==Counter((a,b) for u,v in F+M for a,b in ((u,v),(v,u)))
assert all(len(c)==len(set(c))>=3 for c in faces) and 20-30+len(faces)==2
assert [c for c in faces if any(v<3 for v in c) and any(3<=v<6 for v in c)]==[faces[3]]
print('sphere face/dart certificate and unique through-sector PASS')

# Abstract FIFO cohorts: track birth layers of every pair occurrence. Each
# layer consumes the exact doubled transfer table and supplies one birth
# per outgoing pair. Pair labels shifted by +2: 0->1, 1->2, 2->0.
current=[[0,0] for _ in range(3)]
for layer in range(1,101):
    assert all(len(x)==2 for x in current)
    old0,old1=current[0];p1close,p1out=sorted(current[1]);p2out,p2stay=sorted(current[2]);
    assert layer-old0<=4 and layer-old1<=4 and layer-p1close<=4
    current=[[p1out,layer],[p2out,layer],[p2stay,layer]]
    assert all(layer-b<=3 for xs in current for b in xs)
print('FIFO cohort ages and counts PASS (proof gives all layers)')
