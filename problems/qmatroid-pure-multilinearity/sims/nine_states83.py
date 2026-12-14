#!/usr/bin/env python3
from global_rows83 import run,span,dot
from itertools import product
from collections import Counter
import sys
rows=run(sys.argv[1] if len(sys.argv)>1 else 'rank1reps.txt')
GL=[tuple(span([a,b,c,d])) for a in range(1,16) for b in range(1,16) if b!=a for c in range(1,16) if c not in (a,b,a^b) for d in range(1,16) if d not in span([a,b,c])]
assert len(GL)==20160
send={a:[g for g in GL if g[1]==a] for a in range(1,16)}
def adj(g,p): return sum(dot(g[1<<i],p)<<i for i in range(4))
def mask(xs):return sum(1<<p for p in xs)
reps=[]
for j,_,_,_,_,allowed,a,h in rows:
    if len(allowed)!=8:continue
    g=next(g for g in GL if g[a]==1)
    hs={p:h[adj(g,p)] for p in range(1,16)}
    allowed={v:[g[b] for b in bs] for v,bs in allowed.items()}
    reps.append((j,allowed,hs))
assert len(reps)==10

def states(S,a):
    oth=[b for b in S if b!=a];out=set()
    for j,allowed,h in reps:
        assignments=[];vs=tuple(allowed)
        for bs in product(*(allowed[v] for v in vs)):
            if len(set(bs))==8:assignments.append(dict(zip(bs,vs)))
        byset={}
        for d in assignments:byset.setdefault(frozenset(d),[]).append(d)
        for g in send[a]:
            gi={g[b]:b for b in range(1,16)}
            loc=frozenset(gi[b] for b in oth)
            if loc not in byset:continue
            hs={p:h[adj(g,p)] for p in range(1,16)}
            hp=tuple(sorted(mask(p for p in range(1,16) if dot(a,p) and not dot(hs[p],u)) for u in range(1,16)))
            for d in byset[loc]:
                sm=tuple(mask(p for p in range(1,16) if dot(a,p) and not dot(hs[p],d[gi[b]])) for b in oth)
                assert len(set(hp))==15 and len(set(sm))==8
                out.add((sm,hp))
    return sorted(out)

for S,expected in [([1,2,3,4,5,6,8,9,10],[15,15,15,2,2,2,2,2,2]),([1,3,4,6,7,8,9,10,12],[9]*9)]:
    st=[states(S,a) for a in S]
    assert list(map(len,st))==expected
    print('label set',S,'state counts',expected)
    with open('nine_states_'+str(S[1])+'.txt','w') as f:
        print(*S,file=f)
        for ls in st:
            print(len(ls),file=f)
            for sm,hp in ls:print(*sm,*hp,file=f)
