#!/usr/bin/env python3
"""Independent exact census of nonsaving states in the Fano incidence game."""
from collections import Counter, defaultdict
from itertools import permutations
from math import isqrt

Q=2
POINTS=range(1,8)
LINES=sorted({tuple(sorted((a,b,a^b))) for a in POINTS for b in POINTS if a!=b})
N=14
FULL=(1<<N)-1
NB=[]
for p in POINTS:
    NB.append((1<<(p-1)) | sum(1<<(7+i) for i,L in enumerate(LINES) if p in L))
for i,L in enumerate(LINES):
    NB.append((1<<(7+i)) | sum(1<<(p-1) for p in L))
COLS=[]
for p in POINTS:
    COLS.append([int(p==r) for r in POINTS]+[0])
for L in LINES:
    COLS.append([int(r in L) for r in POINTS]+[1])
PRIME=1000003 # every 8x8 0/1 minor has abs det <=8^4<PRIME
assert PRIME>8**4 and all(PRIME%d for d in range(2,isqrt(PRIME)+1))

def rank(mask):
    basis={}
    for k in range(N):
        if not (mask>>k)&1: continue
        v=COLS[k].copy()
        for i in range(8):
            if not v[i]: continue
            if i in basis:
                z=v[i]
                v=[(a-z*b)%PRIME for a,b in zip(v,basis[i])]
            else:
                z=pow(v[i],PRIME-2,PRIME)
                basis[i]=[a*z%PRIME for a in v]
                break
    return len(basis)

R=[0]*(1<<N)
F=[0]*(1<<N)
for u in range(1,1<<N):
    R[u]=rank(u)
    F[u]=1+min(max(F[u & ~NB[j]] for j in range(N) if NB[i]>>j&1)
               for i in range(N) if u>>i&1)

bad=[u for u in range(1,1<<N) if u.bit_count()>R[u] and F[u]==R[u]]
assert all(F[u]<=R[u] for u in range(1<<N))
def singleton_complete(u):
    return all(any((u & NB[j])==(1<<i) for j in range(N) if NB[i]>>j&1)
               for i in range(N) if u>>i&1)
assert all((F[u]==R[u])==singleton_complete(u)
           for u in range(1<<N) if u.bit_count()==R[u])
print('dependent nonsaving',len(bad),'allstate full value',F[FULL])
print('profiles',Counter((u.bit_count(),R[u],sum((u>>p)&1 for p in range(7))) for u in bad))

# GL(3,2) acts on nonzero binary vectors. Incidence duality follows the
# nonsingular dot-product polarity, whose image line is its orthogonal plane.
AUT=[]
lineidx={frozenset(L):7+i for i,L in enumerate(LINES)}
for a,b,c in permutations(POINTS,3):
    if c in {a,b,a^b}: continue
    vp={x: (a if x&1 else 0)^(b if x&2 else 0)^(c if x&4 else 0) for x in POINTS}
    pi=[vp[x]-1 for x in POINTS]+[lineidx[frozenset(vp[x] for x in L)] for L in LINES]
    AUT.append(pi)
assert len(AUT)==168
dual=[]
for p in POINTS:
    dual.append(lineidx[frozenset(x for x in POINTS if (p&x).bit_count()%2==0)])
for L in LINES:
    dual.append(next(p-1 for p in POINTS if all((p&x).bit_count()%2==0 for x in L)))
assert sorted(dual)==list(range(N))
AUT+= [[dual[x] for x in pi] for pi in AUT.copy()]
assert len({tuple(pi) for pi in AUT})==336

def act(u,pi):
    return sum(1<<pi[i] for i in range(N) if u>>i&1)

# Four explicit families. Their equality with the minimax census certifies
# the complete classification independently of the orbit display below.
circuits=set()
for i,L in enumerate(LINES):
    for j,M in enumerate(LINES):
        if i>=j: continue
        u=(1<<(7+i)) | (1<<(7+j)) | sum(1<<(p-1) for p in set(L)^set(M))
        circuits.update((u,act(u,dual)))
cycles=set()
for L in LINES:
    for p in L:
        removed=sum(1<<(x-1) for x in L) | sum(1<<(7+i) for i,M in enumerate(LINES) if p in M)
        cycles.add(FULL ^ removed)
stars={FULL ^ NB[i] for i in range(N)}
assert (len(circuits),len(cycles),len(stars))==(42,21,14)
assert set(bad)==circuits|cycles|stars|{FULL}
assert {(R[u],F[u]) for u in circuits}=={(5,5)}
assert {(R[u],F[u]) for u in cycles}=={(6,6)}
assert {(R[u],F[u]) for u in stars}=={(7,7)}
print('explicit four-family classification and independent-state criterion PASS')

# Check the displayed analytic Staller strategies. These establish the
# exceptional lower bounds without needing the full minimax table.
for u in circuits:
    for i in range(N):
        if u>>i&1:
            assert any((u & ~NB[j]).bit_count()==4 and singleton_complete(u & ~NB[j])
                       for j in range(N) if NB[i]>>j&1)
for u in cycles:
    for i in range(N):
        if u>>i&1:
            residual=u & ~NB[i]
            assert residual.bit_count()==5 and singleton_complete(residual)
for central in range(N):
    u=FULL ^ NB[central]
    for i in range(N):
        if not (u>>i&1): continue
        if (central<7)==(i<7):
            common=NB[central] & NB[i]
            assert common.bit_count()==1
            reply=common.bit_length()-1
            assert u & ~NB[reply] in cycles
        else:
            residual=u & ~NB[i]
            assert residual.bit_count()==6 and singleton_complete(residual)
assert all((FULL ^ NB[i]) in stars for i in range(N))
print('analytic exceptional Staller strategies PASS')

unseen=set(bad)
orbits=[]
while unseen:
    u=min(unseen)
    orb={act(u,pi) for pi in AUT}
    assert orb<=set(bad)
    unseen-=orb
    orbits.append((u,len(orb)))
print('orbits',len(orbits))
for u,n in orbits:
    ps=[p for p in POINTS if u>>(p-1)&1]
    ls=[L for i,L in enumerate(LINES) if u>>(7+i)&1]
    missing_ps=[p for p in POINTS if not(u>>(p-1)&1)]
    missing_ls=[L for i,L in enumerate(LINES) if not(u>>(7+i)&1)]
    print(dict(mask=u,orbit=n,size=u.bit_count(),rank=R[u],points=ps,lines=ls,
               missing_points=missing_ps,missing_lines=missing_ls))
