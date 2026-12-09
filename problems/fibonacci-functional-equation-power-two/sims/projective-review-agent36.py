#!/usr/bin/env python3
"""Independent P2548 finite certificate; projective slope/coset states."""
from collections import Counter
from math import isqrt

p, q, m = 3571, 17, 210
assert all(p % d for d in range(2, isqrt(p)+1))
assert p-1 == q*m
# Enumerate cyclic powers; a full cycle proves the chosen generator.
for g in range(2,p):
    logs = [-1]*p
    z = 1
    for k in range(p-1):
        if logs[z] != -1: break
        logs[z] = k
        z = z*g % p
    else:
        assert z == 1 and min(logs[1:]) == 0
        break
else: raise AssertionError('no primitive root')
assert logs[p-1] % m == m//2
roots = [r for r in range(p) if (r*r-r-1)%p == 0]
assert len(roots)==2
from math import gcd
assert sorted((p-1)//gcd(p-1,logs[r]) for r in roots)==[17,34]
# Nonzero quotient point: (slope t, log of first coordinate modulo m).
# Infinity has first coordinate zero, and instead uses the second coordinate.
# Map is (t,c) -> (1+1/t,c+log(t)) for finite t != 0.
next_slope = [p]+[(1+pow(t,-1,p))%p for t in range(1,p)]+[1]
shift = [0]+[logs[t]%m for t in range(1,p)]+[0]
n = (p+1)*m
seen = bytearray(n)
cycles = Counter(); good = Counter(); mixed = []; pure = Counter()
for start in range(n):
    if seen[start]: continue
    i=start; size=0; mask=0; valid=True
    while not seen[i]:
        seen[i]=1; size+=1
        t,c=divmod(i,m)
        if t==p or mask>>c&1: valid=False
        mask |= 1<<c
        i=next_slope[t]*m+(c+shift[t])%m
    assert i==start
    cycles[size]+=1
    if not valid: continue
    assert mask.bit_count()==size
    good[size]+=1
    if size==34: mixed.append(mask)
    else: pure[mask]+=1
assert sum(seen)==n and sum(k*v for k,v in cycles.items())==n
assert pure==Counter({**{1<<i:1 for i in range(m)}, **{(1<<i)|(1<<(i+m//2)):1 for i in range(m//2)}})
assert len(mixed)==len(set(mixed))
print('generator',g,'roots',roots,'quotient states',n+1,'cycle lengths incl origin',dict(cycles+Counter({1:1})))
print('admissible nonorigin cycles',dict(good),flush=True)
# Undirected full adjacency, not forward clique recursion. Each edge and
# triangle is counted using symmetric incidences; K4 impossibility follows
# from the absence of a fourth common neighbor of any triangle.
M=len(mixed)
adj=[0]*M
for i,a in enumerate(mixed):
    for j in range(i):
        if not a&mixed[j]:
            adj[i] |= 1<<j
            adj[j] |= 1<<i
def indices(bits):
    while bits:
        bit=bits&-bits
        yield bit.bit_length()-1
        bits-=bit

lo=(1<<(m//2))-1
def weight(mask):
    h=((mask&lo)|(mask>>(m//2))).bit_count()
    return 1<<(m//2-h)
count=[1,M,0,0]; sums=[weight(0),sum(map(weight,mixed)),0,0]
for i in range(M):
    for j in indices(adj[i]):
        ab=mixed[i]|mixed[j]
        count[2]+=1; sums[2]+=weight(ab)
        for k in indices(adj[i]&adj[j]):
            assert not (adj[i]&adj[j]&adj[k]), 'K4 exists'
            count[3]+=1; sums[3]+=weight(ab|mixed[k])
for j,d in ((2,2),(3,6)):
    assert count[j]%d==sums[j]%d==0
    count[j]//=d; sums[j]//=d
print('collection counts',count,'weighted residues',[v%q for v in sums])
print('exact weighted sums',sums,'total',sum(sums),'residue',sum(sums)%q)
assert sum(sums)%q not in {pow(2,k,q) for k in range(q-1)}
