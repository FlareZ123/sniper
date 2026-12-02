"""All linear completion subsets for the first row; no support pruning."""
from seven_fraction_algebra_agent7 import geom,group,echelon_add,allowed,Search
from itertools import product
import sympy as sp
import sys

def init(idx):
 A,B,E,M=geom(2,5);s=Search(2,5);s.A=A;s.B=B;s.rows=()
 for (_,_,e),b in zip(E,M[idx]):
  if b:s.rows=echelon_add(s.rows,e)
 return s,group(2,5,E,M[idx])

def as_row(e,vs):
 p=sp.Poly(2*e,*vs,domain=sp.QQ);assert p.total_degree()<=1
 r=[p.coeff_monomial(1)]+[p.coeff_monomial(v) for v in vs];assert all(x.q==1 for x in r)
 return tuple(map(int,r))

def matrices(idx):
 s,Gs=init(idx);a,c,u,v,w=s.vars
 rs=[(as_row(a,s.vars),)]
 order=[0,4,1,2,3]
 for j in order:
  G=next(g for g in Gs if (0,j) in g);aa,bb=allowed(2,5,G,s.A,s.B,s.rows);vals=[s.av[i] for i in aa]+[s.bv[k] for k in bb]
  rows=set()
  for mask in product((0,1),repeat=len(vals)):
   L=sum(v for v,k in zip(vals,mask) if k)
   expr=(a+L-1) if j==0 or (j==4 and idx==0) else (a+c+L-1)/2 if j==4 else 1-L
   rows.add(as_row(expr,s.vars))
  rs.append(tuple(sorted(rows)))
 for M in product(*rs):yield M
if __name__=='__main__':
 idx=int(sys.argv[1]);n=0
 for M in matrices(idx):
  print(' '.join(str(v) for row in M for v in row));n+=1
 print('matrices',n,file=sys.stderr)
