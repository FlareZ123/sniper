"""Exact finite diagnostic for the Agent 9 port family and Agent 6 gap."""
from itertools import combinations, product
from collections import Counter

V = list(combinations(range(4), 2))
Q = set(range(6))
E = [(i,j) for i in Q for j in Q if i<j and set(V[i]) & set(V[j])]
S = [frozenset(i for i in Q if a in V[i]) for a in range(4)]
A = [frozenset(Q-s) for s in S]

def partitions(xs):
    if not xs:
        yield []
        return
    x,*rest = xs
    for p in partitions(rest):
        yield [{x}]+p
        for j in range(len(p)):
            yield p[:j]+[p[j]|{x}]+p[j+1:]

def charges(p):
    block = {x:i for i,B in enumerate(p) for x in B}
    e = sum(block[x]!=block[y] for x,y in E)
    t = sum(len({block[x] for x in T})>1 for T in A)
    # Direct three-port gadget minimum: center covers either/both crossing links.
    gadgets = 0
    for T in A:
        for x in T:
            gadgets += any(block[x]!=block[y] for y in T-{x})
    assert gadgets == 3*t
    return e,t

P=list(partitions(list(Q)))
assert len(P)==203 and len(E)==12
for x,y in E:
    assert charges([{x},{y},Q-{x,y}])==(7,3)
for T,e,t in [(T,8,4) for T in S]+[(T,8,3) for T in A]:
    for x in Q-T:
        pair=(Q-T)-{x}
        assert tuple(sorted(pair)) in E
        assert charges([set(T),pair,{x}])==(e,t)
base=[frozenset([x]) for x in Q]+[frozenset(e) for e in E]
for r,s in [(1,1),(3,2),(1,5),(10,1),(4,3),(20,13)]:
    w=r+2*s
    K=8*r+12*s
    J=8*r+9*s
    assert 4*w < 6*w < K < 8*w
    for bits in product([0,1],repeat=4):
        forb=base+[A[i] if b else S[i] for i,b in enumerate(bits)]
        score=min(r*e+3*s*t for p in P if all(any(B<=F for F in forb) for B in p)
                  for e,t in [charges(p)])
        assert score==(J if any(bits) else K), (r,s,bits,score)
    assert 7*K <= 8*max(6*w,J)
    assert (7*K==8*max(6*w,J))==(2*r==3*s)
print("PASS: 203 partitions, 12 pair splits, 24 triangle splits, 96 orientation minima, ratio bound")
