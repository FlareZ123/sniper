#!/usr/bin/env python3
from collections import Counter,deque
A=((), ((), (((),),)), ((((((),),),),),))
B=(((),), ((((((),),),),),))
T=(A,B)
adj=[];edges=[];depth=[]
def visit(t,p,d):
    v=len(adj);adj.append([]);depth.append(d)
    if p>=0:edges.append((p,v));adj[p].append(v);adj[v].append(p)
    for s in t:visit(s,v,d+1)
    return v
visit(T,-1,0)
n=len(adj);D=[]
for i in range(n):
    d=[-1]*n;d[i]=0;queue=deque([i])
    while queue:
        u=queue.popleft()
        for v in adj[u]:
            if d[v]<0:d[v]=d[u]+1;queue.append(v)
    D.append(d)
M=set(range(1,n))
def collisions(S):
    P=[tuple(sorted(D[x][s] for s in S)) for x in range(n)]
    return [(x,y) for x in range(n) for y in range(x+1,n) if depth[x]==depth[y] and P[x]==P[y]]
print('order',n,'edges',edges,'root neighbors',adj[0],'depths',depth)
assert not collisions(M)
for s in adj[0]:
    co=collisions(M-{s});assert co
    x,y=co[0];print('delete',s,'collision',co,'depth',depth[x],'dist to deleted',D[x][s],D[y][s], 'hist',sorted(Counter(D[x][v] for v in M-{s}).items()))
print('safe leaves',[v for v in M if len(adj[v])==1 and not collisions(M-{v})])
print('all safe deletions',[v for v in M if not collisions(M-{v})])
