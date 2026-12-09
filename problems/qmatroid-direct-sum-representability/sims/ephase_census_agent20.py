#!/usr/bin/env python3
"""Exact scalar-phase/lift obstruction for compatible F5 three-space cores.
E=F5[t]/(t^3+t^2+1). All arithmetic by polynomial reduction.
No external dependencies. See companion manuscript for orbit coverage and proof.
"""
from collections import Counter
from itertools import product
q=5; Q=q**3; n=q*q+q+1

def digits(x): return (x%5,x//5%5,x//25)
def enc(a): return sum((v%5)*5**i for i,v in enumerate(a))
d=[digits(x) for x in range(Q)]
add=[[enc(tuple(a+b for a,b in zip(u,v))) for v in d] for u in d]
def pmul(u,v):
    z=[0]*5
    for i,a in enumerate(d[u]):
        for j,b in enumerate(d[v]): z[i+j]+=a*b
    for i in (4,3):
        z[i-3]-=z[i]; z[i-1]-=z[i]
    return enc(z[:3])
mul=[[pmul(x,y) for y in range(Q)] for x in range(Q)]
def power(x,k):
    z=1
    while k:
        if k&1: z=mul[z][x]
        x=mul[x][x]; k//=2
    return z
inv=[0]+[power(x,Q-2) for x in range(1,Q)]
assert all(mul[x][inv[x]]==1 for x in range(1,Q))
norm=[power(x,n) for x in range(Q)]
assert all(x<5 for x in norm)
frob=[power(x,q) for x in range(Q)]
proj=[0]+[min(mul[x][j] for j in range(1,q)) for x in range(1,Q)]
points=[x for x in range(1,Q) if proj[x]==x]
root={mul[frob[x]][inv[x]]:x for x in points}
assert len(points)==len(root)==n

def matrices():
    for s in range(1,q): yield (s,0,0,1)
    for a in range(1,Q):
        for s in range(1,q): yield (a,0,s,1)
    for b in range(1,Q):
        for s in range(1,q): yield (s,b,0,1)
    for a,s,d0 in product(range(Q),range(1,q),range(Q)):
        if mul[a][d0]!=s: yield (a,1,s,d0)

counts=Counter(); bad=Counter(); remaining=Counter(); opposite=Counter(); allclasses=0; allc=0
for a,b,c,d0 in matrices():
    assert mul[a][d0]!=mul[b][c]
    rank=6 if b==c==0 else (8 if b and c and norm[c]==norm[mul[4][b]] else 9)
    seen=Counter()
    for y in points:
        u=add[mul[a][frob[y]]][mul[b][y]]
        v=add[mul[c][frob[y]]][mul[d0][y]]
        if v:
            x=root.get(mul[u][inv[v]])
            if x is not None: seen[proj[mul[x][inv[v]]]]+=1
    mass=sum(seen.values()); allc+=mass; allclasses+=1
    if max(seen.values(),default=0)<=1:
        counts[rank,mass]+=1
        if a==d0==0: opposite[rank,mass]+=1
        elif rank!=6: remaining[rank,mass]+=1
    else:
        bad[rank,mass]+=1
assert allclasses==63000
assert allc==480500
assert sum(counts.values())==59310
assert sum(v for (r,c),v in counts.items() if r==6)==3
print('rank,compatible_core_direction_count,classes,excluded_lifts_per_class')
for (r,c),v in sorted(counts.items()): print(r,c,v,c*n*q**5,sep=',')
print('incompatible',sorted(bad.items()))
print('opposite',sorted(opposite.items()))
assert sum(remaining.values())==59303
for (r,c),v in sorted(remaining.items()): print('remaining',r,c,v)
for ranks in [(6,),(8,),(9,),(8,9),(6,8,9)]:
    m=sum(v for (r,c),v in counts.items() if r in ranks)
    cm=sum(c*v for (r,c),v in counts.items() if r in ranks)
    total=m*n*n*q**6
    excluded=cm*n*q**5
    print('ranks',ranks,'classes',m,'direction mass',cm,'total',total,'excluded',excluded,'survive',total-excluded)
for ranks in [(8,),(9,),(8,9)]:
    m=sum(v for (r,c),v in remaining.items() if r in ranks)
    cm=sum(c*v for (r,c),v in remaining.items() if r in ranks)
    total=m*n*n*q**6; excluded=cm*n*q**5
    print('residual ranks',ranks,'classes',m,'direction mass',cm,'total',total,'excluded',excluded,'survive',total-excluded)
assert sum(c*v for (r,c),v in remaining.items())==439704
assert sum(remaining.values())*n*n*q**6==890471609375
assert 439704*n*q**5==42596325000
