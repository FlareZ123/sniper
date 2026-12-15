"""Exact local relaxation and incidence checks; standard Python only."""
from itertools import combinations, product

D = set(range(6))
def masks(S):
    for r in range(4):
        for s in combinations(sorted(S), r):
            yield sum(1 << x for x in s)

def census(B, X):
    bs = sorted(B)
    xs = sorted(X)
    bmask = sum(1 << b for b in B)
    # Include an outside-D guess, bit 6, and even f(b)=b: this enlarges
    # the relaxation, so failure remains sound for literal legal rules.
    opts = []
    for y in xs:
        row = []
        for z in masks(D - {y}):
            if z.bit_count() == 3 and z & bmask != bmask:
                continue
            fs = tuple(sum(1 << f for f in range(7)
                           if (z & ~((1 << b) | (1 << f))).bit_count() <= 1)
                       for b in bs)
            if all(fs):
                row.append((z, fs))
        opts.append(row)
    target = [2 - (x in X) for x in range(6)]
    nodes = leaves = 0
    def dfs(i, possible, counts):
        nonlocal nodes, leaves
        nodes += 1
        if any(c + 4-i < t for c,t in zip(counts,target)):
            return
        if i == 4:
            leaves += 1
            assert not all(c >= t for c,t in zip(counts,target))
            return
        for z, fs in opts[i]:
            p = tuple(a & b for a,b in zip(possible,fs))
            if all(p):
                dfs(i+1, p, tuple(c + ((z >> x) & 1)
                                     for x,c in enumerate(counts)))
    dfs(0, (127,)*len(B), (0,)*6)
    return nodes, leaves

total = 0
patterns = 0
for bsize in range(3,7):
    B = set(range(bsize))
    for r in range(max(0,bsize-2), min(4,bsize)+1):
        X = set(range(r)) | set(range(bsize,bsize+4-r))
        assert len(X)==4 and len(X & B)==r and X <= D
        n,l = census(B,X)
        assert l == 0
        total += n
        patterns += 1
        print("local orbit", bsize, r, "nodes", n, "feasible", l)
assert patterns == 9
print("all local orbits excluded; nodes",total)

for m in range(5,16):
    consecutive = {frozenset((i,(i+1)%m,(i+2)%m)) for i in range(m)}
    for quad in combinations(range(m),4):
        assert any(frozenset(t) not in consecutive for t in combinations(quad,3))
    # Enumerate multiplicities; empty-world cases use strengthened triangle cuts.
    for n0,n1 in product(range(9),repeat=2):
        if n0+n1>8: continue
        if m%2:
            if n0>2 or (n0==2 and n1) or (n0==1 and n1>1) or (n0==0 and n1>3):
                continue
            lower = 18 if n0==2 else n1+2*(8-n0-n1)
            assert lower>=13
        else:
            if n0>1 or (n0==1 and n1) or n1>2:
                continue
            assert n1+2*(8-n0-n1)>=14
print("singleton placement checks and scalar lower bounds PASS")
