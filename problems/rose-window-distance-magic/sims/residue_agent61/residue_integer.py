"""Exact integer feasibility, forced collision, and fixed-row completion."""
import sys
from collections import Counter
from sympy import Matrix, linsolve, expand
from sympy.matrices.normalforms import hermite_normal_form
from residue_complete import complete,frames
q=int(sys.argv[1]);V=(([2,4,6,8],[0,1,9,10]),([2,3,8,9],[0,4,7,11]),([0,5,8,13],[4,6,7,9]));D=[10,11,13]
cols=[];coeff=[];rhs=[];tp=[]
for t in range(3):
 for a in range(q):
  v=[0]*q;m=[0]*q;b=[0]*q
  for tr,S in enumerate(V[t]):
   sg=(-1)**tr
   for s in S:
    for z,sign,slope in [(a+s,sg,1),(-a-D[t]-1+s,-sg,-1)]:
     j=z%q;v[j]+=sign;m[j]+=sign*slope;b[j]-=sign*(z//q)
  cols.append(v);coeff.append(m);rhs.append(b);tp.append(t==0)
U=(2,4,1,8);W=(1,3,4,5);F=frames(W);ct=Counter()
for l in sys.stdin:
 ix=list(map(int,l.split()));h=len(ix);assert sum(tp[k]for k in ix)%2
 assert all(sum(cols[k][j]for k in ix)==0 for j in range(q))
 M=Matrix([[coeff[k][j]for k in ix]for j in range(q)]);B=Matrix([sum(rhs[k][j]for k in ix)for j in range(q)])
 if hermite_normal_form(M)!=hermite_normal_form(M.row_join(B)):
  ct['integer-inconsistent']+=1;continue
 R=next(iter(linsolve((M,B))))
 centers=[expand(2*(q*r+k%q)+D[k//q]+1) for r,k in zip(R,ix)]
 L=[expand((c if j<2 else -c)+sg*f) for c,k in zip(centers,ix) for j,f in enumerate(F[k//q]) for sg in (-1,1)]
 if len(set(L))<len(L):ct['forced-collision']+=1;continue
 if not set().union(*(c.free_symbols for c in centers)):
  assert all(c.is_Integer for c in centers)
  hor=[(k//q,int(c))for k,c in zip(ix,centers)]
  got=complete(q,U,W,hor)
  if got is None:ct['fixed-row-impossible']+=1
  else:ct['WITNESS']+=1;print('WITNESS',hor,got,flush=True)
 else:
  ct['symbolic-residual']+=1;print('SYMBOLIC',ix,centers,flush=True)
print('DONE',ct,file=sys.stderr)
