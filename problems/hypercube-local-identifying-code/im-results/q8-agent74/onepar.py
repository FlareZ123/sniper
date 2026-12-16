#!/usr/bin/env python3
"""Necessary one-parity CNFs for tight Q8 local-identifying-code profiles.
Every auxiliary constraint has the obvious threshold or incidence extension.
"""
import itertools as I, sys
P=[x for x in range(256) if x.bit_count()%2==0]; Q=[x for x in range(256) if x.bit_count()%2==1]
N={x:{x^(1<<i) for i in range(8)} for x in range(256)}
class CNF:
 def __init__(self,n):self.nv=n;self.cls=[]
 def fresh(self):self.nv+=1;return self.nv
 def add(self,*ls):self.cls.append(list(ls))
 def atmost(self,xs,k):
  if k<0:self.add();return
  if k>=len(xs):return
  if k==0:
   for x in xs:self.add(-x)
   return
  # Forward unary sequential threshold. Signed input literals are allowed.
  prev=[]
  for x in xs:
   cur=[self.fresh() for _ in range(min(len(prev)+1,k+1))]
   self.add(-x,cur[0]);
   for j,y in enumerate(prev):
    self.add(-y,cur[j]);
    if j+1<len(cur):self.add(-x,-y,cur[j+1])
   if len(cur)==k+1:self.add(-cur[k])
   prev=cur
 def exactly(self,xs,k):self.atmost(xs,k);self.atmost([-x for x in xs],len(xs)-k)
 def output(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.nv} {len(self.cls)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cls)
# Case names encode the selected parity's isolate shape, nonisolated count and
# number of opposite isolates. "forest" prohibits every halved triangle (but
# need not enforce acyclicity); "matching" enforces induced max degree one.
CASES={
 'pair17match':({0,3},17,0,0,'matching'),
 'pair17triangle':({0,3},17,3,1,'one-triangle'),
 'tri17forest':({0,3,5},17,0,0,'forest'),
 'path17forest':({0,3,12},17,0,0,'forest'),
 'rect17forest':({0,3,12,15},17,0,0,'forest'),
 'pair18forest':({0,3},18,0,0,'forest'),
 'pair18onehole':({0,3},18,1,1,'tri-budget'),
}
case,path=sys.argv[1:3]; S,k,oppiso,slack,kind=CASES[case]
j={x:len(S & N[x]) for x in Q}; J2={x for x in Q if j[x]>=2}; J1={x for x in Q if j[x]==1}; J0=set(Q)-J1-J2
B=[x for x in P if x not in S and (slack or not N[x]&J2)]; BS=set(B); X={x:i+1 for i,x in enumerate(B)}; f=CNF(len(B)); f.exactly(list(X.values()),k)
for q in sorted(J1):f.add(*(X[x] for x in sorted(N[q]&BS)))
h=[]
for q in sorted(J0):
 ns=[X[x] for x in sorted(N[q]&BS)]; z=f.fresh();h.append(z);f.add(z,*ns)
 for x in ns:f.add(-z,-x)
f.exactly(h,oppiso)
hits=[]
for q in sorted(J2):
 z=f.fresh();hits.append(z)
 for x in sorted(N[q]&BS):f.add(-X[x],z)
f.atmost(hits,slack)
H={x:{y for y in B if (x^y).bit_count()==2} for x in B}
tri=[]
for v in B:
 ns=sorted(H[v]); vx=X[v]
 for u,w in I.combinations(ns,2):
  if kind=='matching' or ((kind=='one-triangle') and w not in H[u]):f.add(-vx,-X[u],-X[w])
  if w in H[u] and v<u<w:
   if kind=='forest':f.add(-vx,-X[u],-X[w])
   else:
    z=f.fresh();tri.append(z);f.add(-vx,-X[u],-X[w],z)
 if kind=='one-triangle':
  for u,w,z in I.combinations(ns,3):f.add(-vx,-X[u],-X[w],-X[z])
if kind in ('one-triangle','tri-budget'):f.atmost(tri,1)
# If a triangle occurs, it uses the one unit of global component deficit;
# if a J2 point is covered, it uses a unit of residual component overlap.
if kind in ('one-triangle','tri-budget'):f.atmost(tri+hits,1)
# Normalize a free direction pair selected in the same isolate fiber.
# For two isolates 0,3, each free unit at 0 must be covered by B when J2 is
# forbidden. Such B weight-two words use only free coordinates, so 12 is a
# valid coordinate-permutation normalization (not imposed if slack>0).
if S=={0,3} and slack==0:f.add(X[12])
# Rectangle isolation: all 4 free unit vertices in each fiber need B coverage.
# In a triangle-free halved graph their selected pair supports form a
# spanning linear forest, necessarily a matching or a P4. Optional unit
# symmetry: first fiber contains 48, valid under free permutations.
if S=={0,3,12,15}:f.add(X[48])
f.output(path)
print(case,'vars',f.nv,'clauses',len(f.cls),'centers',len(B),'J0/J1/J2',len(J0),len(J1),len(J2))
