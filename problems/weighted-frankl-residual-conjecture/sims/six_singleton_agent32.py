"""Exact diagnostics for the residual-six singleton-core theorems (stdlib only)."""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb, prod
from random import Random

V = range(6)
E = list(combinations(V, 2))
EB = {e: 1 << i for i, e in enumerate(E)}
Q = list(combinations(V, 4))
inc = {v: sum(EB[e] for e in E if v in e) for v in V}
quad = []
for q in Q:
    mask = sum(EB[e] for e in combinations(q, 2))
    quad.append((q, [inc[v] & mask for v in q]))

# Complement generators: s missing points of 5-sets (fixed by symmetry),
# a graph of missing pairs of 4-sets, and full-set bit f.
count = 0
neg = []
for s in range(7):
    mandatory = sum(EB[e] for e in combinations(range(s), 2))
    free = ((1 << 15) - 1) ^ mandatory
    subset = free
    while True:
        graph = subset | mandatory
        a = graph.bit_count()
        b = sum(all(v < s or graph & i for v, i in zip(q, qs))
                for q, qs in quad)
        for f in (0, 1):
            count += 1
            delta = 15 + b - a - 2*s - 3*f
            if delta < 0:
                neg.append((s, graph, b, f, delta))
        if subset == 0:
            break
        subset = (subset - 1) & free
clique = lambda vertices: sum(EB[e] for e in combinations(vertices, 2))
expected = {(4, clique(range(4)), 1, 1, -1),
            (4, clique(range(5)), 5, 1, -1),
            (4, clique([0,1,2,3,5]), 5, 1, -1),
            (5, clique(range(5)), 5, 1, -3)}
assert set(neg) == expected and len(neg) == 4
print('PASS high-layer profiles:', count, 'negative minimal profiles:', len(neg))

base = frozenset([0] + [1 << i for i in V])
bad = []
for p in V:
    core = 1 << p
    star = frozenset(i for i in range(64) if i & core)
    leafpairs = [(1<<i)|(1<<j) for i,j in combinations([i for i in V if i != p], 2)]
    for t in range(3):
        for extra in combinations(leafpairs, t):
            bad.append(('S'+str(t), core, base | star | frozenset(extra)))
    for q in V:
        if q != p:
            bad.append(('M', core, base | (star - {63 ^ (1<<q)})))
for p, q in E:
    core = (1<<p)|(1<<q)
    bad.append(('P', core, base | frozenset(i for i in range(64) if i & core == core)))
assert len(bad) == len({H for _,_,H in bad}) == 381
for typ, C, H in bad:
    assert all(a & b in H for a in H for b in H)
    h = [len(H)-2*sum(bool(a & (1<<i)) for a in H) for i in V]
    assert sum(h) == {'S0':-6,'S1':-4,'S2':-2,'M':-2,'P':-2}[typ]
    assert sum(h[i] for i in V if not C & (1<<i)) >= 20
print('PASS negative local sections:', dict(Counter(typ for typ,_,_ in bad)))

# Fixed common intersection K, by permutation symmetry; exact linear relaxation.
mins = defaultdict(lambda: 1000)
exceptions = 0
for t in (4,5):
    K = (1<<t)-1
    for typ, C, H in bad:
        R = frozenset(a for a in H if a & K == a)
        W = 63 ^ (C & K)
        q = W.bit_count()
        mandatory = R | base
        allowed = {a for a in range(64) if a & K in R}
        contribution = lambda a: q-2*(a & W).bit_count()
        lower = sum(map(contribution, mandatory)) + sum(min(0,contribution(a)) for a in allowed-mandatory)
        key = (t,typ,(C&K).bit_count())
        mins[key] = min(mins[key],lower)
        if lower < 0:
            exceptions += 1
            assert t == 4 and typ == 'S2' and C & K == C and lower == -4
            assert sum(a.bit_count()==2 and not a & C for a in R) == 2
            # r omitted p-triples; 7 optional p-pairs, at most floor(3r/2) unforced.
            assert all(lower+r+max(0,7-(3*r)//2) >= 0 for r in range(11))
print('PASS overlap relaxations:', 2*len(bad), 'corrected exceptional cases:', exceptions)
for t in (4,5):
    print(t, [(k[1:],v) for k,v in sorted(mins.items()) if k[0]==t])

# 31-point cyclic projective line construction.
n=31
B=(0,1,3,8,12,18)
assert { (a-b)%n for a in B for b in B if a!=b } == set(range(1,n))
lines=[frozenset((i+a)%n for a in B) for i in range(n)]
assert all(len(a&b)==1 for a,b in combinations(lines,2))
G={0,(1<<n)-1}|{1<<i for i in range(n)}
for i,L in enumerate(lines):
    leaves=sorted(L-{i})
    G.update((1<<i)|sum(1<<j for j in c) for r in range(6) for c in combinations(leaves,r))
assert len(G)==994 and all(a&b in G for a in G for b in G)
D=[0]*n
for i,L in enumerate(lines):
    mask=sum(1<<j for j in L)
    H=[a for a in G if not a&~mask]
    assert len(H)==38
    for j in L:
        h=len(H)-2*sum(bool(a&(1<<j)) for a in H)
        assert h==(-26 if j==i else 4)
        D[j]+=h
assert D==[-6]*n
print('PASS cyclic construction:',len(G),'sets, all 31 deficits',D[0])

# Exact factorized-weight tests on a mixed 3-block linear family.
rng=Random(62032)
blocks=[(0,1,2,3,4,5),(0,6,7,8,9,10),(1,6,11,12,13,14)]
U=range(15)
G={0}|{1<<i for i in U}
for inds,choice in zip(blocks,[bad[0][2],bad[-1][2],bad[13][2]]):
    G.update(sum(1<<inds[i] for i in V if a>>i&1) for a in choice)
assert all(a&b in G for a in G for b in G)
profiles=[]
for T in combinations(U,6):
    mask=sum(1<<i for i in T)
    H=[a for a in G if not a&~mask]
    h=tuple(len(H)-2*sum(bool(a>>i&1) for a in H) for i in T)
    profiles.append((T,h))
branches=Counter()
for case in range(80):
    y=[rng.randint(1,7) for _ in U]
    if case%2==0:
        for i in blocks[case%3]: y[i]*=1000000
    D=[0]*len(U)
    for T,h in profiles:
        w=prod(y[i] for i in T)
        for i,v in zip(T,h): D[i]+=w*v
    weights=[prod(y[i] for i in B) for B in blocks]
    a=max(range(3),key=weights.__getitem__)
    if sum(D)>=0: branches['full']+=1
    else:
        # dominant negative six-block; remove its local negative core.
        B=blocks[a]; mask=sum(1<<i for i in B)
        H=[x for x in G if not x&~mask]
        local={i:len(H)-2*sum(bool(x>>i&1) for x in H) for i in B}
        C={i for i,v in local.items() if v<0}
        assert weights[a]>sum(weights)-weights[a] and 1<=len(C)<=2
        assert sum(v for i,v in enumerate(D) if i not in C)>=0
        branches['core']+=1
    assert max(D)>=0
assert branches['full'] and branches['core']
print('PASS factorized diagnostics:',len(profiles),'domains,',dict(branches))
