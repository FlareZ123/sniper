#!/usr/bin/env python3
"""Symmetry-normalized branches for q25 high twin shapes with five parallel edges."""
from high_twin_sat import gen,neg,N,read_model
from shapes import E,shapes
from local_shapes import init
from itertools import permutations, product, combinations
from collections import defaultdict
import sys

def orbit_cases(t,i):
 shape=shapes(t)[i];ed,blocks,cls,masks,dom=init(shape)
 groups=defaultdict(list)
 for e,p in enumerate(ed):groups[p].append(e)
 B=next(g for g in groups.values() if len(g)==5);e0=B[0];x,y=2*e0,2*e0+1
 # All choices of two disjoint exterior triples, together with the common twin pair.
 cases={(a,b) for a,b in combinations(dom[x],2) if a&b==3<<x}
 # Generate adjacent transpositions of outside parallel pairs and singleton labels within block.
 perms=[]
 for p,g in groups.items():
  if g==B:continue
  for e,f in zip(g,g[1:]):
   z=list(range(N))
   for k in (0,1):z[2*e+k],z[2*f+k]=z[2*f+k],z[2*e+k]
   perms.append(z)
 for bl in blocks:
  g=[j for j in bl if j>=2*t]
  for a,b in zip(g,g[1:]):
   z=list(range(N));z[a],z[b]=z[b],z[a];perms.append(z)
 def act(m,p):return sum(1<<p[j] for j in range(N) if m>>j&1)
 out=[]
 while cases:
  a,b=min(cases);out.append((a,b));seen={(a,b)};todo=[(a,b)]
  while todo:
   m,n=todo.pop()
   for p in perms:
    x1=tuple(sorted((act(m,p),act(n,p))))
    if x1 not in seen:seen.add(x1);todo.append(x1)
  cases-=seen
 return B,out

def lex_le(s,a,b):
 # Lex comparison in supplied order (0<1), with exact prefix equivalence.
 eq=True
 for x,y in zip(a,b):
  if x==y:continue
  s.add(neg(eq),neg(x),y)
  if isinstance(x,bool) and isinstance(y,bool):return
  if x is True:neq=neg(y)
  elif x is False:neq=y
  elif y is True:neq=neg(x)
  elif y is False:neq=x
  else:
   neq=s.var();s.add(-neq,x,y);s.add(-neq,-x,-y);s.add(neq,-x,y);s.add(neq,x,-y)
  eq=s.conj(eq,neg(neq))

def gen_hard(t,i,k,full=False):
 B,cases=orbit_cases(t,i);m,n=cases[k]
 s,v,q,z,types,blocks,shape=gen(t,i,True,True,True)
 typ=[j//2 if j<2*t else j-t for j in range(N)]
 def V(i,j):return v[typ[i]][j]
 def A(i,j):return False if i==j else V(i,j)
 def K(i,j):return True if i==j and i<2*t else q[typ[i]][j]
 # Fix representative of the two V columns at the first full-parallel twin pair.
 e0=B[0]
 for h,mask in zip((2*e0,2*e0+1),(m,n)):
  for e,ty in enumerate(types):s.add(v[e][h] if mask>>ty[0]&1 else neg(v[e][h]))
 # Numeric order of V column masks in every twin pair. Because row-twin masks
 # contain both or neither endpoints, independent endpoint flips do not change any mask.
 for e in range(t):
  x,y=2*e,2*e+1
  lex_le(s,[V(j,x) for j in reversed(range(N))],[V(j,y) for j in reversed(range(N))])
 # Sort remaining full-parallel B row external incidence by outside label types.
 # This ignores endpoint order in every outside pair, so compatible with flips.
 outside=[f for f in range(N-t) if f not in B]
 bvec=[]
 for e in B[1:]:
  w=[]
  for f in outside:
   ty=types[f]
   if len(ty)==1:w.append(v[e][ty[0]])
   else:
    a,b=v[e][ty[0]],v[e][ty[1]]
    w.append(neg(s.conj(neg(a),neg(b))))
  bvec.append(w)
 for a,b in zip(bvec,bvec[1:]):lex_le(s,a,b)
 # Additional first-factor full-system constraints (without requiring P realized
 # by specific root); optional, the relaxed problem is usually faster.
 if full:
  G=[[False if i==j else s.var() for j in range(N)]for i in range(N)]
  D=[[False if i==j else s.var() for j in range(N)]for i in range(N)]
  def U(i,j):return True if i==j else G[i][j]
  for M,d in [(G,4),(D,5)]:
   for row in M:s.exact(row,d)
   for j in range(N):s.exact([M[i][j] for i in range(N)],d)
  # U,D rows must be transversals, exact-one over each V column.
  for i in range(N):
   for j in range(N):
    s.exact([s.conj(U(i,k),V(k,j))for k in range(N)],1)
    s.exact([s.conj(D[i][k],V(k,j))for k in range(N)],1)
   for e in range(t):
    s.add(neg(U(i,2*e)),neg(U(i,2*e+1)))
    s.add(neg(D[i][2*e]),neg(D[i][2*e+1]))
  # GD=J-U exact; use per-pair overlap switches and avoid U support.
  for i in range(N):
   for j in range(N):
    for k in range(N):s.add(neg(G[i][k]),neg(D[k][j]),neg(U(i,j)))
  for j,k in combinations(range(N),2):
   o=s.var()
   for h in range(N):
    s.add(neg(G[h][j]),neg(G[h][k]),o)
    s.add(neg(D[j][h]),neg(D[k][h]),-o)
 return s

if __name__=='__main__':
 t,i=int(sys.argv[1]),int(sys.argv[2]);B,cases=orbit_cases(t,i)
 if len(sys.argv)==3:print('B',B,'cases',len(cases),cases)
 else:
  k=int(sys.argv[3]);s=gen_hard(t,i,k,'full' in sys.argv);s.dump(sys.argv[4]);print(t,i,k,s.n,len(s.cl))
