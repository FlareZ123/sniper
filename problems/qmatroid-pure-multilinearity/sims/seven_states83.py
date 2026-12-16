#!/usr/bin/env python3
from global_rows83 import run,span,dot
from itertools import product,combinations
from pathlib import Path
import sys
rows=run(sys.argv[1] if len(sys.argv)>1 else 'rank1reps.txt')
GL=[tuple(span([a,b,c,d])) for a in range(1,16) for b in range(1,16) if b!=a for c in range(1,16) if c not in (a,b,a^b) for d in range(1,16) if d not in span([a,b,c])]
assert len(GL)==20160
send={a:[g for g in GL if g[1]==a] for a in range(1,16)}
def adj(g,p): return sum(dot(g[1<<i],p)<<i for i in range(4))
def mask(xs):return sum(1<<p for p in xs)
reps=[]
for j,_,_,_,_,allowed,a,h in rows:
    if len(allowed)<6:continue
    g=next(g for g in GL if g[a]==1)
    hs={p:h[adj(g,p)] for p in range(1,16)}
    allowed={v:[g[b] for b in bs] for v,bs in allowed.items()}
    byset={}
    for vs in combinations(allowed,6):
        for bs in product(*(allowed[v] for v in vs)):
            if len(set(bs))==6:
                d=dict(zip(bs,vs));byset.setdefault(frozenset(d),[]).append(d)
    reps.append((j,byset,hs))
assert len(reps)==38
left={mask(S) for S in combinations(range(1,16),7)};orbits=[]
while left:
    r=min(left); S=[x for x in range(1,16) if r>>x&1]
    orb={mask([g[x] for x in S]) for g in GL};assert orb<=left
    left-=orb;orbits.append(r)
assert orbits==[254,382,830,862,1402,5546]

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
                assert len(set(hp))==15 and len(set(sm))==6
                out.add((sm,hp))
    return sorted(out)

expect=[[752]*7,[443]*6+[60],[492]+[274]*6,[438,438,340,248,248,248,248],[343,343,343,459,343,228,228],[240]*7]
for m,e in zip(orbits,expect):
    S=[x for x in range(1,16) if m>>x&1]
    st=[states(S,a) for a in S];assert list(map(len,st))==e
    with open('seven_states_'+str(m)+'.txt','w') as f:
        print(*S,file=f)
        for ls in st:
            print(len(ls),file=f)
            for sm,hp in ls:print(*sm,*hp,file=f)
    i=min(range(7),key=lambda j:len(st[j]));own=S[i];others=[b for b in S if b!=own]
    stab=[g for g in GL if g[own]==own and {g[b] for b in S}==set(S)]
    left=set(st[i]);representatives=[]
    while left:
        x=min(left);representatives.append(st[i].index(x));sm,hp=x;orb=set()
        for g in stab:
            inv={g[b]:b for b in range(1,16)}
            def transmask(v):return sum(1<<p for p in range(1,16) if v>>adj(g,p)&1)
            sm2=tuple(transmask(sm[others.index(inv[b])]) for b in others)
            hp2=tuple(sorted(transmask(v) for v in hp));orb.add((sm2,hp2))
        assert orb<=left;left-=orb
    assert len(representatives)=={254:12,382:3,830:38,862:128,1402:59,5546:11}[m]
    print(m,e,'stabilizer',len(stab),'state orbit count',len(representatives))
    Path(f'seven_sym_{m}.txt').write_text(str(i)+' '+str(len(representatives))+' '+' '.join(map(str,representatives))+'\n')
