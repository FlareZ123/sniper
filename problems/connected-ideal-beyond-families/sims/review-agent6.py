"""Independent replay of Agent22's exact comparability counterexample."""
from itertools import combinations
V = set(range(8))
edges = {frozenset(map(int,e)) for e in '06 07 15 17 26 35 37 45 46'.split()}
def connected(S):
    S = set(S)
    seen = {next(iter(S))}
    while True:
        enlarged = seen | {b for a in seen for b in S if frozenset((a,b)) in edges}
        if enlarged == seen:
            return seen == S
        seen = enlarged
def sets(k):
    return {frozenset(s) for s in combinations(V,k)}
C = {s for s in sets(4) if connected(s)}
D = sets(4)-C
order = [frozenset(map(int,e)) for e in '3457 3456 2456 1456 1457 1357 1345 0456 0467 0357 0367 0267 0246 0167 0157 0137'.split()]
assert set(order)==C and len(C)==16 and len(D)==54
for i,g in enumerate(order):
    ds = [h-g for h in order[:i]]
    U = set.union(set(),*(set(d) for d in ds if len(d)==1))
    assert all(d&U for d in ds)
for v,ss in enumerate('1345 0246 0137 0246 0137 0267 1357 2456'.split()):
    s = frozenset(map(int,ss))
    assert s in C and v not in s and all(frozenset((v,w)) not in edges for w in s)
steps = '135 145 015 125 345 035 067 235 357 367 157 057 045 025 245 457 567 267 037 347 027 024 012 013 246 023 236 136 346 016 167 047 247 137 234'.split()
for s in steps:
    e = frozenset(map(int,s))
    E = {t for t in D if e<=t}
    assert E
    N = set().union(*E)
    assert all(frozenset(t) in D for t in combinations(N,4)),(s,N)
    D -= E
assert not D
print('PASS: 16 connected generators, 54 disconnected circuits, 35 simplicial deletions, all 8 no-shedding witnesses, all 15 quotient transitions')
