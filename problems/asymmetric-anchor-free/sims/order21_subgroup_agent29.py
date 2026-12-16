#!/usr/bin/env python3
"""Exact finite certificate for the nonabelian group of order 21."""
from collections import Counter
from itertools import combinations

N = 21
els = [(b,x) for b in range(3) for x in range(7)]
def idx(b,x):
    return 7*(b%3)+x%7
table = [[idx(b+d,x+pow(2,b,7)*y) for d,y in els] for b,x in els]
inv = [next(j for j in range(N) if table[i][j]==0) for i in range(N)]
pairs = [(i,inv[i]) for i in range(1,N) if i<inv[i]]
assert len(pairs)==10
triples = [1|(1<<i)|(1<<j) for i,j in combinations(range(1,N),2)]
ks = {1|(1<<i)|(1<<table[i][i]) for i in range(1,N)
      if table[table[i][i]][i]==0}
assert len(triples)==190 and len(ks)==7
aut = []
for u in range(1,7):
    for w in range(7):
        p = [idx(b,u*x+w*sum(2**j for j in range(b))) for b,x in els]
        assert p[0]==0 and len(set(p))==N
        assert all(p[table[i][j]]==table[p[i]][p[j]]
                   for i in range(N) for j in range(N))
        if p!=list(range(N)):
            aut.append(p)
assert len(aut)==41

def sig(adj,t):
    return tuple(sorted((a&t).bit_count() for i,a in enumerate(adj)
                        if not ((t>>i)&1)))

survivors = symmetric = anchors = 0
for m in range(1,512):
    c = {i for j,pair in enumerate(pairs) if (m>>j)&1 for i in pair}
    adj = [sum(1<<table[v][x] for x in c) for v in range(N)]
    hist = Counter(sig(adj,t) for t in triples)
    repeated = all(hist[sig(adj,k)]>1 for k in ks)
    stabilizer = any({p[x] for x in c}==c for p in aut)
    survivors += repeated
    symmetric += stabilizer
    anchors += not repeated
    assert not repeated or stabilizer, m
assert (survivors,symmetric,anchors)==(175,427,336)
print("PASS: 511 nonempty complement-reduced masks; 175 all-subgroup signature survivors, all symmetric; 336 anchor certificates; 427 group-automorphism certificates.")
