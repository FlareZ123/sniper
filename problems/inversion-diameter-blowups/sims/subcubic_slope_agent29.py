from itertools import product

def full_rank(a, n):
    rows = [(a >> (i*n)) & ((1 << n)-1) for i in range(n)]
    r = 0
    for j in range(n):
        pivot = next((i for i in range(r,n) if (rows[i] >> j) & 1), None)
        if pivot is None:
            continue
        rows[pivot], rows[r] = rows[r], rows[pivot]
        for i in range(r+1,n):
            if (rows[i] >> j) & 1:
                rows[i] ^= rows[r]
        r += 1
    return r == n

S = {a for a in range(16) if full_rank(a,2)}
assert len(S) == 6
assert {a^b for a in S for b in S} == set(range(16))
# Normalize the 3 gains on a star of K4 to zero.
covered = set()
for x,y,z in product(S,repeat=3):
    for a,b,c in product(S,repeat=3):
        covered.add((x^y^a,x^z^b,y^z^c))
assert len(covered) == 16**3
# Fixed-image/fixed-row rank-one coset claims.
for u in range(1,4):
    U = {sum((((u>>i)&1)*((v>>j)&1))<<(2*i+j)
             for i in range(2) for j in range(2)) for v in range(4)}
    V = {(a&1)|((a&2)<<1)|((a&4)>>1)|(a&8) for a in U}
    for W in [U,V]:
        assert len(W) == 4 and W.isdisjoint(S)
        for p in range(16):
            X = {p^w for w in W}
            assert len(X&S) == (0 if p in W else 2)
            assert bool({p^w for w in W-{0}}&S) == (p not in W)
# Three-shift property in dimension 3; normalize shift zero and diagonalize second.
G3 = {a for a in range(512) if full_rank(a,3)}
assert len(G3) == 168
for r in range(4):
    d = sum(1 << (4*i) for i in range(r))
    T = {x for x in G3 if x^d in G3}
    assert {x^y for x in T for y in G3} == set(range(512))
print("PASS: GL(2,2) two translates, all 4096 normalized K4 gain tuples, rank-one coset claims, and three translates in dimension 3.")
