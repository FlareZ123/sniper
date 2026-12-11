"""All-order thin-column classification, standard library only.
Columns have at least three stubs, at most two in any one row.
After pruning universal response masks, retain only states that reach an
admissible failure. The resulting directed graph is acyclic. Enumerate all
sorted column sequences on this finite DAG, not a bounded graph-order search.
"""
from itertools import product, permutations
from functools import lru_cache
from collections import defaultdict, deque
V=list(product(range(4),repeat=3)); ix={v:i for i,v in enumerate(V)}
ADD=[[ix[tuple((x+y)%4 for x,y in zip(a,b))] for b in V] for a in V]
P=[sum(v)%2 for v in V]
BITS=list(product(range(2),repeat=3))
@lru_cache(None)
def ss(a,b):
    return frozenset(ADD[i][j] for i in a for j in b)
@lru_cache(None)
def failures(a):
    p=P[next(iter(a))]; out=[]
    for r in V:
        rv=sum(r)%2^p
        if not any(ix[tuple(((ri^(2*phase))-xi)%4 for ri,xi in zip(r,x))] in a
                   for phase in range(2) for x in BITS if sum(x)==rv+2*phase):
            out.append((rv,r))
    return tuple(out)
T=[]
for n in product(range(3),repeat=3):
    if sum(n)<3:continue
    for p in range(2):
        T.append((n,p,frozenset(ix[x] for x in product(*(range(v+1) for v in n)) if sum(x)%2==p)))
S=(frozenset({0}),(0,0,0),(0,0,0)); q=[S]; seen={S}; graph=defaultdict(list); bad=set()
for s in q:
    a,r,c=s
    if min(r)>=2 and max(r)>=3 and min(c)>=2 and failures(a):bad.add(s)
    for n,p,b in T:
        z=ss(a,b)
        if not failures(z):continue
        rr=tuple(min(3,x+y) for x,y in zip(r,n))
        cc=tuple(min(2,x+min(y,sum(n)-y)) for x,y in zip(c,n)); t=(z,rr,cc)
        graph[s].append((t,n,p))
        if t not in seen:seen.add(t);q.append(t)
assert len(q)==630 and len(bad)==168
rev=defaultdict(set)
for s,ls in graph.items():
    for t,n,p in ls:rev[t].add(s)
can=set(bad);queue=list(bad)
for t in queue:
    for s in rev[t]:
        if s not in can:can.add(s);queue.append(s)
assert len(can)==357
# Kahn's algorithm certifies that every failure-reaching sequence has finite length.
nexts={s:{t for t,n,p in graph[s] if t in can} for s in can}
deg={s:0 for s in can}
for ts in nexts.values():
    for t in ts:deg[t]+=1
queue=deque(s for s in can if deg[s]==0); visited=0
while queue:
    s=queue.popleft();visited+=1
    for t in nexts[s]:
        deg[t]-=1
        if deg[t]==0:queue.append(t)
assert visited==len(can)
# Sumsets and capped metadata are order-independent: one sorted sequence suffices.
colsets=set(); records=[]
def rec(s,ls):
    if s in bad:
        colsets.add(tuple(sorted(n for n,p in ls)));records.append(ls)
    for t,n,p in graph[s]:
        if t in can and (not ls or (n,p)>=ls[-1]):rec(t,ls+((n,p),))
rec(S,())
canonical={min(tuple(sorted(tuple(c[i] for i in p) for c in cs)) for p in permutations(range(3))) for cs in colsets}
assert len(colsets)==63 and len(records)==177 and len(canonical)==16
assert max(1+max(map(sum,zip(*c))) for c in colsets)==9
assert max(map(len,colsets))==4
for x in sorted(canonical):print(x,'rows',tuple(map(sum,zip(*x))))
print('states',len(q),'bad',len(bad),'failure ancestors',len(can),'labelled shapes',len(colsets),'parity records',len(records),'canonical shapes',len(canonical),'max active neighbor degree 9; max columns 4')
