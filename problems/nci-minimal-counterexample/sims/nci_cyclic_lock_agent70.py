"""Independent exact sanity certificate for the cyclic-lock witness.

Pure Python 3; no search over 2**27 traces is needed. The linear invariant
and three-group first-entry obstruction are checked on their entire finite
local/quotient domains; see the manuscript for the universal argument.
"""
from itertools import combinations, product

# A point's local index is (part, position); a source u=(i,a,b)
# uses its part and position as the two offsets in the next group.
V = frozenset(product(range(3), repeat=3))
points = {frozenset([x]) for x in V}
owner = {}
for i,j,z,w in product(range(3), repeat=4):
    x, y = (i,j,z), (i,(j+1)%3,w)
    e = frozenset([x,y])
    assert e not in owner
    owner[e] = x
blocks = {}
for u in sorted(V):
    i,a,b = u
    h = (i+1)%3
    for z in range(3):
        B = frozenset([u,(h,0,z),(h,1,(z+a)%3),(h,2,(z+b)%3)])
        assert B not in blocks
        blocks[B] = u
E = set(owner)
L = {frozenset(),V} | points | E | set(blocks)
assert (len(V),len(E),len(blocks),len(L)) == (27,81,81,191)
# Intersection closure gives the reverse-inclusion lattice.
assert all(A & B in L for A,B in product(L,repeat=2))
# Every represented set is the closure of its points; closure is the
# intersection of all represented supersets (meet in reverse inclusion).
for A in L:
    supersets = [B for B in L if A <= B]
    assert frozenset.intersection(*supersets) == A
for B,u in blocks.items():
    marks = B - {u}
    assert {e for e in E if e <= B} == {frozenset(p) for p in combinations(marks,2)}
    assert all(sum(owner[e] == x for e in E if e <= B and x in e)==1 for x in marks)
    for x in marks:
        assert sum({u,x} <= C for C in blocks) == 1
# Every source is incident, as the isolated point, to exactly one block
# containing each member of its successor group.
for u in V:
    for x in V:
        if x[0] == (u[0]+1)%3:
            assert sum(v==u and x in B for B,v in blocks.items()) == 1
# Direct Mobius recurrence, independently of prescribed labels.
mu = {}
for A in sorted(L,key=lambda s: (len(s), sorted(s))):
    mu[A] = 1 if not A else -sum(v for B,v in mu.items() if B < A)
assert mu[V] == -55
assert {A for A in L if mu[A]==0} == set(blocks)
assert all(mu[A] == -1 for A in points)
assert all(mu[A] == 1 for A in E)
# Evaluate an actual legal unrestricted expression in sets of lattice vertices.
def ideal(A):
    assert A and mu[A] != 0
    return {B for B in L if A <= B}

def add(A,B):
    assert A.isdisjoint(B)
    return A|B

def sub(A,B):
    assert B<=A
    return A-B

D=ideal(V)
combined=set()
operations=0
for x in sorted(V):
    S=ideal(frozenset([x]))
    for e in sorted(E,key=lambda s:sorted(s)):
        if x not in e or owner[e] == x:
            continue
        if V not in S:
            S=add(S,D); operations+=1
        S=sub(S,ideal(e)); operations+=1
    if V in S:
        S=sub(S,D); operations+=1
    expected={frozenset([x])}|{e for e in E if owner[e]==x}|{B for B,u in blocks.items() if u==x}
    assert S==expected
    combined=add(combined,S); operations+=1
combined=add(combined,D); operations+=1
assert combined==L-{frozenset()}
# For a block with three mark bits, one unmarked bit, three pair bits,
# and a block bit: check the exact signed-leaf linear relation vanishes
# on ALL allowed principal ideals, not merely on selected states.
for B,u in blocks.items():
    marks=B-{u}
    pairs={e for e in E if e<=B}
    def linear(S):
        return sum(frozenset([x]) in S for x in marks)-(frozenset([u]) in S)-sum(e in S for e in pairs)+(B in S)
    assert all(linear(ideal(A))==0 for A in L if A and mu[A]!=0)
# In a state with u present and all marks absent, the invariant forces
# the block present; its addition would therefore be illegal.
local_states=0
for marks,u,pairs,b in product(product(range(2),repeat=3),range(2),product(range(2),repeat=3),range(2)):
    if sum(marks)-u-sum(pairs)+b==0:
        local_states+=1
        if u and not any(marks):
            assert b==1 and not any(pairs)
# The quotient reachability is an OVER-approximation: permit any change
# that preserves group occupancy; allow empty->occupied only if its
# predecessor is empty, and permit every deletion of occupancy.
seen={(0,0,0)}; stack=list(seen)
while stack:
    state=stack.pop()
    for i in range(3):
        if not state[i] and state[(i-1)%3]:
            continue
        nxt=tuple(1-v if j==i else v for j,v in enumerate(state))
        if nxt not in seen:
            seen.add(nxt); stack.append(nxt)
assert (1,1,1) not in seen and len(seen)==7
print(f'PASS: {len(L)} lattice vertices, Mobius bottom {mu[V]}, {operations} legal expression operations, {local_states} local invariant states, {len(seen)}/8 quotient states reachable')
