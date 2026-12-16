"""Exact necessary rotation-system obstruction for a nine-vertex triangulation.
Python 3 standard library only. Exhaustive, no numerical approximations.
"""
from itertools import permutations
from collections import deque, Counter
R=((1,6,7,3,2),(0,2,8,5,6),(1,0,3,8),(2,0,7,4,8),(3,7,5,8),
   (4,7,6,1,8),(5,7,0,1),(6,5,4,3,0),(5,1,2,3,4))
n=len(R)
assert n==9 and all(3<=len(r)==len(set(r)) and u not in r for u,r in enumerate(R))
assert all(u in R[v] for u,r in enumerate(R) for v in r)
seen={0}
for _ in range(n): seen|={v for u in seen for v in R[u]}
assert len(seen)==n
D=tuple((u,v) for u,row in enumerate(R) for v in row)
E=tuple((u,v) for u,v in D if u<v)
assert len(E)==21 and len(D)==42
P=tuple(tuple((0,)+p for p in permutations(range(1,len(row)))) for row in R)
IDX={d:i for i,d in enumerate(D)}
T=tuple(tuple(tuple(IDX[u,row[p[(p.index(a)+1)%len(row)]]] for a in range(len(row))) for p in P[u]) for u,row in enumerate(R))
HEAD=tuple((v,R[v].index(u)) for u,v in D)

def faces(s):
    nxt=tuple(T[v][s[v]][a] for v,a in HEAD)
    assert len(set(nxt))==42
    vis=0; f=0
    for i in range(42):
        if vis>>i&1: continue
        f+=1; j=i
        while not(vis>>j&1):vis|=1<<j;j=nxt[j]
    assert vis==(1<<42)-1
    return f

def delete(p,a):
    q=tuple(x for x in p if x!=a);j=q.index(min(q));return q[j:]+q[:j]
M=tuple(tuple(tuple(tuple(i for i,q in enumerate(P[u]) if delete(q,a)==delete(p,a)) for a in range(len(R[u]))) for p in P[u]) for u in range(n))
assert all(len(a)==len(R[u])-1 for u,row in enumerate(M) for rank in row for a in rank)
EI=tuple((u,v,R[u].index(v),R[v].index(u)) for u,v in E)
start=(0,)*n; target=tuple(len(p)-1 for p in P)
assert faces(start)==faces(target)==14
# chi=9-21+f=2-2h, h<=1 iff f>=12.
G={start};B={};Q=deque([start]);hist=Counter({14:1});transitions=0
while Q:
    s=Q.popleft()
    for u,v,a,b in EI:
        t=list(s)
        for p in M[u][s[u]][a]:
            t[u]=p
            for q in M[v][s[v]][b]:
                t[v]=q; x=tuple(t);transitions+=1
                if x in G or x in B:continue
                f=faces(x)
                if f>=12:
                    assert f in (12,14)
                    G.add(x);Q.append(x);hist[f]+=1
                else:B[x]=f
assert len(G)==574 and len(B)==78687
assert target not in G
print('reachable',len(G),'faces',sorted(hist.items()))
print('boundary',len(B),'faces',sorted(Counter(B.values()).items()))
print('transition pairs checked',transitions)
print('changed local orders',sorted(Counter(sum(x!=0 for x in s) for s in G).items()))
print('full mirror excluded; maximal number reversed',max(sum(x==len(P[u])-1 for u,x in enumerate(s)) for s in G))
# Optional fixed sorted certificate for independent proof checking.
if __name__=='__main__':
    import sys,json
    if len(sys.argv)>1:
        with open(sys.argv[1],'w') as f:json.dump(sorted(G),f,separators=(',',':'))
