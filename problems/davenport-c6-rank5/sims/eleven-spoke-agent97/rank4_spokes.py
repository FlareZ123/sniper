#!/usr/bin/env python3
"""Exact scalar split obstruction for 0xf33c2 and rank-four eight pair sums."""
from collections import defaultdict
G = [1,6,7,8,9,12,13,16,17,18,19]
beta = [1] + [2]*10
assert sum(1 << g for g in G) == 0xf33c2
assert [g for g in range(32) if not (0xfff0cc3f >> g)&1] == G[1:]
rows = {sum(1<<j for j,g in enumerate(G) if (a&g).bit_count()%2) for a in range(32)}
assert len(rows)==32 and all(r.bit_count()%2==0 for r in rows)
classes = defaultdict(list)
for i in range(11):
    for j in range(i+1,11):
        classes[min((1<<i)^(1<<j)^r for r in rows)].append((i,j))
assert len(classes)==31
assert {p[0] for p in classes.values() if len(p)==1} == {(0,j) for j in range(1,11)}
# Spoke directions sum to zero modulo the central line, with no other relation.
bases=G[1::2]
assert all(bases[i]^1==G[2+2*i] for i in range(5))
for m in range(32):
    g=0
    for i,b in enumerate(bases):
        if m>>i&1:g^=b
    assert (g in (0,1)) == (m in (0,31))
# Enumerate all singleton subset masks by actual binary syndrome and beta sum.
fibers=defaultdict(list)
for m in range(1<<11):
    g=c=0
    for j,b in enumerate(G):
        if m>>j&1:g^=b;c+=beta[j]
    fibers[g,c%3].append(m)
def inconsistent(eq):
    piv={}
    for row in eq:
        row=[x%3 for x in row]
        for i in range(12):
            if not row[i]:continue
            if i in piv:
                c=row[i];row=[(x-c*y)%3 for x,y in zip(row,piv[i])]
            else:
                piv[i]=[(x*row[i])%3 for x in row];break
        else:
            if row[-1]:return True
    return False
for g in G[1:]:
    for b in range(3):
        eq=[[1]*11+[0,1]] # total ell_i(singletons)=1
        for m in fibers[g,-b%3]:
            eq.append([(m>>j)&1 for j in range(11)]+[1,1]) # ell_i(x+s)=1
        for m in fibers[g,b]:
            eq.append([(m>>j)&1 for j in range(11)]+[-1,0]) # ell_i(a_i-x+s)=1
        assert inconsistent(eq), (g,b)
print('PASS rank-four: 30 inconsistent scalar systems; unique pair leaders verified')
