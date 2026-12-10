"""Exact certificate for a 37-vertex induced Sims-Gewirtz counterexample."""
from collections import deque
MASKS=[1656,1926,6246,6552,27808,29504,43532,46098,49364,49450,73930,74036,84498,87052,101696,103072,140357,151683,165937,197385,272643,279077,296073,331857,395968,398624,417816,491526,533137,542793,561413,590883,655532,655698,706048,735232,789524,791050,827488,868736,1060905,1066257,1081923,1116293,1182730,1184276,1220992,1261664,1310898,1311052,1366016,1385984,1575712,1578176,1597446,1671192]
D=[2,4,6,7,8,13,16,18,19,28,33,37,39,40,46,48,50,51,52]
N=56
ALL=(1<<N)-1
closed=[sum(1<<j for j in range(N) if i==j or not(MASKS[i]&MASKS[j])) for i in range(N)]
assert all(c.bit_count()==11 for c in closed)
for i in range(N):
 for j in range(i+1,N):
  assert (closed[i]&closed[j]).bit_count()==2
  assert bool(closed[i]>>j&1)==bool(closed[j]>>i&1)
# Adjacent closed neighborhoods intersect exactly in their endpoints: no triangle.
keep=ALL^sum(1<<i for i in D)
assert keep.bit_count()==37

def bits(x):
 while x:
  low=x&-x;yield low.bit_length()-1;x^=low
reached=1<<next(bits(keep))
while True:
 nxt=reached
 for i in bits(reached):nxt|=closed[i]&keep
 if nxt==reached:break
 reached=nxt
assert reached==keep

def exclude(a,b):
 nodes=0
 def exists(avail,common,rem):
  nonlocal nodes
  nodes+=1
  if common.bit_count()<b or avail.bit_count()<rem:return False
  if rem==0:return True
  cand=sum(1<<i for i in bits(avail) if (common&~closed[i]).bit_count()>=b)
  while cand.bit_count()>=rem:
   i=next(bits(cand));cand^=1<<i
   if exists(cand,common&~closed[i],rem-1):return True
  return False
 assert not exists(keep,keep,a)
 return nodes
for a in range(7,10):print('EXCLUDED',a,19-a,'nodes',exclude(a,19-a))
print('PASS: connected triangle-free graph, 37 vertices, no anticomplete shores with total 19 and min shore >=7. Therefore s>=19>nu<=18.')
