from collections import deque
from itertools import combinations
from fractions import Fraction
I={0:(0,4),1:(1,6),2:(2,5),3:(3,8),5:(5,10),6:(6,7),7:(7,9),8:(8,12),10:(10,15),12:(12,16),13:(13,14)}
G={u:set() for u in I}
def edge(u,v):
    G[u].add(v);G[v].add(u)
for u,v in combinations(I,2):
    if max(I[u][0],I[v][0])<=min(I[u][1],I[v][1]):edge(u,v)
def clique(L):return all(v in G[u] for u,v in combinations(L,2))
def distances(s):
    d={s:0};q=deque([s])
    while q:
        u=q.popleft()
        for v in G[u]-d.keys():d[v]=d[u]+1;q.append(v)
    return d
s,a,x,b,t=0,2,6,12,13
for h in range(4,31):
    d={u:distances(u) for u in G}
    assert all(len(row)==len(G) for row in d.values())
    assert max(max(row.values()) for row in d.values())==h
    assert {u for u in G if clique(G[u])}=={s,t}
    order=sorted(I,key=lambda u:I[u][1]);added=[u for u in G if u not in I];order=added[::-1]+order
    remaining=set(G)
    for u in order:
        assert clique(G[u]&remaining);remaining.remove(u)
    assert [d[s][t],d[s][b],d[a][t],d[a][b],d[x][t],d[x][b],d[x][a],d[s][a],d[t][b]]==[h,h-1,h-1,h-1,h-1,h-1,2,1,1]
    W=lambda u:2**d[u][a]+2**d[u][b]
    assert Fraction(W(x),max(W(s),W(t)))==1+Fraction(4,2**h+4)
    assert Fraction(W(x),max(W(s),W(t)))>1+Fraction(3,2**h+1)
    if h==4:print('base distances', [(u,d[s][u],d[a][u],d[x][u],d[b][u],d[t][u],max(d[u].values())) for u in sorted(G)])
    b2=max(G)+1;t2=b2+1;G[b2]=set();G[t2]=set()
    for u,v in [(b,b2),(t,b2),(t,t2),(b2,t2)]:edge(u,v)
    b,t=b2,t2
print('PASS: exact chordality, diameter, simplicial set, distances and ratio, h=4..30')
