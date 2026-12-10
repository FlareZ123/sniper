#!/usr/bin/env python3
"""Exact certificate for arbitrary-length proper 10-color path strategies."""
q=10
F=[
 [0]*10,
 [2,1,8,4,32,16,128,64,512,256],
 [12,48,3,192,3,768,768,12,48,192],
 [776,224,82,769,517,392,22,98,168,21],
 [960,60,771,240,15,960,60,771,240,15],
 [362,361,425,421,677,661,662,598,602,346],
 [486,825,427,726,427,605,825,605,726,486],
 [1002,1001,890,886,749,733,439,375,671,415],
 [1020,1020,1011,1011,975,975,831,831,255,255],
 [1022,1021,1019,1015,1007,991,959,895,767,511]]
P={
 (2,4):'0246183579', (2,5):'0167325489', (3,3):'0912754863',
 (3,6):'0421378596', (4,5):'0167325489', (4,7):'0824659731',
 (5,6):'0641285793', (5,7):'0315278469', (5,8):'0123456789',
 (6,6):'0641285793', (6,8):'0123456879', (7,7):'0718653942',
 (7,8):'0123456789', (8,8):'0213465879'}
I=tuple(range(q))
def inv(p): return tuple(p.index(x) for x in I)
def perm(r,d):
 p=tuple(map(int,P.get((min(r,d),max(r,d)),'0123456789')))
 return inv(p) if r>d else p
def relabel_row(m,p):return sum(1<<p[j] for j in I if m>>j&1)
def entry(r,x,y):return F[r][x]>>y&1
for r in I:
 assert all(not entry(r,x,x) for x in I)
 assert all(m.bit_count()==r for m in F[r])
 assert all(sum(entry(r,x,y) for x in I)==r for y in I)
 assert all(entry(q-1-r,x,y)==(x!=y and not entry(r,y,x)) for x in I for y in I)
seen=set()
for r in I:
 for a in I:
  d=q-1 if r==0 else min(q-1,q*a//r)
  t=q-1-d
  p=perm(r,d);pi=inv(p)
  assert sorted(p)==list(I)
  if a<min(r,d):seen.add((min(r,d),max(r,d)))
  for x in I:
   for z in I:
    # direct original game-product count, independent of transpose symmetry
    c=sum(entry(r,x,y) and y!=z and not entry(t,pi[y],pi[z]) for y in I)
    assert c<=a,(r,a,d,t,p,x,z,c)
assert seen==set(P), (seen,set(P))
print('PASS: 10 width matrices, 100 width-budget pairs, 10000 product caps; 14 nontrivial relabeling types.')
