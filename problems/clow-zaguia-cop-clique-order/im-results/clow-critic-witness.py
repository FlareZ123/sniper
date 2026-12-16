"""Independent exact one-turn invariant check for the 39-vertex witness."""
from collections import Counter
from itertools import combinations_with_replacement

D = {0, 1, 3, 9}
v = 13
assert Counter((x-y)%v for x in D for y in D if x != y) == Counter(range(1,v))
assert max(Counter((x+y)%v for x in D for y in D).values()) == 2
n = 3*v
N = [0]*n
for i in range(3):
    for x in range(v):
        a = i*v+x
        for y in range(v):
            N[a] |= 1 << (i*v+y)  # closed neighborhoods
        for t in D:
            b = ((i+1)%3)*v+(x+t)%v
            N[a] |= 1 << b
            N[b] |= 1 << a
assert all(row.bit_count()==21 for row in N)
assert all(bool(N[a]>>b&1)==bool(N[b]>>a&1) for a in range(n) for b in range(n))

def bits(mask):
    while mask:
        t=mask&-mask
        yield t.bit_length()-1
        mask ^= t

allv=(1<<n)-1
P=list(combinations_with_replacement(range(n),2))
safe={(a,b): allv & ~(N[a]|N[b]) for a,b in P}
assert all(safe.values())
reach={}
for pair,mask in safe.items():
    reach[pair]=0
    for r in bits(mask):
        reach[pair] |= N[r]
# A robber in safe[old] cannot be caught on this cop turn.  For every
# legal destination pair new, reach[new] is exactly the robber vertices
# with an adjacent-or-equal safe response.  Intersecting proves invariance.
moves=0
for a,b in P:
    dest={tuple(sorted((x,y))) for x in bits(N[a]) for y in bits(N[b])}
    for pair in dest:
        assert safe[a,b] & ~reach[pair] == 0
        moves+=1
print(f'vertices={n}; cop_pairs={len(P)}; safe_states={sum(s.bit_count() for s in safe.values())}; legal_pair_moves={moves}; invariant PASS')
