#!/usr/bin/env python3
"""Independent exact certificate for the 13-leaf exclusion, Agent 23."""
import itertools as it
import pathlib
import subprocess as sp
import tempfile
from collections import Counter

P = list(it.permutations(range(4)))
mm = [[P.index(tuple(a[j] for j in b)) for b in P] for a in P]
ii = [r.index(0) for r in mm]
G = list(it.product(range(24), repeat=2))
idx = lambda a, b: 24*a+b
mul = lambda x, y: idx(mm[G[x][0]][G[y][0]], mm[G[x][1]][G[y][1]])
inv = lambda x: idx(ii[G[x][0]], ii[G[x][1]])
B = {idx(a,b) for a,b in G if not any(all(c[x] not in (x,P[a][x],P[b][x]) for x in range(4)) for c in P)}
T = [{mul(b,g) for b in B} for g in range(576)]
assert len(B)==80 and len({frozenset(t) for t in T})==576
V = [i for i,p in enumerate(P) if all(p[p[x]]==x for x in range(4)) and (i==0 or all(p[x]!=x for x in range(4)))]
assert len(V)==4 and all(mm[a][b] in V for a,b in it.product(V,repeat=2))
assert all(mm[mm[s][v]][ii[s]] in V for s in range(24) for v in V)
cosets=[]; seen=set()
for g in range(24):
    if g not in seen:
        c=sorted(mm[v][g] for v in V); cosets.append(c); seen.update(c)
Q=[sorted(idx(a,b) for a,b in it.product(c,d)) for c,d in it.product(cosets,repeat=2)]
qidx={g:i for i,q in enumerate(Q) for g in q}
assert len(Q)==36 and len(qidx)==576 and all(len(q)==16 for q in Q)
M=[[sum(1<<j for j,x in enumerate(q) if x in T[g]) for q in Q] for g in range(576)]
D={}
for y,p in enumerate(Q):
    for i,q in enumerate(Q):
        masks=set(M[g][y] for g in q)
        if masks=={0}: continue
        assert len(masks)==4 and all(x.bit_count()==4 for x in masks) and sum(masks)==65535
        assert all(not (a&b) for a,b in it.combinations(masks,2))
        assert Counter(M[g][y] for g in q)==dict.fromkeys(masks,4)
        if y==0: D[i]=sorted(masks)
    assert sum(bool(M[q[0]][y]) for q in Q)==20
A=list(D); inactive=[i for i in range(36) if i not in D]
assert len(A)==20 and len(inactive)==16
# In every fixed quotient row, each outside-row center activates four cells,
# and each inside-row center activates zero cells. This proves min(a_y)<=6.
for i in range(36):
    for row in range(6):
        assert sum(bool(M[Q[i][0]][6*row+j]) for j in range(6))==(0 if row==i//6 else 4)
# Verify quotient transports and the action on full translates and cells.
R=[]
for p in Q:
    f=[mul(g,inv(p[0])) for g in range(576)]
    r=[qidx[f[q[0]]] for q in Q]
    assert r[ qidx[p[0]] ]==0 and len(set(r))==36
    for i,q in enumerate(Q):
        assert {f[g] for g in q}==set(Q[r[i]])
        for g in q: assert {f[x] for x in T[g]}==T[f[g]]
    R.append(r)
# Full incidence automorphisms fixing the anchor cell.
perms=[]
for s in range(24):
    conj=lambda a:mm[mm[s][a]][ii[s]]
    perms.append([idx(conj(a),conj(b)) for a,b in G])
perms += [[idx(b,a) for a,b in G],[idx(ii[a],mm[ii[a]][b]) for a,b in G]]
gens=[]
for f in perms:
    assert len(set(f))==576
    r=tuple(qidx[f[q[0]]] for q in Q)
    assert r[0]==0
    for i,q in enumerate(Q): assert {f[g] for g in q}==set(Q[r[i]])
    for g in range(576): assert {f[x] for x in T[g]}==T[f[g]]
    if r not in gens: gens.append(r)
H={tuple(range(36))}; todo=list(H)
while todo:
    x=todo.pop()
    for y in gens:
        z=tuple(x[j] for j in y)
        if z not in H: H.add(z); todo.append(z)
assert len(H)==36
# Right multiplication by each element of the normal kernel fixes every cell;
# its orbit on each cell is all 16 members.
for q in Q:
    assert {mul(q[0],n) for n in Q[0]}==set(q)
    assert all(qidx[mul(g,n)]==qidx[g] for g in q for n in Q[0])
W=[2,36,75,92,145,189,270,281,305,394,409,539,550,565]
assert len(set(W))==14 and set.union(*(T[i] for i in W))==set(range(576))
print('80 bad pairs, 576 translates, partition structure, row counts, full actions, and 14-cover verified',flush=True)
with tempfile.TemporaryDirectory() as tmp:
    tmp=pathlib.Path(tmp); data=tmp/'data'; profiles=tmp/'profiles'
    with data.open('w') as f:
        print(len(H),file=f)
        for h in sorted(H): print(*h,file=f)
        print(*A,file=f); print(*inactive,file=f)
        for i in range(36): print(*(D[i] if i in D else [0]*4),file=f)
        for r in R: print(*r,file=f)
        for row in M: print(*row,file=f)
        for q in Q: print(*q,file=f)
    here=pathlib.Path(__file__).resolve().parent
    for stage in ['profiles','offsets']:
        exe=tmp/stage
        # profiles output must be a different path from the executable.
        exe=tmp/(stage+'.exe')
        sp.run(['g++','-O3','-std=c++17',str(here/('anchor_'+stage+'_agent23.cpp')),'-o',str(exe)],check=True)
        with data.open() as inp:
            if stage=='profiles':
                with profiles.open('w') as out: sp.run([str(exe)],stdin=inp,stdout=out,check=True)
                c=[tuple(map(int,l.split())) for l in profiles.read_text().splitlines()]
                assert len(c)==len(set(c))==1225 and all(len(x)==36 and min(x)>=0 and sum(x)==13 for x in c)
                print('support histogram:',sorted(Counter(sum(n>0 for n in x) for x in c).items()),flush=True)
            else: sp.run([str(exe),str(profiles)],stdin=inp,check=True)
