#!/usr/bin/env python3
"""Exact finite cores for A78's n=10 symmetric boundary theorem.
No external solver. Every overlap assignment and perfect matching is enumerated.
"""
from itertools import combinations, product

N, B, T, M, K = 10, 3, 2, 4, 3
PROFILES = [(x,y,N-x-y) for x in range(N+1) for y in range(N-x+1)]
def residue(x):
    return tuple(0 if a == 0 else (a-1)%2+1 for a in x)
CLASSES = {}
for x in PROFILES:
    CLASSES.setdefault(residue(x), set()).add(x)

def graph(types):
    parent = {x:x for x in PROFILES}
    def root(x):
        while parent[x] != x:
            x = parent[x]
        return x
    def join(x,y):
        parent[root(x)] = root(y)
    for a,j,q in types:
        r,e,u = q+a-j, T-a-q, M-2+j-q
        assert min(r,e,u) >= 0 and r > 0
        L = [(3,1)]*q+[(1,3)]*r+[(3,3)]*e+[(1,1)]*u+[(2+2*a,2+2*j)]
        assert sum(x for x,y in L)==sum(y for x,y in L)==N
        for ass in product(range(K),repeat=len(L)):
            x = tuple(sum(w[0] for w,i in zip(L,ass) if i==h) for h in range(K))
            y = tuple(sum(w[1] for w,i in zip(L,ass) if i==h) for h in range(K))
            assert residue(x)==residue(y)
            join(x,y)
    out = {}
    for rho,states in CLASSES.items():
        groups = {}
        for x in states:
            groups.setdefault(root(x),set()).add(x)
        out[rho] = {frozenset(c) for c in groups.values()}
    return out

def expected(mode):
    out = {}
    for rho,states in CLASSES.items():
        conc = {x for x in states if sorted(x)==[2,2,6]}
        if rho == (2,2,2) and mode == 'EH':
            gs = [conc, states-conc]
        elif rho == (2,2,2) and mode == 'H':
            gs = [{x} for x in conc] + [states-conc]
        elif mode == 'H' and (sorted(rho)==[0,2,2] or sorted(rho)==[1,1,2]):
            i = rho.index(2)
            gs = [{x for x in states if x[i]>=6},{x for x in states if x[i]<6}]
        else:
            gs = [states]
        out[rho] = {frozenset(c) for c in gs}
    return out

def overlap_checks():
    types = []
    for a in range(3):
        for j in range(a+1):
            for q in range(T+1):
                r,e,u = q+a-j,T-a-q,M-2+j-q
                if min(r,e,u)>=0 and r>0:
                    types.append((a,j,q))
    E,H=(0,0,2),(1,1,1)
    assert len(types)==7 and E in types and H in types
    for ty in types:
        G=graph([ty])
        if ty not in (E,H):
            assert G==expected('all'),ty
    assert graph([H])==expected('H')
    assert graph([E,H])==expected('EH')
    print('7 overlap types; 5 fully connected, H exactly as stated, E+H exactly as stated')

# Explicit fixed subset of 27 packings; the other 2073 need not be used.
PACKS = '''012/345 012/346 012/347 012/348 012/349 013/245 013/246
016/234 016/345 016/347 016/457 016/458 016/459 017/346 026/345
026/358 026/458 027/134 035/246 035/268 056/248 078/349 126/357
126/358 126/359 156/238 289/567'''.split()
PAIRS=list(combinations(range(6),2))
PAIR_ID={p:i for i,p in enumerate(PAIRS)}
FULL=(1<<15)-1

def matchings(a):
    if not a:
        yield ()
    else:
        for j in a[1:]:
            for m in matchings([x for x in a[1:] if x!=j]):
                yield ((a[0],j),)+m

def pair_check():
    match=list(matchings(list(range(6))))
    assert len(match)==15
    incidence={}
    for p,s in enumerate(PACKS):
        a,b=[sum(1<<int(x) for x in z) for z in s.split('/')]
        assert a.bit_count()==b.bit_count()==3 and not a&b
        slots=[a,b]+[1<<i for i in range(10) if not ((a|b)>>i&1)]
        assert len(slots)==6 and sum(slots)==1023
        for mat in match:
            word=tuple(sorted(slots[i]|slots[j] for i,j in mat))
            mask=sum(1<<PAIR_ID[i,j] for i,j in mat)
            incidence.setdefault(word,[]).append((p,mask))
    def propagate(D):
        rounds=0
        while True:
            rounds+=1
            changed=False
            for word,rows in incidence.items():
                can0=all(D[p]&(FULL^mask) for p,mask in rows)
                can1=all(D[p]&mask for p,mask in rows)
                if not (can0 or can1):
                    return False,rounds,word
                if can0 and can1:
                    continue
                for p,mask in rows:
                    new=D[p]&(mask if can1 else FULL^mask)
                    assert new
                    if new!=D[p]:
                        D[p]=new
                        changed=True
            if not changed:
                return True,rounds,None
    D=[FULL]*len(PACKS)
    D[0]=1<<PAIR_ID[0,2] # mixed mark 012 and free vertex 6
    ok,rounds,_=propagate(D)
    assert ok
    # Second packing's free vertices are 5,7,8,9.
    remaining=[pair for i,pair in enumerate(PAIRS) if D[1]>>i&1]
    assert remaining==[(0,1),(0,2)],remaining
    print('27-packing core:',len(incidence),'distinct words; initial rounds',rounds,'branch domain',remaining)
    for mark in remaining:
        E=D.copy()
        E[1]=1<<PAIR_ID[mark]
        ok,rounds,word=propagate(E)
        assert not ok
        print('branch',mark,'contradiction after',rounds,'rounds at',word)

if __name__=='__main__':
    overlap_checks()
    pair_check()
