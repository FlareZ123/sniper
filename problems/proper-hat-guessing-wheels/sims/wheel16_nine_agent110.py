#!/usr/bin/env python3
"""Regenerate the nine-colour shared path and exhaust all literal pair cases."""
import itertools as I
import json
from functools import lru_cache
Q=range(9);P=range(7)
A=[{3,4,5,6},{1,4,5},{2,5}]
D=[tuple(c for c in Q if c not in (e,(e+1)%9)) for e in Q]
def target(i,a,b):
    z=[]
    for x in P:
        l=(x-a)%7;r=(b-x)%7
        if (i==0 and r and r not in A[0] or
            i==1 and l in A[0] and r and r not in A[1] or
            i==2 and l in A[1] and r and r not in A[2] or
            i==3 and l in A[2]): z.append(x)
    assert len(z)<=2
    return z

def demand(e,i,a,b):
    d=D[e]
    if i!=0 and a not in d or i!=3 and b not in d:return set()
    return {d[x] for x in target(i,d.index(a) if i!=0 else 0,d.index(b) if i!=3 else 0)}

def solve(i,a,b):
    s=[demand(e,i,a,b) for e in Q]
    v=({a} if i!=0 else set())|({b} if i!=3 else set())
    legal=[([0] if h in v else [x for x in Q if x not in v and x!=h]) for h in Q]
    for first in legal[0]:
        @lru_cache(None)
        def go(h,prev):
            if h==9:return () if s[8]<={prev,first} else None
            for x in legal[h]:
                if not s[h-1]<={prev,x}:continue
                tail=go(h+1,x)
                if tail is not None:return (x,)+tail
            return None
        tail=go(1,first)
        if tail is not None:return (first,)+tail
    raise Exception((i,a,b,s))

T=[[[solve(i,a,b) for b in Q] for a in Q] for i in range(4)]
# actual literal local table checker, not using targets.
count=0
for e in Q:
    h,k=e,(e+1)%9
    for w in I.product(D[e],repeat=4):
        if any(w[i]==w[i+1] for i in range(3)):continue
        count+=1
        assert any(T[i][w[i-1] if i>0 else 0][w[i+1] if i<3 else 0][t]==w[i] for i in range(4) for t in (h,k)),(e,w)
assert count==9*7*6**3
print('literal checked',count)
# Walecki Hamilton cycles: special vertex 8; use Z8 and start t.
cycles=[[8]+[(t+x)%8 for x in [0,-1,1,-2,2,-3,3,-4]] for t in range(4)]
pairs=[tuple(sorted((p[i],p[(i+1)%9]))) for p in cycles for i in Q]
assert len(set(pairs))==36 and set(pairs)==set(I.combinations(Q,2))
print('cycles',cycles)
for i in range(4):
    for a,b in I.product(Q,repeat=2):
        v=({a} if i!=0 else set())|({b} if i!=3 else set())
        for h in Q:
            if h not in v:assert T[i][a][b][h] not in v|{h}
code=[]
for i in range(4):
    if i==0:rows=[T[i][0][b] for b in Q]
    elif i==3:rows=[T[i][a][0] for a in Q]
    else:rows=[T[i][a][b] for a in Q for b in Q]
    code.append([sum(x*9**h for h,x in enumerate(r)) for r in rows])
json.dump({'code':code,'cycles':cycles},open('share9.json','w'))
print('PASS')
