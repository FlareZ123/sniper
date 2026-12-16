import sympy as sp
from sympy.polys.rings import ring
from functools import lru_cache
from fractions import Fraction as Q
from itertools import combinations
R,r,q,z=ring('r,q,z',sp.ZZ)
h={n:R.one for n in range(1,17)}
for n in h:
 for j in range(1,n):h[n]*=z+r*q**(j+1)+q**n
@lru_cache(None)
def det(rows,cols):
 if not rows:return R.one
 return sum((-1)**i*h[rows[0]+cols[i]]*det(rows[1:],cols[:i]+cols[i+1:]) for i in range(len(rows)))
# scale = c^a q^b prod(z+c^u q^v)^m
D=[(0,0,()),(0,0,()),(1,4,((1,3,1),)),(3,15,((1,3,1),(0,5,2))),(5,37,((1,3,1),(0,5,2),(0,7,3)))]
N=[(0,0,()),(0,0,((1,3,1),)),(1,5,((1,3,1),(0,4,1),(1,4,1))), (3,18,((1,3,1),(0,4,1),(1,4,1),(0,6,3))), (5,43,((1,3,1),(0,4,1),(1,4,1),(0,6,3),(0,8,4)))]
@lru_cache(None)
def vertices(factors):
 lines=[(Q(1),Q(0),Q(0)),(Q(1),Q(0),Q(1)),(Q(1),Q(0),Q(1,2)),(Q(0),Q(1),Q(0)),(Q(-3,2),Q(1),Q(7))]
 lines+= [(Q(-u),Q(1),Q(v)) for u,v,m in factors]
 pts=set()
 for (a,b,c),(d,e,f) in combinations(lines,2):
  delta=a*e-b*d
  if not delta:continue
  x=(c*e-b*f)/delta;y=(a*f-c*d)/delta
  if 0<=x<=1 and 0<=y<=7+Q(3,2)*x:pts.add((x,y))
 return tuple(sorted(pts))
count=0
@lru_cache(None)
def bounds(scale,extra=(0,0)):
 a,b,fs=scale;ec,eq=extra
 return [(x,y,a*x+b+sum(m*max(y,u*x+v) for u,v,m in fs)-ec*x-eq-min(x,1-x)) for x,y in vertices(fs)]
def check(poly,scale,extra=(0,0),name='',margin=Q(3,2)):
 global count
 v=bounds(scale,extra)
 worst=None;term=None;point=None
 for (i,j,k),coef in poly.items():
  val,pt=max((2*(i*x+i+j+k*y)-rhs,(x,y)) for x,y,rhs in v)
  if worst is None or val>worst:worst=val;term=(i,j,k,coef);point=pt
  count+=1
 assert worst<=-margin,(name,worst,term,point)
 print(name,'terms',len(poly),'margin',-worst,flush=True)
def mult(a,b):
 return a[0]+b[0],a[1]+b[1],a[2]+b[2]
for k in range(4):
 rows=tuple(range(k+1));cols=tuple(range(1,k+1))
 scale=mult(D[k],D[k+1])
 for j in range(4,8):
  n=2*j+1
  check(det(rows,cols+(j+1,)),mult(scale,(2,n*(n-1)+1,())),name=f'shift k{k} j{j}')
 j=8
 for i in rows:
  p=det(tuple(x for x in rows if x!=i),cols)
  n=2*j+1;m=j+1+i
  check(p,scale,extra=(2,2*m*(m-1)-n*(n-1)+1),name=f'shift k{k} far{i}')
for k in range(1,5):
 rows=tuple(range(1,k+1));cols=tuple(range(1,k))
 scale=mult(N[k-1],N[k])
 for j in range(5,8):
  n=2*j
  check(det(rows,cols+(j,)),mult(scale,(2,n*(n-1)+1,())),name=f'unshift k{k} j{j}')
 j=8
 for i in rows:
  p=det(tuple(x for x in rows if x!=i),cols)
  n=2*j;m=j+i
  check(p,scale,extra=(2,2*m*(m-1)-n*(n-1)+1),name=f'unshift k{k} far{i}')
assert count==66878
for k in range(1,5):
 p=det(tuple(range(k)),tuple(range(1,k+1)))
 check(p,mult(N[k-1],N[k]),extra=(1,2),name=f'index0 k{k}',margin=Q(1,2))
assert count==68742
print('All tropical tail and index-zero certificates passed:',count,'monomials.')
