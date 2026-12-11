#!/usr/bin/env python3
"""Finite diagnostics for binary 3-dimensional derivative relations."""
from collections import Counter
from itertools import product

def rank(xs):
    b = {}
    for x in xs:
        while x:
            i = x.bit_length()-1
            if i in b: x ^= b[i]
            else: b[i] = x; break
    return len(b)

def cols(a): return tuple((a>>(3*i))&7 for i in range(3))
def mul(a,x):
    c=cols(a)
    return (c[0] if x&1 else 0) ^ (c[1] if x&2 else 0) ^ (c[2] if x&4 else 0)
def wedge(x,y):
    return sum((((x>>i&1)*(y>>j&1))^((x>>j&1)*(y>>i&1)))<<k for k,(i,j) in enumerate(((0,1),(0,2),(1,2))))
I=1|(2<<3)|(4<<6)
inv=[rank(cols(a))==3 for a in range(512)]
rfs=[tuple(wedge(x,mul(a,x)) for x in range(1,8)) for a in range(512)]
counts=Counter()
for F,G in product(range(512),repeat=2):
    odd=sum(inv[a] for a in (I,F,G,I^F,I^G,F^G,I^F^G))&1
    if not odd: continue
    ind=rank((*rfs[F],*rfs[G]))
    pair=rank(x|(y<<3) for x,y in zip(rfs[F],rfs[G]))
    counts[ind,pair]+=1
    assert ind>=3,(F,G,ind,pair)
    assert pair>=3,(F,G,ind,pair)
print('all 262144 matrix pairs; odd determinant parity by (individual relation rank,paired relation rank):',sorted(counts.items()))

# Test normalized epimorphism parity and determinant-weighted cancellation.
# Each primary parity table is indexed by the eight characters (including 0).
# Heights and prime groups may repeat; source multiplicity parities at separate
# heights can be arbitrary (add even summands to enforce monotonicity).
import random
from math import prod
rng=random.Random(1370313)

def moment(m):
    z=0
    for x,b in enumerate(m):
        if b&1: z ^= x
    return z

def pweight(rows,fs):
    for t,(ell,h,m) in enumerate(rows):
        if not ((m[fs[t]]+sum(rows[i][0]==ell and fs[i]==fs[t] for i in range(t)))&1): return 0
    return 1

def projected_rows(cols,fs):
    out=[0,0,0]
    for c,f in zip(cols,fs):
        for i in range(3):
            if c>>i&1: out[i]^=f
    return out

def parity_sum(rows,cols):
    return sum(pweight(rows,fs) for fs in product(range(8),repeat=len(rows)) if rank(projected_rows(cols,fs))==3)&1

def sample_table(plane):
    while True:
        m=[rng.randrange(2) for _ in range(8)]
        if moment(m) in plane: return m

def sample_rows(k,plane):
    keys=sorted([(rng.choice([3,7,11]),rng.randrange(1,4)) for _ in range(k)],key=lambda p:(p[0],-p[1]))
    tabs={key:sample_table(plane) for key in set(keys)}
    return [(ell,h,tabs[ell,h]) for ell,h in keys]

count=0
for _ in range(36):
    a,b=rng.sample(range(1,8),2); plane={0,a,b,a^b}
    for k in (3,4,5):
        rows=sample_rows(k,plane)
        cols=[1,2,4]+[rng.randrange(8) for _ in range(k-3)]
        rng.shuffle(cols)
        assert parity_sum(rows,cols)==0,(rows,cols)
        count+=1
print('deficient-moment forest cancellation:',count,'randomized complete row-label sums PASS')

# The transposition cancellation requires a pair of rows of the same height
# and prime, adjacent in sorted order. Enumerate all unordered pair lifts.
for _ in range(120):
    a,b=rng.sample(range(1,8),2); plane={0,a,b,a^b}
    key=(rng.choice([3,7,11]),rng.randrange(1,4))
    keys=[key,key]+[(rng.choice([3,7,11]),rng.randrange(1,4)) for _ in range(2)]
    order=sorted(range(4),key=lambda i:(keys[i][0],-keys[i][1],i))
    tabs={key:sample_table(plane) for key in set(keys)}
    rows=[(*keys[i],tabs[keys[i]]) for i in order]
    p=0
    for x in range(8):
        for y in range(x+1,8):
            for u,v in product(range(8),repeat=2):
                if rank((x^y,u,v))==3:
                    fs=(x,y,u,v); p^=pweight(rows,tuple(fs[i] for i in order))
    assert p==0,(keys,tabs)
print('single-swap mod-four cancellation: 120 randomized complete unordered-lift sums PASS')

for _ in range(500):
    k=rng.randrange(1,6)
    keys=sorted([(rng.choice([3,5,7,11,13]),rng.randrange(1,4)) for _ in range(k)],key=lambda p:(p[0],-p[1]))
    shapes={(ell,f):[rng.randrange(1,4) for _ in range(rng.randrange(5))] for ell in set(x[0] for x in keys) for f in range(8)}
    fs=[rng.randrange(8) for _ in keys]
    exact=1;rows=[]
    for t,((ell,h),f) in enumerate(zip(keys,fs)):
        M=[sum(g>=h for g in shapes[ell,x]) for x in range(8)]
        S=sum(min(g,h) for g in shapes[ell,f])
        earlier=sum(keys[i][0]==ell and fs[i]==f for i in range(t))
        exact*=ell**(S-M[f])*(ell**M[f]-ell**earlier)
        rows.append((ell,h,M))
    assert exact%(1<<k)==0
    assert (exact>>k)&1==(0 if any(ell%4==1 for ell,h in keys) else pweight(rows,fs))
print('exact epimorphism-factor normalization: 500 randomized primary profiles PASS')

# Nonvacuous full-rank control: three independent one-point moment tables.
rows=[(3,1,[int(x==a) for x in range(8)]) for a in (1,2,4)]
assert parity_sum(rows,[1,2,4])==1
print('full-rank control PASS')
