#!/usr/bin/env python3
"""Exact signed-cycle sextic moment lift. Requires only Python standard library."""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter
from math import prod, isqrt
from pathlib import Path
from verify_sign8_agent35 import solve,compositions,parity,C,eval_monomial
from verify_sign7_agent35 import solve as positive_weights
N=8
CUTS=[((-24,0,24,17,0),17),((0,2,0,-1,0),1),((24,0,-24,17,0),17),((2,-2,2,-1,0),1),((1,1,-2,-1,0),1),((-2,1,1,-1,0),1),((0,-1,0,0,0),0)]
for j in [0,2]:
 for s in (-1,1):
  a=[0]*5;a[j]=-1;a[4]=s;CUTS.append((tuple(a),0))
CUTS += [((0,0,0,-17,24*s),0) for s in (-1,1)] # 17/24 >= 1/sqrt(2)
CUTS += [((2*s,-2,-2*s,1,0),1) for s in (-1,1)]
CUTS += [((0,-1,0,-1,2*s),0) for s in (-1,1)]
CUTS += [((0,-8,0,-19,32*s),0) for s in (-1,1)]
CUTS += [((0,-1,0,-8,12*s),0) for s in (-1,1)]
def vertices():
 vs=set()
 for ids in combinations(range(len(CUTS)),5):
  v=solve([CUTS[i][0] for i in ids],[CUTS[i][1] for i in ids])
  if v is not None and all(sum(x*y for x,y in zip(a,v))<=b for a,b in CUTS):vs.add(v)
 return vs

def basis(d):
 seen=set();ans=[]
 for e in compositions(8,d):
  if parity(e) not in C or e in seen:continue
  terms={};u=e;sgn=1;good=True
  for _ in range(8):
   if u in terms and sgn!=terms[u]:good=False
   terms[u]=sgn;seen.add(u)
   sgn*=(-1)**u[0];u=u[1:]+u[:1]
  if good:
   assert u==e and sgn==1
   rep=min(terms);ans.append(tuple(sorted((u,s*terms[rep]) for u,s in terms.items())))
 return sorted(ans)

def lap(orb):
 ans=Counter()
 for e,s in orb:
  for i,k in enumerate(e):
   if k>=2:
    u=list(e);u[i]-=2;ans[tuple(u)]+=s*k*(k-1)
 return ans

def value(orb,a):return sum(s*eval_monomial(e,a) for e,s in orb)

def check_copositive(alpha,beta):
 # alpha sum p_i^2 + 2 beta(p0p2+p1p3) - (p0p1+p1p2+p2p3-p3p0)
 A=[[alpha,-F(1,2),beta,F(1,2)],[-F(1,2),alpha,-F(1,2),beta],
    [beta,-F(1,2),alpha,-F(1,2)],[F(1,2),beta,-F(1,2),alpha]]
 vals=[]
 # Scale to integer matrix for fraction-free solver. Last coordinate is lambda.
 for k in range(1,5):
  for S in combinations(range(4),k):
   from math import lcm
   den=lcm(*(A[i][j].denominator for i in S for j in S))
   m=[[int(den*A[i][j]) for j in S]+[-den] for i in S]+[[1]*k+[0]]
   z=solve(m,[0]*k+[1])
   if z is not None and all(x>=0 for x in z[:-1]):
    assert z[-1]>=0;vals.append(z[-1])
 print('PASS copositive support minima',alpha,beta,len(vals),min(vals))

def unpack(s):
 k=s[0];fields=s[1:].split(',');y=tuple(int(c) if c.isdigit() else 96-ord(c) for c in fields[0])
 assert len(y)==8 and any(y)
 if k=='i':assert len(fields)==1;return k,y,0,0
 assert all(v>=0 for v in y)
 if k=='e':assert len(fields)==1;return k,y,0,0
 assert k=='c' and len(fields)==3
 w,sgn=map(int,fields[1:]);assert w in C and w and sgn in (-1,1)
 z=prod(y[i] for i in range(8) if w>>i&1);r=isqrt(z);assert r*r==z
 return k,y,w,sgn*r

def quadratures():
 check_copositive(F(19,32),F(1,4));check_copositive(F(2,3),F(1,12))
 vs=vertices();reps=sorted(v for v in vs if v[-1]>=0);assert len(vs)==50 and len(reps)==34
 assert vs==set(reps)|{(*v[:-1],-v[-1]) for v in reps}
 B,Q=basis(6),basis(4);assert len(B)==21 and [len(q) for q in Q]==[8,8,8,8,4,4]
 M=[[lap(b)[q[0][0]]*len(q) for q in Q] for b in B]
 # independently check Delta B is the resulting signed-orbit expansion
 for b,row in zip(B,M):
  D=lap(b);rhs=Counter()
  for q,k in zip(Q,row):
   assert k%len(q)==0
   for e,s in q:rhs[e]+=s*k//len(q)
  assert all(D[e]==rhs[e] for e in set(D)|set(rhs))
 lines=Path(__file__).with_name('twist8_atoms_agent35.txt').read_text().splitlines();atoms=list(map(unpack,lines[0].split()))
 assert len(lines)==35 and len(atoms)==len(set(atoms))==131
 E=[[value(b,a) for b in B] for a in atoms];count=0
 for v,line in zip(reps,lines[1:]):
  ix=list(map(int,line.split()));assert len(ix)==len(set(ix)) and all(0<=i<len(atoms) for i in ix)
  target=[sum(x*y for x,y in zip(row,(F(1),*v))) for row in M]
  w=positive_weights([E[i] for i in ix],target);count+=len(w)
  yield v,[(x,atoms[i]) for x,i in zip(w,ix)]
 assert count==419
 print('PASS 50 exact vertices, 34 representatives, 714 positive quadrature identities, 419 atoms (131 distinct)')

if __name__=='__main__':list(quadratures())
