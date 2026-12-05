"""Exact rank-three rook boundary. Python stdlib only; no optimization oracle."""
from itertools import product

def leaves(t):
    if isinstance(t, str):
        return {t}
    a, b = map(leaves, t)
    assert a.isdisjoint(b)
    return a | b

def partitions(t, U):
    if not isinstance(t, str):
        a, b = map(leaves, t)
        yield a, b, U-a-b
        yield from partitions(t[0], U)
        yield from partitions(t[1], U)

def forest(E, labels):
    p = {v: v for v in labels}
    def root(v):
        while p[v] != v:
            v = p[v]
        return v
    for u, v in E:
        if labels[u] != labels[v]:
            x, y = root(u), root(v)
            if x == y:
                return False
            p[x] = y
    return True

def graph(pat):
    r = [i for i, (x, y) in enumerate(pat) for _ in range(x)]
    c = [i for i, (x, y) in enumerate(pat) for _ in range(y)]
    E = [(chr(97+i), chr(65+j)) for i, x in enumerate(r)
         for j, y in enumerate(c) if x != y]
    return E

# Outer routing tree on 5+5 terminals. Each inner-tree witness applies after
# sorting the three outer groups by (row count, column count), then naming
# rows a,...,e and columns A,...,E in group order.
outer = (('a','A'),(('B',('C',('b','c'))),('D',('E',('d','e')))))
W = {
 ((0,0),(1,1),(4,4)): ((((((((('a','b'),'c'),'d'),'e'),'A'),'B'),'C'),'D'),'E'),
 ((0,1),(1,0),(4,4)): ((((((((('a','b'),'c'),'d'),'e'),'A'),'B'),'C'),'D'),'E'),
 ((0,1),(2,0),(3,4)): ((((((('b','c'),'d'),'e'),'A'),'B'),'C'),('a','D')),
 ((0,1),(2,1),(3,3)): (((((('b','e'),('d',('c','A'))),'B'),'C'),('a','D')),'E'),
 ((1,0),(1,0),(3,5)): (((((((('b','c'),'d'),'e'),'A'),'B'),'C'),('a','D')),'E'),
 ((1,1),(2,2),(2,2)): (((((('c','e'),'A'),('d','B')),'C'),('b',('a','D'))),'E'),
}
# One typo-sensitive explicit witness; include final E.
W[((0,1),(2,0),(3,4))] = (W[((0,1),(2,0),(3,4))], 'E')
U = set('abcdeABCDE')
assert leaves(outer) == U
pats = {tuple(sorted((sum(v.islower() for v in p),sum(v.isupper() for v in p))
                     for p in P)) for P in partitions(outer,U)}
assert pats == set(W)
checks = 0
for pat,t in W.items():
    E = graph(pat)
    assert leaves(t) == U
    for P in partitions(t,U):
        assert forest(E,{v:i for i,p in enumerate(P) for v in p}), (pat,P)
        checks += 1
print('Q5,5 upper: 6 explicit inner routing trees;',checks,'forest bags')

# H* has row-group sizes 1,2,2 and col-group sizes 2,2,2, edges across
# different group labels. Enumerate all 3^11 ordered vertex assignments.
types = (0,1,1,2,2,3,3,4,4,5,5)
E = [(i,j) for i in range(5) for j in range(5,11) if types[i]%3 != types[j]%3]
S1=(0,2,0,1,0,2)
S2=(0,0,2,1,2,0)
patterns=set(); balanced=ok=0
for a in product(range(3),repeat=11):
    if max(a.count(i) for i in range(3))>5:
        continue
    balanced+=1
    if not forest(E, dict(enumerate(a))):
        continue
    ok+=1
    p = tuple(sorted(tuple(sum(a[v]==i and types[v]==t for v in range(11))
                           for t in range(6)) for i in range(3)))
    patterns.add(p)
    assert S1 in p or S2 in p
assert len(patterns)==9
print('H* lower:',balanced,'balanced assignments;',ok,'forest assignments;',len(patterns),'type patterns; all contain unsplittable S1/S2')
