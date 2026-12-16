"""Exact Smith computations for the six five-sage involution subproblems.
General formulas are proved in the manuscript. Requires SymPy.
"""
import itertools as I
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form
P=list(I.permutations(range(5)))
R=[[(5,p[0],p[1]),p[:3],p[1:4],p[2:],(p[3],p[4],5)]for p in P]
V=sorted(set(sum(R,[])))
acts=[((1,0,3,2,4),False,0),((1,0,3,2,4),False,1),((0,1,2,3,4),True,0),((0,1,2,3,4),True,1),((1,0,2,3,4),True,1),((1,0,3,2,4),True,1)]
expected=[(50,60,37,0),(50,60,38,1),(50,60,35,0),(50,60,40,5),(47,60,35,0),(48,56,34,0)]
# Mode 4 is (01)R: no fixed seating since reversal has two transpositions;
# mode 5 is (01)(23)R: 8 fixed seatings, hence 56 free seat orbits.
for mode,(g,rev,flip) in enumerate(acts):
 eps=-1 if flip else 1;g=g+(5,)
 def action(v):
  a=tuple(g[x]for x in v);return a[::-1]if rev else a
 O=sorted({min(v,action(v))for v in V if eps==1 or action(v)!=v});idx={v:i for i,v in enumerate(O)}
 Q=sorted({min(p,action(p))for p in P if eps==1 or action(p)!=p});rows=[]
 for p in Q:
  row=[0]*len(O)
  for v in R[P.index(p)]:
   if v==action(v) and eps==-1:continue
   row[idx[min(v,action(v))]]+=eps if v>action(v)else 1
  rows.append(row)
 D=smith_normal_form(Matrix(rows),domain=ZZ);d=[abs(int(D[i,i]))for i in range(min(D.shape))if D[i,i]]
 assert set(d)<={1,2};z=(len(O),len(Q),len(d),d.count(2));print(mode,z,flush=True);assert z==expected[mode],(mode,z,expected[mode])
 # Also inspect invariant channel in the symbol-swapping modes.
 if flip:
  O=sorted({min(v,action(v))for v in V});idx={v:i for i,v in enumerate(O)};Q=sorted({min(p,action(p))for p in P});rows=[]
  for p in Q:
   row=[0]*len(O)
   for v in R[P.index(p)]:row[idx[min(v,action(v))]]+=1
   rows.append(row)
  D=smith_normal_form(Matrix(rows),domain=ZZ);d=[abs(int(D[i,i]))for i in range(min(D.shape))if D[i,i]];assert set(d)<={1,2};z=(len(O),len(Q),len(d),d.count(2));print('invariant channel',mode,z,flush=True)
  assert z=={1:(50,60,37,0),3:(50,60,35,0),4:(53,60,40,1),5:(52,64,41,3)}[mode]
