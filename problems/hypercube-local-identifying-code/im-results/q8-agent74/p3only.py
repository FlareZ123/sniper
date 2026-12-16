#!/usr/bin/env python3
"""One-parity necessary relaxations for 20+19 with three isolates, t=12.
Only one cross-component halved edge is possible when overlap slack <=2.
"""
import itertools as I, sys
ns={};exec(open(__file__.replace('p3only.py','tight.py')).read().split('# S fixed on even parity.')[0],ns)
CNF,P,Q,N=ns['CNF'],ns['P'],ns['Q'],ns['N'];
shape=sys.argv[1];S={0,3,int(shape)};X={x:x+1 for x in range(256)};f=CNF(256)
j={x:len(S&N[x]) for x in Q};J2={x for x in Q if j[x]>=2};J1={x for x in Q if j[x]==1};J0=set(Q)-J1-J2
slack=len(J2)-2
assert slack in (0,2)
B=[x for x in P if x not in S and (slack or not N[x]&J2)];BS=set(B)
f.exactly([X[x] for x in B],17)
for q in sorted(J0|J1):f.add(*(X[x] for x in sorted(N[q]&BS)))
# All nonisolated components are P3; base projected graph matching.
# When slack=0 no cross edges. When slack=2 at most one cross edge, so
# triangle-free, maxdegree 2 and <=2 degree-two vertices, adjacent if two.
flags={}
for x in B:
 n=sorted(y for y in B if (x^y).bit_count()==2)
 if slack==0:
  for y,z in I.combinations(n,2):f.add(-X[x],-X[y],-X[z])
 else:
  u=f.fresh();flags[x]=u
  for y,z in I.combinations(n,2):f.add(-X[x],-X[y],-X[z],u)
  for y,z,w in I.combinations(n,3):f.add(-X[x],-X[y],-X[z],-X[w])
if slack:
 f.atmost(list(flags.values()),2)
 for x,y in I.combinations(B,2):
  if (x^y).bit_count()!=2:f.add(-flags[x],-flags[y])
 for q in Q:
  for xs in I.combinations(sorted(N[q]&BS),3):f.add(*(-X[x] for x in xs))
 h=[]
 for q in sorted(J2):
  z=f.fresh();h.append(z)
  for x in sorted(N[q]&BS):f.add(-X[x],z)
 f.atmost(h,2)
# All shape coordinate stabilizers permit a common lex-leader.
def lexperm(i,j):
 perm=lambda v:v if ((v>>i)^(v>>j))&1==0 else v^(1<<i)^(1<<j)
 e=None
 for u in B:
  v=perm(u)
  if u>=v:continue
  assert v in BS
  a,b=X[u],X[v]
  if e is None:f.add(-a,b)
  else:f.add(-e,-a,b)
  z=f.fresh()
  if e is not None:f.add(-z,e)
  f.add(-z,-a,b);f.add(-z,a,-b)
  p=[] if e is None else [-e]
  f.add(*p,-a,-b,z);f.add(*p,a,b,z);e=z
for bits in range(4):
 g=[i for i in range(8) if (((3>>i)&1)*2+((int(shape)>>i)&1))==bits]
 for i,k in zip(g,g[1:]):lexperm(i,k)
f.output(sys.argv[2]);print(shape,'slack',slack,'centers',len(B),f.nv,len(f.cls))
