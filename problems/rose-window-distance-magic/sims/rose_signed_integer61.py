# Integer row-moment feasibility for exact cyclic signed residue candidates.
# Usage: rose_signed_cyclic61 q H | python rose_signed_integer61.py q
import sys
from collections import Counter
from sympy import Matrix, linsolve, expand
from sympy.matrices.normalforms import hermite_normal_form
q=int(sys.argv[1]) if len(sys.argv)>1 else 23
V=(([2,4,6,8],[0,1,9,10]),([2,3,8,9],[0,4,7,11]),([0,5,8,13],[4,6,7,9]))
D=[10,11,13]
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
F=[(2,6,8,10),(-5,7,-3,-11),(3,-13,-5,1)]
ct=Counter()
for l in sys.stdin:
 if not l.startswith('RECORD '):continue
 h,*ix=map(int,l.split()[1:]);assert len(ix)==h and sum(tp[k]for k in ix)%2
 assert all(sum(cols[k][j]for k in ix)==0 for j in range(q))
 M=Matrix([[coeff[k][j]for k in ix]for j in range(q)]);B=Matrix([sum(rhs[k][j]for k in ix)for j in range(q)])
 ok=hermite_normal_form(M)==hermite_normal_form(M.row_join(B))
 if not ok:
  ct[h,"integer-inconsistent"]+=1;continue
 R=next(iter(linsolve((M,B))))
 centers=[2*(q*r+k%q)+D[k//q]+1 for r,k in zip(R,ix)]
 labels=[expand((c if j<2 else -c)+sg*f) for c,k in zip(centers,ix) for j,f in enumerate(F[k//q]) for sg in (-1,1)]
 if len(set(labels))<len(labels):ct[h,"forced-collision"]+=1
 else:
  ct[h,"unresolved"]+=1;print(l.strip(),centers,flush=True)
print('DONE',ct,file=sys.stderr)
