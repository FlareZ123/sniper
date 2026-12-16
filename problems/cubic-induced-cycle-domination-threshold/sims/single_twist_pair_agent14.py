#!/usr/bin/env python3
"""Exact local witnesses for the all-order single-twist comparison.
Python 3 standard library. Run: python3 single_twist_pair_agent14.py
"""
from itertools import permutations, product

# p0..2, q0..2, r0..2, a,b,c,d; removed r0-c is represented by L,R.
adj = [[] for _ in range(13)]
for i in range(3):
    edges = [(i,3+i),(i,9),(3+i,6+i),(3+i,10),(6+i,12)]
    if i: edges += [(6+i,11)]
    for u,v in edges:
        adj[u].append(v); adj[v].append(u)

C, D = {}, {}
for mask in range(1<<13):
    x = [(mask>>i)&1 for i in range(13)]
    deg = [sum(x[j] for j in ns) for ns in adj]
    w = mask.bit_count(); p = mask&7
    # Nonboundary vertices first; then actual exterior endpoint bits.
    c_ok = all(not x[i] or deg[i]==2 for i in range(3,13) if i not in (6,11))
    d_ok = all(deg[i]>=1+x[i] for i in range(3,13) if i not in (6,11))
    if not (c_ok or d_ok): continue
    for e,prev,nxt in product(range(8),range(2),range(2)):
        L = 2*prev+x[11]; R=2*x[6]+nxt
        full = [deg[i]+((e>>i)&1) for i in range(3)]+[deg[6]+nxt,deg[11]+prev]
        verts = (0,1,2,6,11)
        key=p,e,L,R
        if c_ok and all(not x[i] or z==2 for i,z in zip(verts,full)):
            C[key]=max(C.get(key,-99),w)
        if d_ok and all(z>=1+x[i] for i,z in zip(verts,full)):
            D[key]=min(D.get(key,99),w)

# 0=A (11), 1=M (mixed), 2=Z (00). Direction 0 incoming, 1 outgoing.
S = (((3,0,0),(3,0,0),(3,2,2)), ((1,3,0),(1,3,0),(3,3,3)))
W = []
for d in range(2):
    W.append([])
    for j in range(3):
        roles=[j]+[r for r in range(3) if r!=j]
        p=sum(1<<i for i,r in enumerate(roles) if r==0 or (r==1 and d==1))
        e=sum(1<<i for i,r in enumerate(roles) if r==0 or (r==1 and d==0))
        W[d].append([[D.get((p,e,l,r),99) for r in range(4)] for l in range(4)])
for a,b,c in product(range(3),repeat=3):
    score=0
    for d,pi in product(range(2),permutations(range(3))):
        i,j,k=pi[a],pi[b],pi[c]
        cost=W[d][j][S[d][i][j]][S[d][j][k]]
        assert cost<99
        score+=cost
    assert score==90-2*(a!=b)-(b!=c),(a,b,c,score)

# Incoming A: change an internal A-A state 3 to 0; with a following A
# (and disjoint changed edges), the pair saves one vertex exactly.
assert W[0][0][3][3]==7 and W[0][0][3][0]==6 and W[0][0][0][3]==7
assert W[0][0][3][3]==7  # odd constant ring can leave one unchanged sheet

# Cycle table: regular p=A+M, e on selected ports is A; arbitrary third bit.
for A,M in permutations(range(3),2):
    Z=3-A-M; p=(1<<A)|(1<<M)
    role=0 if A==0 else 1 if M==0 else 2
    for z in range(2):
        e=(1<<A)|(z<<Z)
        for L in (0,2): assert C[p,e,L,3]>=(9,5,7)[role]
        assert C[p,e,3,(0,0,2)[role]]>=(8,8,10)[role]
# Inactive ring edges; no externally active edges, even outgoing selection.
for p in (0,3,5,6):
    for e in range(8):
        if p&e: continue
        for L in (0,2): assert C[p,e,L,2*(p&1)]>=6+p.bit_count()
print('PASS: 27 domination triple identities (324 exact finite entries); regular and seam C witnesses')
