import sympy as sp
from sympy.polys.rings import ring
from functools import lru_cache
from fractions import Fraction as Q
from itertools import combinations
from math import lcm
R,r,q,z=ring('r,q,z',sp.ZZ)
@lru_cache(None)
def h(n):
 a=R.one
 for j in range(1,n):a*=z+r*q**(j+1)+q**n
 return a
@lru_cache(None)
def det(rows,cols):
 if not rows:return R.one
 return sum((-1)**i*h(rows[0]+cols[i])*det(rows[1:],cols[:i]+cols[i+1:]) for i in range(len(rows)))
# rho=d q^4; r=d q^3. 0<=alpha=log_q d<=3/5, beta<=10+5alpha/3.
D=[(0,0,()),(0,0,()),(1,6,((1,5,1),)),(3,21,((1,5,2),(1,6,1))),(6,48,((1,5,2),(1,6,1),(0,7,2),(1,7,1))),(10,90,((1,5,2),(1,6,1),(0,7,2),(1,7,1),(0,9,4)))]
N=[(0,0,()),(0,0,((1,5,1),)),(1,7,((1,5,2),(1,6,1))),(3,24,((1,5,2),(1,6,2),(0,6,1),(1,7,1))),(6,54,((1,5,2),(1,6,2),(0,6,1),(1,7,1),(0,8,3),(1,8,1))),(10,100,((1,5,2),(1,6,2),(0,6,1),(1,7,1),(0,8,3),(1,8,1),(0,10,5)))]
def hs(n):
 if n<=1:return (0,0,())
 return (0,0,tuple((1,n+k,1) for k in range(4-min(4,n-1),4))+(((0,n,n-5),) if n>5 else ()))
def mult(a,b):return a[0]+b[0],a[1]+b[1],a[2]+b[2]
def powref(a,k):return a[0]*k,a[1]*k,tuple((u,v,m*k) for u,v,m in a[2])
def sc(s,x,y):return s[0]*x+s[1]+sum(m*max(y,u*x+v) for u,v,m in s[2])
@lru_cache(None)
def vertices(factors):
 lines=[(Q(1),Q(0),Q(0)),(Q(1),Q(0),Q(3,5)),(Q(0),Q(1),Q(0)),(Q(-5,3),Q(1),Q(10))]
 lines+= [(Q(-u),Q(1),Q(v)) for u,v,m in factors]
 pts=set()
 for (a,b,c),(d,e,f) in combinations(lines,2):
  delta=a*e-b*d
  if not delta:continue
  x=(c*e-b*f)/delta;y=(a*f-c*d)/delta
  if 0<=x<=Q(3,5) and 0<=y<=10+Q(5,3)*x:pts.add((x,y))
 return tuple(sorted(pts))
# Leading coefficient in d^i q^e z^k, with r=d*q^3. Each omitted
# monomial is bounded at both endpoints alpha=0,3/5; it is o(1)
# relative to the designated leader when d->infinity, d/q^(3/5)->0.
leaders={
 'D2':[(2,11,1),(1,6,1)],
 'D3':[(6,37,1),(5,32,2),(4,27,1),(3,21,1),(0,8,-1)],
 'D4':[(10,85,1),(9,80,2),(8,75,1),(7,69,1),(7,62,2),(7,55,1),(6,48,1),(3,36,-1),(2,27,-1)],
 'D5':[(14,163,1),(13,158,2),(12,153,1),(11,147,1),(11,140,2),(11,133,1),(10,126,1),(10,117,4),(10,108,6),(10,99,4),(10,90,1),(7,79,-1),(6,69,-2),(5,60,-1),(2,46,1)],
 'N1':[(1,5,1),(0,0,1)],
 'N2':[(4,23,1),(3,18,2),(2,13,1),(1,7,1)],
 'N3':[(8,59,1),(7,54,2),(6,49,1),(6,43,1),(5,37,2),(4,31,1),(3,24,1),(0,10,-1)],
 'N4':[(12,121,1),(11,116,2),(10,111,1),(10,105,1),(9,99,2),(8,93,1),(7,86,1),(7,78,3),(7,70,3),(7,62,1),(6,54,1),(3,41,-1),(2,31,-1)],
 'N5':[(16,217,1),(15,212,2),(14,207,1),(14,201,1),(13,195,2),(12,189,1),(11,182,1),(11,174,3),(11,166,3),(11,158,1),(10,150,1),(10,140,5),(10,130,10),(10,120,10),(10,110,5),(10,100,1),(7,88,-1),(6,77,-2),(5,67,-1),(2,52,1)]}
def verify_leaders():
 checked=0;refchecked=0
 for name,tab in leaders.items():
  k=int(name[1]);isD=name[0]=='D';scales=D if isD else N
  poly=det(tuple(range(0 if isD else 1,k if isD else k+1)),tuple(range(1,k+1)))
  found=set()
  for (i,j,l),a in poly.items():
   I,E,C=tab[l];e=3*i+j
   if (i,e,a)==(I,E,C):found.add(l)
   else:
    assert (i,e)!=(I,E) and e<=E and 5*(e-E)+3*(i-I)<0,(name,i,e,l,a)
   checked+=1
  assert found==set(range(len(tab)))
  # Reference positive polynomial has exactly the same leading monomial per
  # coefficient through its degree, ignoring harmless positive multiplicities.
  a,b,fs=scales[k];ref=r**a*q**b
  for u,v,m in fs:ref*=(z+r**u*q**v)**m
  # Here r is used as the variable d in the reference, not rho/q.
  deg=max(l for i,j,l in ref)
  for l in range(deg+1):
   I,E,C=tab[l];assert C>0
   terms=[(i,j,c) for (i,j,k0),c in ref.items() if k0==l]
   assert any((i,j)==(I,E) for i,j,c in terms)
   for i,j,c in terms:
    assert c>0 and j<=E and 5*(j-E)+3*(i-I)<=0,(name,l,i,j,I,E)
    refchecked+=1
  print(name,'leaders',len(tab),'terms',len(poly),'reference degree',deg,flush=True)
 print('leader monomials',checked,'reference monomials',refchecked,flush=True)
verify_leaders()
count=0
@lru_cache(None)
def bounds(scale,extra=(0,0),numscale=(0,0,())):
 return [(x,y,sc(scale,x,y)-extra[0]*x-extra[1]-2*sc(numscale,x,y)) for x,y in vertices(scale[2]+numscale[2])]
def check(poly,scale,extra=(0,0),name='',numscale=(0,0,())):
 global count
 v=bounds(scale,extra,numscale)
 worst=None;term=None;point=None;ends=[]
 for x,y,rhs in v:
  L=lcm(x.denominator,y.denominator,rhs.denominator);X=int(x*L);Y=int(y*L);B=int(rhs*L)
  coeff=(2*X+6*L,2*L,2*Y)
  if not poly:continue
  val,pt=max((i*coeff[0]+j*coeff[1]+k*coeff[2]-B,(i,j,k)) for i,j,k in poly)
  val=Q(val,L)
  if worst is None or val>worst:worst=val;term=pt;point=(x,y)
  assert val<=-(Q(3,5)-x), (name,x,y,val)
  if name=='s1 k4 near5':assert val<=-Q(1,10)*(11-y), (name,x,y,val)
  else:assert val<0,(name,x,y,val)
  if val>=0:ends.append((x,y,val))
 count+=len(poly)
 if worst is None:return True
 print(name,'terms',len(poly),'margin',-worst,'at',point,'term',term,'nonneg',ends[:8],flush=True)
 return worst<=0
valid=True
nhead=5
for s,start,ks,scales in [(1,nhead,range(nhead),D),(0,nhead+1,range(1,nhead+1),N)]:
 for k in ks:
  if s: rows=tuple(range(k+1));cols=tuple(range(1,k+1));scale=mult(D[k],D[k+1])
  else: rows=tuple(range(1,k+1));cols=tuple(range(1,k));scale=mult(N[k-1],N[k])
  n=2*start+s
  poly=det(rows,cols+(start+s,))
  valid=check(poly,mult(scale,hs(n)),name=f's{s} k{k} near{start}') and valid
  for i in rows:
   poly=det(tuple(x for x in rows if x!=i),cols)
   for j in range(start+1,11):
    n=2*j+s;m=j+s+i
    valid=check(poly,mult(scale,hs(n)),numscale=hs(m),name=f's{s} k{k} j{j} cofactor{i}') and valid
   j=11;n=2*j+s;m=j+s+i
   valid=check(poly,scale,extra=(4,2*m*(m-1)-n*(n-1)+6),name=f's{s} k{k} far{i}') and valid
for k in range(1,nhead+1):
 poly=det(tuple(range(k)),tuple(range(1,k+1)))
 valid=check(poly,mult(N[k-1],N[k]),extra=(1,4),name=f'index0 k{k}') and valid
assert valid
print('valid=',valid,'monomials',count,flush=True)

# Exact weighted top terms at rho=c q^(23/5), z=L q^11.
for rows,cols,W,terms in [(tuple(range(4)),tuple(range(1,5)),588,{(6,30,6):1}),(tuple(range(5)),tuple(range(1,6)),1030,{(5,45,13):-1,(10,60,10):1}),(tuple(range(5)),(1,2,3,4,6),1105,{(10,64,11):1})]:
 p=det(rows,cols);w=max(18*i+5*j+55*k for i,j,k in p)
 assert w==W and {(i,j,k):a for (i,j,k),a in p.items() if 18*i+5*j+55*k==W}==terms
print('critical leaders, strict nonexceptional margins and small-L bound PASS')
