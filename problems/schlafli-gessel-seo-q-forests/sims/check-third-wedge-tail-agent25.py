import sympy as sp
from sympy.polys.rings import ring
from functools import lru_cache
from fractions import Fraction as Q
from itertools import combinations
R,r,q,z=ring('r,q,z',sp.ZZ)
h={n:R.one for n in range(1,18)}
for n in h:
 for j in range(1,n):h[n]*=z+r*q**(j+1)+q**n
@lru_cache(None)
def det(rows,cols):
 if not rows:return R.one
 return sum((-1)**i*h[rows[0]+cols[i]]*det(rows[1:],cols[:i]+cols[i+1:]) for i in range(len(rows)))
# rho=d q^3, r=d q^2.
D=[(0,0,()),(0,0,()),(1,5,((1,4,1),)),(3,18,((1,4,1),(0,5,1),(1,5,1))),(6,42,((1,4,1),(0,5,1),(1,5,1),(0,7,3)))]
N=[(0,0,()),(0,0,((1,4,1),)),(1,6,((1,4,2),(1,5,1))), (3,21,((1,4,2),(1,5,1),(0,6,2),(1,6,1))), (6,48,((1,4,2),(1,5,1),(0,6,2),(1,6,1),(0,8,4)))]
D.append((9,81,((1,4,1),(0,5,1),(1,5,1),(0,7,3),(0,9,4))))
N.append((9,91,((1,4,2),(1,5,1),(0,6,2),(1,6,1),(0,8,4),(0,10,5))))
def hs(n):
 if n==1:return (0,0,())
 if n==2:return (0,0,((1,4,1),))
 if n==3:return (0,0,((1,5,1),(1,4,1)))
 return (0,0,((1,n+2,1),(1,n+1,1),(1,n,1),(0,n,n-4)))
@lru_cache(None)
def vertices(factors):
 if mode=='sub':
  lines=[(Q(1),Q(0),Q(0)),(Q(1),Q(0),Q(1,4)),(Q(1),Q(0),Q(1,8)),(Q(0),Q(1),Q(0)),(Q(-2),Q(1),Q(17,2))]
 else:
  lines=[(Q(1),Q(0),Q(1,4)),(Q(1),Q(0),Q(1)),(Q(0),Q(1),Q(0)),(Q(-4,3),Q(1),Q(26,3))]
 lines+= [(Q(-u),Q(1),Q(v)) for u,v,m in factors]
 pts=set()
 for (a,b,c),(d,e,f) in combinations(lines,2):
  delta=a*e-b*d
  if not delta:continue
  x=(c*e-b*f)/delta;y=(a*f-c*d)/delta
  if (0<=x<=Q(1,4) and 0<=y<=Q(17,2)+2*x) if mode=="sub" else (Q(1,4)<=x<=1 and 0<=y<=Q(26,3)+Q(4,3)*x):pts.add((x,y))
 return tuple(sorted(pts))
count=0
from math import lcm
import sys
mode=sys.argv[1] if len(sys.argv)>1 else "super"
assert mode in ("sub","super")
@lru_cache(None)
def bounds(scale,extra=(0,0),numscale=(0,0,())):
 a,b,fs=scale;ec,eq=extra;na,nb,nfs=numscale
 return [(x,y,a*x+b+sum(m*max(y,u*x+v) for u,v,m in fs)-ec*x-eq-(min(x,Q(1,4)-x) if mode=="sub" else 0)-2*(na*x+nb+sum(m*max(y,u*x+v) for u,v,m in nfs))) for x,y in vertices(fs+nfs)]
def check(poly,scale,extra=(0,0),name='',numscale=(0,0,())):
 global count
 v=bounds(scale,extra,numscale)
 worst=None;term=None;point=None
 for x,y,rhs in v:
  L=lcm(x.denominator,y.denominator,rhs.denominator);X=int(x*L);Y=int(y*L);B=int(rhs*L)
  coeff=(2*X+4*L,2*L,2*Y)
  val,pt=max((i*coeff[0]+j*coeff[1]+k*coeff[2]-B,(i,j,k)) for i,j,k in poly)
  val=Q(val,L)
  if worst is None or val>worst:worst=val;term=pt;point=(x,y)
 count+=len(poly)
 if worst>(0 if mode=="sub" else -1):
  print('FAIL',name,'max',worst,'term',term,'at',point,flush=True)
  return False
 print(name,'terms',len(poly),'margin',-worst,flush=True)
 return True

def mult(a,b):
 return a[0]+b[0],a[1]+b[1],a[2]+b[2]
# For each pivot, use exact mixed minor only at nearest tail coordinate.
# Beyond it, triangle bound by cofactors times individual moments.
valid=True
nhead=4 if mode=="sub" else 5
for s,start,ks,scales in [(1,nhead,range(nhead),D),(0,nhead+1,range(1,nhead+1),N)]:
 for k in ks:
  if s: rows=tuple(range(k+1));cols=tuple(range(1,k+1));scale=mult(D[k],D[k+1])
  else: rows=tuple(range(1,k+1));cols=tuple(range(1,k));scale=mult(N[k-1],N[k])
  n=2*start+s
  p=det(rows,cols+(start+s,))
  valid=check(p,mult(scale,hs(n)),name=f's{s} k{k} near{start}') and valid
  for i in rows:
   p=det(tuple(x for x in rows if x!=i),cols)
   for j in range(start+1,9):
    n=2*j+s;m=j+s+i
    valid=check(p,mult(scale,hs(n)),numscale=hs(m),name=f's{s} k{k} j{j} cofactor{i}') and valid
   j=9;n=2*j+s;m=j+s+i
   valid=check(p,scale,extra=(3,2*m*(m-1)-n*(n-1)+3),name=f's{s} k{k} far{i}') and valid
for k in range(1,nhead+1):
 p=det(tuple(range(k)),tuple(range(1,k+1)))
 valid=check(p,mult(N[k-1],N[k]),extra=(1,3),name=f'index0 k{k}') and valid
assert valid and count==(40188 if mode=='sub' else 245329)
print('valid=',valid,'monomials',count)
