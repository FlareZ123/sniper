"""Exact coefficient separator and independent evaluation for n=6,r=5."""
from pathlib import Path
from itertools import permutations
from collections import Counter
from math import factorial,prod
import json
import sympy as sp
import quintic_graph_search_agent60 as q

root=Path(__file__).parent
trees=[
 [(0,5),(1,5),(2,5),(3,5),(4,5)],
 [(0,5),(1,5),(2,4),(3,4),(4,5)],
 [(0,4),(1,5),(2,5),(3,5),(4,5)],
 [(0,4),(1,3),(2,5),(3,5),(4,5)],
 [(0,3),(1,5),(2,5),(3,4),(4,5)],
 [(0,3),(1,2),(2,5),(3,4),(4,5)],
]
n=6;graphs=[];aut=[]
for edges in trees:
 T=[[0]*n for _ in range(n)]
 for i,j in edges:T[i][j]=T[j][i]=1
 G=[[int(i!=j)-T[i][j]for j in range(n)]for i in range(n)]
 graphs.append(q.canonical_general(G))
 aut.append(sum(all(T[i][j]==T[p[i]][p[j]]for i in range(n)for j in range(i+1,n))for p in permutations(range(n))))
columns=[q.graph_coefficients(g,include_ones=True)for g in graphs]
target={lam:sp.Rational(c)*n**(2*n-4)for lam,c in q.target_coefficients(n=n,r=n-1,include_ones=True).items()}
rows=sorted(set(target).union(*(set(c)for c in columns)),reverse=True)
# target_coefficients already divides monomial coefficients by the full-orbit factor.
b=sp.Matrix([target.get(lam,0)for lam in rows])
A=sp.Matrix([[col.get(lam,0)for col in columns]for lam in rows])
sol,params=A.gauss_jordan_solve(b)
assert params.rows==0 and A*sol==b
pivots=list(A.T.rref()[1]);M=A[pivots,:];smallb=b[pivots,:]
e=sp.zeros(6,1);e[5]=1
functional=M.T.inv()*e
assert (functional.T*M)==e.T
value=(functional.T*smallb)[0]
assert value==-6
report={'n':n,'trees':trees,'automorphisms':aut,'full_orbit_raw_coefficients':[str(x)for x in sol],
 'labeled_tree_raw_coefficients':[str(sol[i]*aut[i])for i in range(6)],'full_coordinate_count':len(rows),
 'selected_partitions':[rows[i]for i in pivots],'selected_matrix':[[int(x)for x in row]for row in M.tolist()],
 'selected_raw_target':[str(x)for x in smallb],'separator':[str(x)for x in functional],
 'separator_value':str(value),'minor_determinant':str(M.det())}
print(json.dumps(report,indent=2),flush=True)
# Independent of coefficient expansion: direct univariate resultant at integer roots,
# and orbit products evaluated from the six explicit edge lists.
t=sp.Symbol('t')
samples=[(0,1,2,3,4,5),(0,1,2,3,4,6),(0,1,2,3,5,7),(0,1,2,4,6,9),(0,1,3,5,8,13),(0,2,5,7,11,17)]
Evals=[];Vals=[]
for xs in samples:
 P=prod(t-x for x in xs);val=int(sp.discriminant(sp.diff(P,t),t));vals=[]
 for edges in trees:
  old={tuple(sorted(e))for e in edges};nonedges=[(i,j)for i in range(n)for j in range(i+1,n)if(i,j)not in old]
  vals.append(sum(prod((xs[p[i]]-xs[p[j]])**2 for i,j in nonedges)for p in permutations(range(n))))
 assert sum(sol[j]*vals[j]for j in range(6))==val
 Evals.append(vals);Vals.append(val)
assert sp.Matrix(Evals).rank()==6
assert sp.Matrix(Evals)*sol==sp.Matrix(Vals)
report['evaluation_samples']=[list(x)for x in samples];report['evaluation_rank']=6
report['evaluation_values']=Vals
# Verify the positive cases in every symmetric coefficient coordinate.
small_cases={
 3:([[(0,2),(1,2)]],[2]),
 4:([[(0,3),(1,3),(2,3)],[(0,3),(1,2),(2,3)]],[10,4]),
 5:([[(0,4),(1,4),(2,4),(3,4)],[(0,3),(1,4),(2,4),(3,4)],
      [(0,3),(1,2),(2,4),(3,4)]],[76,28,4]),
}
report['positive_small_cases']=[]
for size,(small_trees,weights) in small_cases.items():
 small_columns=[];small_aut=[]
 for edges in small_trees:
  T=[[0]*size for _ in range(size)]
  for i,j in edges:T[i][j]=T[j][i]=1
  G=[[int(i!=j)-T[i][j]for j in range(size)]for i in range(size)]
  small_columns.append(q.graph_coefficients(q.canonical_general(G),include_ones=True))
  small_aut.append(sum(all(T[i][j]==T[p[i]][p[j]]for i in range(size)for j in range(i+1,size))for p in permutations(range(size))))
 small_target={lam:sp.Rational(c)*size**(2*size-4) for lam,c in q.target_coefficients(n=size,r=size-1,include_ones=True).items()}
 small_rows=set(small_target).union(*(set(col)for col in small_columns))
 for lam in small_rows:
  assert sum(sp.Rational(w,a)*col.get(lam,0)for w,a,col in zip(weights,small_aut,small_columns))==small_target.get(lam,0)
 report['positive_small_cases'].append({'n':size,'trees':small_trees,'labeled_tree_raw_coefficients':weights,'full_coordinate_count':len(small_rows)})
 print(f'PASS: n={size} positive identity in all {len(small_rows)} symmetric coordinates',flush=True)
(root/'tree_complement_obstruction_agent60.json').write_text(json.dumps(report,indent=2))
print('PASS: full polynomial identity, exact separating minor, six independent resultant/orbit evaluations, evaluation rank6, all positive small cases',flush=True)
