#!/usr/bin/env python3
"""Finite atom and robust-core regression. Pure Python; no solver."""
from itertools import combinations, permutations, product

LABELS = frozenset(range(3))
PAIRS = tuple(map(frozenset, combinations(range(3), 2)))
ATOMS = []
for visited_set in PAIRS + (LABELS,):
    for t in range(1, len(visited_set)+1):
        for placement in product(range(t), repeat=len(visited_set)):
            if set(placement) != set(range(t)):
                continue
            blocks = tuple(frozenset(a for a, j in zip(sorted(visited_set), placement) if j==i) for i in range(t))
            ATOMS.append(blocks)

def visited(A): return frozenset.union(*A)
def node(A, l): return next(i for i, S in enumerate(A) if l in S)
def transfer(A, P, Q):
    S = visited(A)
    if P-S != Q-S: return False
    p = tuple(sorted(P & S)); q = tuple(sorted(Q & S))
    for qq in permutations(q):
        routes=[]
        for a,b in zip(p,qq):
            u,v=sorted((node(A,a),node(A,b)))
            routes.append(set(range(u,v+1)))
        if sum(map(len,routes)) == len(set().union(*routes)):
            return True
    return False

def step(A, states): return {Q for P in states for Q in PAIRS if transfer(A,P,Q)}
def is_triple(A): return visited(A)==LABELS
def is_total_pinch(A): return is_triple(A) and len(A)==1

def motifs():
    for A in ATOMS:
        if is_triple(A) and not is_total_pinch(A):yield (A,)
    for A,B in product(ATOMS,repeat=2):
        if not is_triple(A) and not is_triple(B) and visited(A)!=visited(B):yield (A,B)

atom_checks=motif_checks=0
for A in ATOMS:
    if is_total_pinch(A):continue
    for states in combinations(PAIRS,2):
        assert len(step(A,set(states)))>=2,(A,states)
        atom_checks+=1
    if is_triple(A):
        for P in PAIRS:
            out=step(A,{P})
            assert not out or len(out)>=2
            atom_checks+=1
for M in motifs():
    for P in PAIRS:
        states={P}
        for A in M:states=step(A,states)
        assert not states or len(states)>=2,(M,P,states)
        motif_checks+=1
print('atoms',len(ATOMS),'atom checks',atom_checks,'motif expansion checks',motif_checks)

def gadget(M, P):
    if len(M)==1:
        A=M[0]
        if len(A)==2:
            if len({node(A,l) for l in P})!=2:return None
            return 2,[(0,1)],tuple(node(A,l) for l in range(3)),(0,1)
        if len(A)!=3:return None
        spare=next(iter(LABELS-P)); z=node(A,spare)
        if z==1:return None
        active=[i for i in range(3) if i!=z]
        out=tuple(active.index(node(A,l) if l!=spare else 1) for l in range(3))
        return 2,[(0,1)],out,(0,1)
    A,B=M;S,T=visited(A),visited(B)
    a=next(iter(S-T));b=next(iter(S&T));c=next(iter(T-S))
    if c not in P:return None
    if len(B)==1:
        out=tuple(0 if l==a else 1 for l in range(3))
        return 2,[(0,1)],out,(0,1)
    out=tuple(0 if l==a else 2 if l==b else 1 for l in range(3))
    return 3,[(0,2),(2,1)],out,(0,1)

def build(L,LP,interior,R,RP):
    n,E,last,left=gadget(L,LP)
    E=list(E);last=list(last)
    for A in interior:
        E += [(n+i,n+i+1) for i in range(len(A)-1)]
        for l in visited(A):
            v=n+node(A,l)
            E.append((last[l],v));last[l]=v
        n+=len(A)
    m,F,ends,right=gadget(tuple(reversed(R)),RP)
    E += [(a+n,b+n) for a,b in F]
    E += [(last[l],n+ends[l]) for l in range(3)]
    return n+m,E,left+tuple(n+v for v in right)

def mincut_at_least(n,E,s,t,k):
    adj=[{} for _ in range(n)]
    for a,b in E:
        adj[a][b]=adj[a].get(b,0)+1
        adj[b][a]=adj[b].get(a,0)+1
    for _ in range(k):
        prev={s:None};Q=[s]
        for a in Q:
            if t in prev:break
            for b,c in adj[a].items():
                if c>0 and b not in prev:prev[b]=a;Q.append(b)
        if t not in prev:return False
        x=t
        while x!=s:
            a=prev[x];adj[a][x]-=1;adj[x][a]=adj[x].get(a,0)+1;x=a
    return True

def majority(n,E,roots,D):
    D=set(D);rem=set(range(n))-D;adj=[[] for _ in range(n)]
    for a,b in E:adj[a].append(b);adj[b].append(a)
    best=0
    while rem:
        x=rem.pop();q=[x];comp={x}
        for a in q:
            for b in adj[a]:
                if b in rem:rem.remove(b);q.append(b);comp.add(b)
        best=max(best,len(comp.intersection(roots)))
    return best>=4-len(D)

if __name__=='__main__':
    import random
    rng=random.Random(859)
    M=list(motifs());OK=[A for A in ATOMS if not is_total_pinch(A)]
    boundary_checks=0
    for A in M:
        for P in PAIRS:
            g=gadget(A,P)
            if g is not None:
                assert len(set(g[3]))==2
                boundary_checks+=1
        assert sum(gadget(A,P) is not None for P in PAIRS)>=2
    print('boundary options',boundary_checks)
    cut_checks=deletion_checks=0
    for case in range(1200):
        L=M[case%len(M)];R=rng.choice(M);mid=rng.choice(M)
        LP=rng.choice([P for P in PAIRS if gadget(L,P) is not None]);RP=rng.choice([P for P in PAIRS if gadget(tuple(reversed(R)),P) is not None])
        interior=tuple(rng.choices(OK,k=rng.randrange(3)))+mid+tuple(rng.choices(OK,k=rng.randrange(3)))
        n,E,roots=build(L,LP,interior,R,RP)
        aug=E+[(n,roots[i]) for i in range(2)]+[(n+1,roots[i]) for i in range(2,4)]
        for v in range(1,n):
            assert mincut_at_least(n,E,0,v,2),(L,LP,interior,R,RP,'internal')
            assert mincut_at_least(n+2,aug,0,v,3),(L,LP,interior,R,RP,'anchored')
            cut_checks+=2
        for h in range(4):
            for D in combinations(range(n),h):
                assert majority(n,E,roots,D),(L,LP,interior,R,RP,D)
                deletion_checks+=1
    print('core cases 1200, cut checks',cut_checks,'deletion checks',deletion_checks)
