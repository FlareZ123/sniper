"""Exact explicit auxiliary prepayment obstruction; Python 3 standard library."""
from functools import lru_cache

S = [0,1,2,4,8,16,5,10,20,9,18]
profiles = [('221103','013440'), ('2204','3200'), ('443321','432100')]
P = [(i,j) for i in range(4) for j in range(5)]
Q = [('q',i,j) for i,(a,b) in enumerate(profiles) for j in range(len(a))]
V = P+Q
idx = {x:i for i,x in enumerate(V)}
edges, blockers, conflicts = set(),set(),set()
def edge(u,v):
    return tuple(sorted((idx[u],idx[v])))
for i in range(4):
    for j in range(5):
        edges.add(edge((i,j),(i,(j+1)%5)))
for i,(a,b) in enumerate(profiles):
    m=len(a)
    for j,(u,v) in enumerate(zip(a,b)):
        q=('q',i,j)
        blockers.add(edge(q,(i,int(u))))
        blockers.add(edge(q,(i+1,int(v))))
    for j in range(m):
        k=(j+1)%m
        if a[j]!=a[k] and b[j]!=b[k]:
            conflicts.add(edge(('q',i,j),('q',i,k)))
edges |= blockers | conflicts
assert len(edges)==59 and len(blockers)==32 and len(V)==36
parent=list(range(len(V)))
def root(i):
    while parent[i]!=i:
        i=parent[i]
    return i
for u,v in blockers:
    a,b=root(u),root(v)
    assert a!=b
    parent[a]=b
assert len({root(i) for i in range(len(V))})==4
assert len({v for e in conflicts for v in e})==2*len(conflicts)
adj=[0]*len(V)
for u,v in edges:
    adj[u]|=1<<v
    adj[v]|=1<<u
assert all(not(adj[u]&adj[v]) for u,v in edges)
D=[2*s.bit_count()-3 for s in S]
print(D)
for a,b in reversed(profiles):
    m=len(a)
    e=[(j,(j+1)%m) for j in range(m)
       if a[j]!=a[(j+1)%m] and b[j]!=b[(j+1)%m]]
    w=[]
    for x in S:
        vals=[]
        for y,c in zip(S,D):
            z=max(t.bit_count() for t in range(1<<m)
                  if all(not(t>>j&1) or not((x>>int(a[j])&1) or
                         (y>>int(b[j])&1)) for j in range(m))
                  and all(not(t>>u&1 and t>>v&1) for u,v in e))
            vals.append(c+2*z-m)
        w.append(2*x.bit_count()-3+max(vals))
    D=w
    print(D)
assert max(D)==0
@lru_cache(None)
def alpha(mask):
    if not mask: return 0
    i=max((j for j in range(len(V)) if mask>>j&1),
          key=lambda j:(adj[j]&mask).bit_count())
    rest=mask^(1<<i)
    return max(alpha(rest),1+alpha(rest&~adj[i]))
assert alpha((1<<len(V))-1)==14
pairs=[(('q',0,0),(0,2)),(('q',0,2),('q',0,1)),
       (('q',0,3),(0,1)),(('q',0,4),(0,0)),
       (('q',1,2),(2,0)),(('q',1,3),('q',1,0)),
       (('q',2,0),(3,4)),(('q',2,1),(3,3)),
       (('q',2,2),(3,2)),(('q',2,4),('q',2,3)),
       (('q',2,5),(2,1)),((0,3),(0,4)),
       ((1,0),('q',0,5)),((1,2),(1,1)),((1,4),(1,3)),
       ((2,2),('q',1,1)),((2,3),(2,4)),((3,1),(3,0))]
assert len(pairs)==18 and set(v for e in pairs for v in e)==set(V)
assert all(edge(u,v) in edges for u,v in pairs)
print('PASS: s=4 b=16 rho=14 gamma=18; blocker forest rank=32.')
