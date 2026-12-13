#!/usr/bin/env python3
import itertools as I, sys
P=[x for x in range(256) if x.bit_count()%2==0]; Q=[x for x in range(256) if x.bit_count()%2==1]
N={x:{x^(1<<i) for i in range(8)} for x in range(256)}
S={0,3,12,15}; j={x:len(S & N[x]) for x in Q}; J2={x for x in Q if j[x]>=2}; J1={x for x in Q if j[x]==1}; J0=set(Q)-J1-J2
B=[x for x in P if x not in S and not N[x]&J2]; X={x:i+1 for i,x in enumerate(B)}; cls=[]; nv=len(B)
def fresh():
 global nv
 nv+=1;return nv
def add(*ls):cls.append(list(ls))
def atleast(xs,k):atmost([-x for x in xs],len(xs)-k)
def atmost(xs,k):
 if k<0:add();return
 if k>=len(xs):return
 if k==0:
  for x in xs:add(-x)
  return
 # forward unary sequential count. A true prefix of size j forces s[i,j].
 prev=[]
 for x in xs:
  cur=[fresh() for _ in range(min(len(prev)+1,k+1))]
  add(-x,cur[0])
  for j,y in enumerate(prev):
   add(-y,cur[j]);
   if j+1<len(cur):add(-x,-y,cur[j+1])
  if len(cur)==k+1:add(-cur[k])
  prev=cur

def exactly(xs,k):atmost(xs,k);atleast(xs,k)
exactly(list(X.values()),16)
for v in B:
 ns=[X[u] for u in B if (u^v).bit_count()==2]
 # Selected v has at most one neighbor in the induced halved graph.
 for a,b in I.combinations(ns,2):add(-X[v],-a,-b)
# Actual B has five distance-two edges, hence exactly 118 open neighbors;
# required holes on J2 already fixed, only two more may occur in J0.
h=[]
for q in sorted(J1):add(*(X[x] for x in sorted(N[q]&set(B))))
for q in sorted(J0):
 z=fresh();h.append(z);add(z,*(X[x] for x in sorted(N[q]&set(B))))
atmost(h,2)
# Each fiber h of the 4 isolate rectangle must choose exactly one perfect
# matching on the remaining four directions. Normalize h=0 matching.
for h0 in sorted(S):
 F=[X[h0^(1<<a)^(1<<b)] for a,b in I.combinations(range(4,8),2)]
 exactly(F,2)
add(X[48]);add(X[192]);
# Symmetry of the square and 3 colors (coordinate permutations on free four).
# Optional normalized matching tuple (0=A,1=B,2=C) in order 0,3,12,15.
if len(sys.argv)>2:
 matchings=[(48,192),(80,160),(144,96)]
 for h0,c in zip(sorted(S),map(int,sys.argv[2])):
  for e in matchings[c]:add(X[h0^e])
with open(sys.argv[1],'w') as f:
 f.write(f'p cnf {nv} {len(cls)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in cls)
print('vars',nv,'clauses',len(cls),'centers',len(B),'J0/J1/J2',len(J0),len(J1),len(J2))
