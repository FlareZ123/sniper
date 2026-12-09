#!/usr/bin/env python3
"""Independent exact enumeration of prohibited high-star histogram families.
No external libraries. Symmetry: sort the distinguished high row's six nonstar
coordinates; for a second star-five row enumerate all unsorted compatible rows.
All rows have total 19 and nonstar coordinates <= 9-star.
"""
from itertools import product

def domain(s):
    return [v for v in product(range(10-s), repeat=6) if sum(v)==19-s]

def ok(s,x,t,y):
    return min(s,t)+sum(min(a,b) for a,b in zip(x,y))<=9

D={s:domain(s) for s in (4,5,6)}
P={s:[v for v in D[s] if list(v)==sorted(v)] for s in (4,5,6)}
print('domains', {s:len(D[s]) for s in D}, 'sorted', {s:len(P[s]) for s in P})

# An exact triangle detector in the compatibility graph on a small subdomain.
def triangle(v):
    n=len(v); adj=[0]*n
    for i,x in enumerate(v):
        for j in range(i):
            if ok(4,x,4,v[j]):
                adj[i]|=1<<j
    for i in range(n):
        b=adj[i]
        while b:
            l=b&-b;j=l.bit_length()-1;b-=l
            if adj[i]&adj[j]:
                return True
    return False

for s in (5,6):
    total=0; mx=0
    for h in P[s]:
        v=[x for x in D[4] if ok(s,h,4,x)]
        total+=len(v);mx=max(mx,len(v))
        assert not triangle(v), ('triangle',s,h)
    print('no 3 four rows with star',s,'sum filtered domains',total,'max',mx)
pairs=0
for x in P[5]:
    v=[z for z in D[4] if ok(5,x,4,z)]
    for y in D[5]:
        if ok(5,x,5,y):
            pairs+=1
            assert not any(ok(5,y,4,z) for z in v), ('two fives one four',x,y)
print('no 4 row with 2 five rows; ordered normalized five-pairs',pairs)
# The remaining prohibited types follow from the elementary deficit argument.
