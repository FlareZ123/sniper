#!/usr/bin/env python3
"""Exact standard-library certificate for the 25-vertex diameter-two witness."""
from itertools import combinations

P = [list(range(4*i,4*i+4)) for i in range(3)]
H = [list(range(12+4*i,16+4*i)) for i in range(3)]
marks = [{P[0][0]}, {P[1][0]}, set(P[2][:2])]
z = 24
N = [0]*25

def edge(u,v):
    assert u != v
    N[u] |= 1 << v
    N[v] |= 1 << u

for clique in P+[sum(H,[])+[z]]:
    for u,v in combinations(clique,2):
        edge(u,v)
for i in range(3):
    j = (i+1)%3
    for h,v in zip(H[i],P[j]):
        edge(h,v)
        for u in P[i]:
            if not (u in marks[i] and v in marks[j]):
                edge(h,u)
for markset in marks:
    for u in markset:
        edge(z,u)

V = (1 << len(N))-1

def independent_number(mask):
    if not mask:
        return 0
    u = (mask & -mask).bit_length()-1
    return max(independent_number(mask & ~(1<<u)),
               1+independent_number(mask & ~((1<<u)|N[u])))

def dominates2(S):
    once = twice = selected = 0
    for v in S:
        twice |= once & N[v]
        once |= N[v]
        selected |= 1<<v
    return twice | selected == V

assert all((N[u] >> v)&1 or N[u]&N[v]
           for u,v in combinations(range(25),2))
assert not ((N[0]>>4)&1)
assert independent_number(V)==4
local = [independent_number(a) for a in N]
assert local[z]==4 and max(local[:z])<=3
# Monotonicity means ruling out all 5-subsets excludes all smaller sizes.
count=0
for S in combinations(range(25),5):
    assert not dominates2(S),S
    count+=1
S=[h for i in range(3) for h,v in zip(H[i],P[(i+1)%3])
   if v not in marks[(i+1)%3]]
S=[next(h for h in H[i] if h in S) for i in range(3)] + [next(h for h in reversed(H[i]) if P[(i+1)%3][H[i].index(h)] not in marks[(i+1)%3]) for i in range(3)]
assert len(set(S))==6 and dominates2(S)
print(f'n=25 alpha=4 gamma2=6 diameter=2 lambda_max=4 X={[z]}')
print(f'{count} five-subsets rejected; six-set={sorted(S)}')
