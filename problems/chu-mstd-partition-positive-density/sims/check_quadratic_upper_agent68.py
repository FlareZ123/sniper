"""Finite supporting checks; the universal probability proof is analytic."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

graphs = 0
for N in range(1,9):
    for r in range(1,N+1):
        for offsets in combinations(range(N),r):
            edges = [(x,x+N-s) for s in offsets for x in range(s+1)]
            assert len(edges) == len(set(edges)) == sum(s+1 for s in offsets)
            degree = [0]*(N+1)
            for x,y in edges:
                assert 0 <= x < y <= N
                degree[x] += 1
                degree[y] += 1
            assert max(degree) <= 2*r
            adj = sum(comb(d,2) for d in degree)
            assert adj <= (2*r-1)*len(edges)
            # Exact rational independent-set probability versus sequential
            # Harris/Janson product bound before exponentiation, p=1/32.
            n = N+1
            masks = [(1<<x)|(1<<y) for x,y in edges]
            num = sum(31**(n-z.bit_count()) for z in range(1<<n)
                      if all(z&m != m for m in masks))
            lhs = F(num,32**n)
            rhs = F(1)
            for j,(x,y) in enumerate(edges):
                before = sum(x in e or y in e for e in edges[:j])
                rhs *= 1-F(1,32**2)+F(before,32**3)
            assert lhs <= rhs
            graphs += 1

# Small exact missing-sum distributions for independent p=1/5 words.
p = F(1,5)
for s in range(9):
    n=s+1
    absent = F(0)
    for z in range(1<<n):
        if not any((z>>x&1) and (z>>(s-x)&1) for x in range(n)):
            absent += p**z.bit_count()*(1-p)**(n-z.bit_count())
    assert absent == (1-p*p)**((s+1)//2)*(1-p if s%2==0 else 1)

# Exhaust all increasing Boolean events on 3 sites for two distinct
# colors of an independent three-color word, using exact event counts.
n=3
ups=[]
for event in range(1<<(1<<n)):
    if all(not(event>>a&1) or all(event>>b&1 for b in range(1<<n) if a&b==a)
           for a in range(1<<n)):
        ups.append(event)
words=list(product(range(3),repeat=n))
masks=[tuple(sum(1<<i for i,c in enumerate(w) if c==j) for j in (0,1))
       for w in words]
for a,b in product(ups,repeat=2):
    pa=sum(a>>u&1 for u,v in masks)
    pb=sum(b>>v&1 for u,v in masks)
    both=sum((a>>u&1)*(b>>v&1) for u,v in masks)
    assert both*len(words)<=pa*pb
assert 125*10<=147*9 and 125-1>120
print(f"PASS: {graphs} difference graphs, exact rational avoidance products, "
      f"9 self-hole marginals, {len(ups)**2} monotone event pairs")
