#!/usr/bin/env python3
from global_rows83 import run,span,dot
from itertools import product,combinations
import sys
rows=run(sys.argv[1] if len(sys.argv)>1 else 'rank1reps.txt')
GL=[tuple(span([a,b,c,d])) for a in range(1,16) for b in range(1,16) if b!=a for c in range(1,16) if c not in (a,b,a^b) for d in range(1,16) if d not in span([a,b,c])]
assert len(GL)==20160
send={a:[g for g in GL if g[1]==a] for a in range(1,16)}
def adj(g,p): return sum(dot(g[1<<i],p)<<i for i in range(4))
def mask(xs):return sum(1<<p for p in xs)
reps=[]
for j,_,_,_,_,allowed,a,h in rows:
    if len(allowed)<7:continue
    g=next(g for g in GL if g[a]==1)
    hs={p:h[adj(g,p)] for p in range(1,16)}
    allowed={v:[g[b] for b in bs] for v,bs in allowed.items()}
    assignments=[]
    for vs in combinations(allowed,7):
        for bs in product(*(allowed[v] for v in vs)):
            if len(set(bs))==7:assignments.append(dict(zip(bs,vs)))
    byset={}
    for d in assignments:byset.setdefault(frozenset(d),[]).append(d)
    reps.append((j,byset,hs))
assert len(reps)==25
valid=set()
for j,byset,h in reps:
    for ls in byset:
        for g in send[1]:valid.add(mask([1]+[g[x] for x in ls]))
assert len(valid)==3416
to1={a:next(g for g in GL if g[a]==1) for a in range(1,16)}
survivors={mask(S) for S in combinations(range(1,16),8) if 1 in S and all(mask([to1[a][x] for x in S]) in valid for a in S)}
assert len(survivors)==3360
left=set(survivors);orbits=[]
while left:
    r=min(left); S=[x for x in range(1,16) if r>>x&1]
    orb={mask([g[x] for x in S]) for g in GL}
    assert (orb&survivors)<=left
    left-=orb;orbits.append(r)
assert orbits==[894,1530,1910,2034]
print('label census',len(valid),len(survivors),orbits)

def states(S,a):
    oth=[b for b in S if b!=a];out=set()
    for j,byset,h in reps:
        for g in send[a]:
            gi={g[b]:b for b in range(1,16)}
            loc=frozenset(gi[b] for b in oth)
            if loc not in byset:continue
            hs={p:h[adj(g,p)] for p in range(1,16)}
            hp=tuple(sorted(mask(p for p in range(1,16) if dot(a,p) and not dot(hs[p],u)) for u in range(1,16)))
            for d in byset[loc]:
                sm=tuple(mask(p for p in range(1,16) if dot(a,p) and not dot(hs[p],d[gi[b]])) for b in oth)
                assert len(set(hp))==15 and len(set(sm))==7
                out.add((sm,hp))
    return sorted(out)

expect=[[88,83,83,83,83,56,18,18],[76,76,76,76,76,76,24,24],[61,61,61,54,54,61,54,54],[84,50,50,50,50,50,50,24]]
for m,e in zip(orbits,expect):
    S=[x for x in range(1,16) if m>>x&1]
    st=[states(S,a) for a in S]
    assert list(map(len,st))==e
    print(m,e)
    with open('eight_states_'+str(m)+'.txt','w') as f:
        print(*S,file=f)
        for ls in st:
            print(len(ls),file=f)
            for sm,hp in ls:print(*sm,*hp,file=f)
