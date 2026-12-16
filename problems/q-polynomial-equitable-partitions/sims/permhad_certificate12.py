#!/usr/bin/env python3
"""Exhaustive exact order-nine S3 permutation-Hadamard grid certificate."""
from itertools import permutations
from collections import Counter

P = tuple(permutations(range(3)))
I = P.index((0,1,2))
inv = tuple(tuple(p.index(x) for x in range(3)) for p in P)
even = {0,3,4}
WORDS = ('000034340','000034304','000034430',
         '000034403','000034034','000034043')
W = tuple(tuple(map(int,w)) for w in WORDS)

def multiset_rows(k):
    n = [k if p in even else 3-k for p in range(6)]
    n[I] -= 1
    r = [I]
    def go():
        if len(r) == 9:
            yield tuple(r)
            return
        for p in range(6):
            if n[p]:
                n[p] -= 1; r.append(p)
                yield from go()
                r.pop(); n[p] += 1
    yield from go()

R = tuple(r for k in (1,2,3) for r in multiset_rows(k))
assert len(R)==len(set(R))==15680
# The row Gram condition is checked by explicit permutation composition.
# qcode[b][a] is an integer with a 1 in the base-16 digit for each
# ordered pair (x,b^{-1}(a(x))). Nine additions cannot carry.
qcode = tuple(tuple(sum(1 << (4*(3*x+inv[b][P[a][x]]))
                        for x in range(3)) for a in range(6))
              for b in range(6))
target = sum(3 << (4*k) for k in range(9))
def balanced(a,b):
    return sum(qcode[y][x] for x,y in zip(a,b)) == target

def grids(H, g):
    F=[]; sign=None
    for row in H:
        f=[]
        for x in range(3):
            C=Counter(P[z][P[p][x]] for p,z in zip(row,g))
            counts=tuple(C[t] for t in range(3))
            if sorted(counts)==[2,2,5]: s=1; v=counts.index(5)
            elif sorted(counts)==[1,4,4]: s=-1; v=counts.index(1)
            else: return False
            if sign is None: sign=s
            if s!=sign: return False
            f.append(v)
        if sorted(f)!=[0,1,2]: return False
        F.append(f)
    # Verify the converse (right to left) quotient directly, not by symmetry.
    diag,off=(5,2) if sign==1 else (1,4)
    for j in range(9):
        for y in range(3):
            C=Counter(F[i][inv[H[i][j]][y]] for i in range(9))
            if any(C[c] != (diag if c==P[g[j]][y] else off)
                   for c in range(3)): return False
    return True

def all_cliques(adj, k, allowed, chosen=()):
    if k==0:
        yield chosen; return
    while allowed.bit_count() >= k:
        bit=allowed & -allowed; allowed ^= bit
        i=bit.bit_length()-1
        yield from all_cliques(adj,k-1,allowed & adj[i],chosen+(i,))

for k, n_expected, c_expected in ((1,142,48),(2,142,48),(3,1072,972)):
    second=tuple(p for p in range(6) for _ in range(k if p in even else 3-k))
    first=(I,)*9
    assert second[0]==I and balanced(first,second)
    rows=tuple(r for r in R if balanced(r,second))
    assert len(rows)==n_expected
    adj=[0]*len(rows)
    for i,a in enumerate(rows):
        for j in range(i+1,len(rows)):
            if balanced(a,rows[j]): adj[i] |= 1<<j
    total=0; used=Counter()
    for C in all_cliques(adj,7,(1<<len(rows))-1):
        H=(first,second)+tuple(rows[i] for i in C)
        assert len(H)==9 and len(set(H))==9
        for z,g in enumerate(W):
            if grids(H,g): used[z]+=1; break
        else: raise AssertionError(('uncovered array',H))
        total+=1
    assert total==c_expected
    print('k',k,'candidate rows',len(rows),'normalized arrays',total,'witness histogram',sorted(used.items()))
print('PASS: all 1068 normalized arrays admit an equitable transversal 3-coloring')
