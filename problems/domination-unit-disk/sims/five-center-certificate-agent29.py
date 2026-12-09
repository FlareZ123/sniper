"""Exhaustive five-center graph filter; Python standard library only."""
from itertools import combinations, permutations
from collections import Counter

R=5
EDGES=list(combinations(range(R),2))
PERMS=list(permutations(range(R)))

def graph(edges):
    g=[1<<i for i in range(R)]
    for i,j in edges:
        g[i]|=1<<j; g[j]|=1<<i
    return tuple(g)

def edge_code(g,p=tuple(range(R))):
    return sum(1<<k for k,(i,j) in enumerate(EDGES) if g[p[i]]>>p[j]&1)

def connected(g):
    seen=1
    while True:
        nxt=seen
        for i in range(R):
            if seen>>i&1: nxt|=g[i]
        if nxt==seen:return seen==(1<<R)-1
        seen=nxt

def data(g):
    full=(1<<R)-1
    if full in g: return None
    hitting=[s for s in range(1<<R) if all(s&n for n in g)]
    const=sum((-1)**s.bit_count() for s in hitting)
    gam=min(s.bit_count() for s in hitting)
    if abs(const)!=1 or not any((-1)**j==const for j in range(2,gam+1)):
        return None
    return const,gam

def terms(g):
    allowed=[s for s in range(1,(1<<R)-1) if any(s&n==n for n in g)]
    t=Counter()
    for j in range(1<<R):
        support=tuple(s for s in allowed if s&j==s)
        t[support]+=(-1)**(R-j.bit_count())
    return {s:c for s,c in t.items() if c}

reps=[[(1,5),(2,3),(2,4),(3,4),(4,5)],
      [(1,2),(2,4),(2,5),(3,4),(3,5),(4,5)],
      [(1,2),(1,4),(1,5),(2,3),(3,4),(4,5)],
      [(1,3),(1,4),(1,5),(2,3),(2,4),(2,5)]]
reps=[graph((i-1,j-1) for i,j in E) for E in reps]
keys=[min(edge_code(g,p) for p in PERMS) for g in reps]
assert len(set(keys))==4
eligible=set(); labelled=0
for code in range(1<<len(EDGES)):
    g=graph(e for k,e in enumerate(EDGES) if code>>k&1)
    if not connected(g) or data(g) is None:continue
    labelled+=1
    key=min(edge_code(g,p) for p in PERMS)
    eligible.add(key)
assert eligible==set(keys),(eligible,keys)
print('Eligible labelled connected graphs:',labelled)
print('Exactly four isomorphism types:',keys)
for i,g in enumerate(reps,1):
    assert data(g)==(1,2)
    fmt=lambda s: ''.join(str(j+1) for j in range(R) if s>>j&1)
    print('H',i,'mandatory types:',*[fmt(s) for s in g])
    print('  signed exponents:',*[(c,tuple(map(fmt,s))) for s,c in sorted(terms(g).items(),key=lambda x:(len(x[0]),x[0]))])
