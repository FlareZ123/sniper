#!/usr/bin/env python3
"""Literal exact certificate for the sole small characteristic-two case q=8,m=5."""
from itertools import combinations

q=8
poly=0b1011
lam=2
T={0,1,lam}
n=q*q
u,v=0,14


def mul(a,b):
    z=0
    while b:
        if b&1:
            z^=a
        b>>=1
        a<<=1
        if a&q:
            a^=poly
    return z


def adj(a,b):
    x=(a//q)^(b//q)
    y=(a%q)^(b%q)
    return a!=b and (x==0 or any(y==mul(t,x) for t in T))


def mask(xs):
    return sum(1<<x for x in xs)


def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b


N=[mask(j for j in range(n) if adj(i,j)) for i in range(n)]
lines=[[b*q+y for y in range(q)] for b in range(q)]
lines.extend([x*q+(mul(t,x)^b) for x in range(q)] for t in sorted(T) for b in range(q))
assert len(lines)==32 and not adj(u,v)

# Independent literal confirmation of the all-5-cliques-on-lines lemma at q=8.
def cliques(k,allowed):
    if k==0:
        yield 0
        return
    while allowed.bit_count()>=k:
        b=allowed&-allowed
        allowed^=b
        i=b.bit_length()-1
        for C in cliques(k-1,allowed&N[i]):
            yield b|C


line_cliques={mask(C) for L in lines for C in combinations(L,5)}
assert len(line_cliques)==1792
assert set(cliques(5,(1<<n)-1))==line_cliques

# Case 1: the new edge is within a 5-clique.
common=list(bits(N[u]&N[v]))
assert common==[4,6,7,8,9,10,16,30,35,45,54,56]
triples=[C for C in combinations(common,3) if all(adj(a,b) for a,b in combinations(C,2))]
assert triples==[(4,6,7),(4,16,45),(6,30,54),(7,35,56),
                 (8,9,10),(8,16,56),(9,45,54),(10,30,35)]
for C in triples:
    A=mask((u,v)+C)
    labels=[{(N[b]&A).bit_length()-1 for b in L if not (A>>b&1)
             and (N[b]&A).bit_count()==1} for L in lines]
    assert max(map(len,labels))==4
    # The label criterion is exact; also replay every actual candidate B.
    for B in line_cliques:
        if not A&B:
            assert not (all((N[a]&B).bit_count()==1 for a in bits(A))
                        and all((N[b]&A).bit_count()==1 for b in bits(B)))

# Case 2: the new edge is a cross-matching edge between two old 5-cliques.
left=[A for A in line_cliques if A>>u&1 and not (A>>v&1)]
right=[B for B in line_cliques if B>>v&1 and not (B>>u&1)]
checked=0
for A in left:
    for B in right:
        if A&B:
            continue
        checked+=1
        if (N[u]&B) or (N[v]&A):
            continue
        assert not (all((N[a]&B).bit_count()==1 for a in bits(A) if a!=u)
                    and all((N[b]&A).bit_count()==1 for b in bits(B) if b!=v))
print('PASS q=8: 1792 actual five-cliques, all on selected lines;')
print('8 near-five-clique candidates, each with at most 4 singleton labels;')
print(checked,'disjoint cross-clique candidates; no D5 after adding {0,14}.')
