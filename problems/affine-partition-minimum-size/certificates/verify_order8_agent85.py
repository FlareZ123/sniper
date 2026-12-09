#!/usr/bin/env python3
"""Independent order-eight construction and lower-bound arithmetic audit.
No external dependencies. The endpoint obstruction is analytic (Endpoint85.lean).
"""
from collections import Counter
from itertools import product

F = range(8)
W = (0, 2, 4, 6)
O = (1, 3, 5, 7)

def mul(a,b):
    p = 0
    for i in range(3):
        if b >> i & 1:
            p ^= a << i
    for i in (4,3):
        if p >> i & 1:
            p ^= 0b1011 << (i-3)
    return p

M = [[mul(a,b) for b in F] for a in F]
assert all(len(set(M[a])) == 8 for a in range(1,8))

def trans(t,a,b):
    return M[1^t][a]^M[t][b], M[t][a]^b^M[t][M[b][b]]

# Determine the row slopes and intercepts from the actual trajectories,
# without reading the author's table.
P = [{trans(t,a,b) for a,b in product(W,repeat=2)} for t in F]
assert all(len(s)==16 for s in P)
assert P[0] == P[1] == set(product(W,repeat=2))
rows = {}
for t in range(2,8):
    candidates = [(m,{y^M[m][x] for x,y in P[t]}) for m in F]
    [(m,C)] = [(m,C) for m,C in candidates if len(C)==2]
    assert P[t] == {(x,M[m][x]^c) for x in F for c in C}
    rows[t] = m,C
print('derived transverse row table:', [(t,m,sorted(C)) for t,(m,C) in rows.items()])

# Label actual points independently by solving the defining equations.
# Use a tuple owner, not a row echelon or pair-closure routine.
counts=Counter()
for t,x,y,u,v in product(F,repeat=5):
    labels=[('T',a,b) for a,b in product(W,repeat=2) if trans(t,a,b)==(x,y)]
    if t >= 2:
        m,C=rows[t]
        c=y^M[m][x]
        if c not in C:
            labels.append(('L',t,c))
    else:
        z=(u,v)[t]
        if x in O and z in W: labels.append(('V',t,x,z))
        if y in O and z in O: labels.append(('H',t,y,z))
        if (x^y) in O and (z^x) in W: labels.append(('D',t,x^y,z^x))
    assert len(labels)==1, ((t,x,y,u,v),labels)
    counts[labels[0]]+=1
assert Counter(counts.values())=={512:52,64:96}
assert sum(counts.values())==8**5
print('literal coverage:', Counter(counts.values()), sum(counts.values()))

# Verify geometric facts used for irreducibility by incidence instead of
# the author's pair saturation enumeration.
lines = {('v',a):{(a,y) for y in F} for a in O}
lines.update({('h',b):{(x,b) for x in F} for b in O})
lines.update({('d',d):{(x,x^d) for x in F} for d in O})
H=set().union(*lines.values())
assert H==set(product(F,repeat=2))-P[0]
assert all(sum(p in L for L in lines.values())==2 for p in H)
for seed in lines:
    seen={seed}
    while True:
        nxt=seen|{b for a in seen for b in lines if lines[a]&lines[b]}
        if nxt==seen: break
        seen=nxt
    assert seen==set(lines)
print('marked projected line incidence: connected, double covering')

# Independent finite budget table. The plane-pencil residues are integer
# counts, not GF(8) values. For each profile use all eight possible residues.
for ell in (9,10,11,12):
    possible=[]
    for t1,t2 in product((1,2,4),repeat=2):
        a,b=4*(8+t1),4*(8+t2)
        E=8*ell-a-b
        if E<0: continue
        p1=[a+4]+[8]*t2+[4]*(7-t2)
        p2=[b+4]+[8]*t1+[4]*(7-t1)
        def feasible(p):
            return [r for r in F if (cost:=sum((r-x)%8 for x in p))<=E and (E-cost)%8==0]
        r1,r2=feasible(p1),feasible(p2)
        if r1 and r2: possible.append((t1,t2,E,r1,r2))
    print('nonparallel pencil possibilities ell',ell,possible)
    if ell==9: assert not possible
    if ell==10: assert possible==[(1,1,8,[4],[4])]
    if ell==11:
        assert [(a,b) for a,b,*_ in possible]==[(1,1),(1,2),(2,1),(2,2)]
        assert possible[0]==(1,1,16,[4,5],[4,5])
        assert possible[1:] == [(1,2,12,[4],[4,5]),(2,1,12,[4,5],[4]),(2,2,8,[4],[4])]
    # parallel marked planes have equal hole count; other six counts are congruent
    print('parallel possible marked hole counts:',[p for p in range(36,65) if 2*p+6*(p%8)<=8*ell and (8*ell-2*p-6*(p%8))%8==0])

# Deficient component and scalar endpoint pair budget arithmetic.
assert all(n*(9-n)>8 for n in (5,6,7))
assert 33+36>64
assert 7*2>5*4//2 and 6*2>5*4//2 and 7>3*2//2
print('PASS: independent literal witness and lower-bound arithmetic')
