#!/usr/bin/env python3
"""Exhaustive local extension gates for the bull. Python 3, standard library."""
from itertools import combinations as choose, combinations_with_replacement as multi, permutations
from collections import defaultdict

P = tuple(choose(range(5), 2))
BULL = frozenset(sum(1 << P.index(tuple(sorted((p[i], p[j])))) for i,j in
                     ((0,1),(0,2),(1,2),(0,3),(1,4))) for p in permutations(range(5)))
BASE = {(0,2),(0,5),(0,9),(1,3),(1,7),(1,8),(2,5),(2,6),(3,4),
        (3,8),(4,6),(4,8),(4,9),(5,6),(5,9),(6,7),(7,8),(7,9)}
D = (0,1,2,3,4,6,7,9)
TARGET = {(0,6),(0,9),(1,4),(1,7),(2,6),(2,9),(3,4),(3,7)}

def graph(f):
    return BASE | ({(5,8)} if f else set())

def edge(F, u, v):
    return int(tuple(sorted((u,v))) in F)

def bullmask(F, S):
    return sum(edge(F,S[i],S[j]) << q for q,(i,j) in enumerate(P))

def clone(F,z,i):
    return all((z >> j & 1) == edge(F,i,j) for j in range(10) if j != i)

def bit(k,u,v):
    if u>v: u,v=v,u
    if v<10: return None
    if u<10: return 10*(v-10)+u
    return 10*k+tuple(choose(range(10,10+k),2)).index((u,v))

def pattern(F,k,S,flip=None):
    """All (unknown-mask, required bits, five-set, bull mask) realizations."""
    fixed=0; val=0; unk=[]
    for q,(i,j) in enumerate(P):
        u,v=S[i],S[j];b=bit(k,u,v)
        if b is None:
            fixed|=1<<q
            val|=(edge(F,u,v)^int((u,v)==flip))<<q
        else: unk.append((q,b))
    mask=sum(1<<b for q,b in unk)
    for bm in sorted(BULL):
        if bm&fixed==val:
            yield (mask,sum((bm>>q&1)<<b for q,b in unk),S,bm)

def clauses(F,k,mink=1,maxk=None,flip=None,required=None):
    if maxk is None: maxk=k
    out={}
    for S in choose(range(10+k),5):
        ne=sum(v>=10 for v in S)
        if not mink<=ne<=maxk or (required is not None and not set(required)<=set(S)):
            continue
        for row in pattern(F,k,S,flip): out.setdefault(row[:2],row)
    return sorted(out.values())

def matches(x,row):
    return x&row[0]==row[1]

def allowed_profiles(F):
    cs=clauses(F,1)
    return [z for z in range(1024) if not any(matches(z,c) for c in cs)]

def splitter(F, E, i,t):
    # WLOG new x sees original i but not duplicate 10; its row on 0..9 is z.
    G=F | {(min(j,10),max(j,10)) for j in range(10) if j!=i and edge(F,i,j)}
    if t:G.add((i,10))
    good=[];bad=[];witness={}
    for z in E:
        if not(z>>i&1) or (z^(1<<i)) not in E: continue
        found=None
        for a,b in choose([j for j in range(10) if j!=i],2):
            S=tuple(sorted((i,10,11,a,b)))
            Gx=G | {(j,11) for j in range(10) if z>>j&1}
            if bullmask(Gx,S) in BULL:
                found=S;break
        if found is None:
            assert clone(F,z,i),(i,t,z)
            good.append(z)
        else:bad.append(z);witness[z]=found
    assert len(good)==1
    return good,bad,witness

def encoded(ext,e):
    return sum(z<<(10*j) for j,z in enumerate(ext)) | e<<(10*len(ext))

def full_gate(F,E):
    counts=[];w={p:set() for p in TARGET}
    for k in (1,2,3):
        valid=0
        bad=clauses(F,k,mink=2)
        wc={p:clauses(F,k,mink=k,maxk=k,flip=p,required=p) for p in TARGET}
        groups=defaultdict(set)
        for m,v,*_ in bad: groups[m].add(v)
        for ext in multi(E,k):
            c=frozenset(i for z in ext for i in D if clone(F,z,i))
            for e in range(1<<(k*(k-1)//2)):
                x=encoded(ext,e)
                if any((x&m) in vs for m,vs in groups.items()):continue
                valid+=1
                for p,rows in wc.items():
                    if any(matches(x,r) for r in rows):
                        assert set(p)&c,(p,ext,e)
                        w[p].add(c)
        counts.append(valid)
    for p,s in w.items():
        minimal={a for a in s if not any(b<a for b in s)}
        assert minimal=={frozenset([p[0]]),frozenset([p[1]])},(p,minimal)
    return counts

def run():
    assert len(BULL)==60
    B={(0,1),(0,2),(1,2),(0,3),(1,4)}
    assert all(any(len({edge(B,v,u) for u in A})>1 for v in set(range(5))-set(A)) for s in (2,3,4) for A in choose(range(5),s))
    for f in (0,1):
        F=graph(f);assert all(bullmask(F,S) not in BULL for S in choose(range(10),5))
        assert all(not any(bullmask(F^ {p},S) in BULL for S in choose(range(10),5) if set(p)<=set(S)) for p in TARGET)
        assert all(any(edge(F,i,k)!=edge(F,j,k) for k in range(10) if k not in (i,j)) for i,j in choose(D,2))
        E=allowed_profiles(F)
        print('free',f,'profiles',len(E),E)
        for i in D:
            for t in (0,1):
                good,bad,_=splitter(F,E,i,t)
                print('splitter',i,t,'good',good,'excluded',bad)
        c=full_gate(F,E)
        print('free',f,'valid extension counts',c,'all eight endpoint gates PASS')
        assert (len(E),c)==((30,[30,533,7552]) if f==0 else (28,[28,469,6335]))
    print('PASS: all 32 splitter and 16 endpoint gates, including sharp singleton supports.')

if __name__=='__main__':run()
