"""Exact rotation component on a 9-vertex triangulation."""
from itertools import permutations
from collections import Counter,deque
R=((1,7,8,6),(0,6,5,4,7),(4,5,6,8,3),(2,8,7,4),(1,5,2,3,7),
   (6,2,4,1),(8,2,5,1,0),(3,8,0,1,4),(7,3,2,6,0))
n=len(R); D=tuple((u,v) for u,row in enumerate(R) for v in row); idx={x:i for i,x in enumerate(D)}
assert all(len(row)==len(set(row)) and u not in row and all(u in R[v] for v in row) for u,row in enumerate(R))
reach={0}
for _ in range(n):reach|={v for u in reach for v in R[u]}
assert len(reach)==n
E=[(u,v,R[u].index(v),R[v].index(u)) for u,v in D if u<v]
assert len(E)==21 and len(D)==42
P={d:tuple((0,)+p for p in permutations(range(1,d))) for d in {len(row) for row in R}}
T=tuple(tuple(tuple(idx[u,row[p[(p.index(a)+1)%len(row)]]] for a in range(len(row)))
              for p in P[len(row)]) for u,row in enumerate(R))
head=tuple((v,R[v].index(u)) for u,v in D)

def faces(s):
    nxt=tuple(T[v][s[v]][a] for v,a in head); assert len(set(nxt))==len(D)
    f=0; seen=0
    for i in range(len(D)):
        if seen>>i&1:continue
        f+=1
        while not (seen>>i&1):
            seen|=1<<i; i=nxt[i]
    return f

def delete_cycle(p,a):
    q=tuple(x for x in p if x!=a); j=q.index(min(q));return q[j:]+q[:j]
M={d:tuple(tuple(tuple(i for i,q in enumerate(P[d]) if delete_cycle(q,a)==delete_cycle(p,a))
                  for a in range(d)) for p in P[d]) for d in P}
assert all(len(x)==d-1 for d in M for row in M[d] for x in row)
start=(0,)*n; target=tuple(len(P[len(row)])-1 for row in R)
assert faces(start)==faces(target)==14
S={start};B={};Q=deque([start])
while Q:
    s=Q.popleft()
    for u,v,a,b in E:
        t=list(s)
        for p in M[len(R[u])][s[u]][a]:
            t[u]=p
            for q in M[len(R[v])][s[v]][b]:
                t[v]=q; x=tuple(t)
                if x in S or x in B:continue
                f=faces(x)
                if f>=12:S.add(x);Q.append(x)
                else:B[x]=f
assert len(S)==574 and len(B)==78687 and target not in S
assert Counter(B.values())=={10:78687}
print('reachable states',len(S), 'faces', Counter(map(faces,S)))
print('boundary',len(B),Counter(B.values()))
print('changed counts',Counter(sum(x!=0 for x in s) for s in S))
print('local reversals',Counter(sum(x==t for x,t in zip(s,target)) for s in S))
