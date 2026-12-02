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
# rho=d q^5; r=d q^4. 0<=alpha=log_q d<=1, beta<=23/2+3alpha/2.
D=[(0,0,()),(0,0,()),(1,7,((1,6,1),)),(3,24,((1,6,2),(1,7,1))),(6,54,((1,6,2),(0,7,1),(1,7,2),(1,8,1)))]
D.append((10,100,D[4][2]+((0,9,3),(1,9,1))))
D.append((15,165,D[5][2]+((0,11,5),)))
N=[(0,0,()),(0,0,((1,6,1),)),(1,8,((1,6,2),(1,7,1))),(3,27,((1,6,3),(1,7,2),(1,8,1))),(6,60,((1,6,3),(1,7,2),(1,8,2),(0,8,2),(1,9,1)))]
N.append((10,110,N[4][2]+((0,10,4),(1,10,1))))
N.append((15,180,N[5][2]+((0,12,6),)))
def hs(n):
 if n<=1:return (0,0,())
 return (0,0,tuple((1,n+k,1) for k in range(5-min(5,n-1),5))+(((0,n,n-6),) if n>6 else ()))
def mult(a,b):return a[0]+b[0],a[1]+b[1],a[2]+b[2]
def powref(a,k):return a[0]*k,a[1]*k,tuple((u,v,m*k) for u,v,m in a[2])
def sc(s,x,y):return s[0]*x+s[1]+sum(m*max(y,u*x+v) for u,v,m in s[2])
@lru_cache(None)
def vertices(factors):
 lines=[(Q(1),Q(0),Q(0)),(Q(1),Q(0),Q(1)),(Q(0),Q(1),Q(0)),(Q(-3,2),Q(1),Q(23,2))]
 lines+= [(Q(-u),Q(1),Q(v)) for u,v,m in factors]
 pts=set()
 for (a,b,c),(d,e,f) in combinations(lines,2):
  delta=a*e-b*d
  if not delta:continue
  x=(c*e-b*f)/delta;y=(a*f-c*d)/delta
  if 0<=x<=1 and 0<=y<=Q(23,2)+Q(3,2)*x:pts.add((x,y))
 return tuple(sorted(pts))
# Every coefficient has one leader in the open alpha interval. The
# two endpoint inequalities certify the uniform two-scale limit.
# Reference dominance and all extra leader triples are checked explicitly.
extra={
'D2':[], 'D3':[(0,8,-1)], 'D4':[(3,39,-1),(2,29,-1)],
'D5':[(7,86,-1),(6,75,-2),(5,65,-1),(2,48,1)],
'D6':[(12,152,-1),(10,141,-5),(10,130,-1),(9,119,-1),(6,103,1),(5,90,1),(0,62,1)],
'N1':[],'N2':[],'N3':[(0,10,-1)],'N4':[(3,44,-1),(2,33,-1)],
'N5':[(7,95,-1),(6,83,-2),(5,72,-1),(2,54,1)],
'N6':[(12,166,-1),(10,154,-6),(10,142,-1),(9,130,-1),(6,113,1),(5,99,1),(0,70,1)]}
def verify_leaders():
 checked=refchecked=0
 for isD in (True,False):
  scales=D if isD else N
  for k in range(2 if isD else 1,7):
   name=('D' if isD else 'N')+str(k)
   poly=det(tuple(range(0 if isD else 1,k if isD else k+1)),tuple(range(1,k+1)))
   tab={}
   for (i,j,l),a in poly.items():
    e=4*i+j;v=i+2*e
    if l not in tab or v>tab[l][0]:tab[l]=(v,i,e,a)
   for (i,j,l),a in poly.items():
    _,I,E,C=tab[l];e=4*i+j
    if (i,e,a)!=(I,E,C):
     assert i-I+2*(e-E)<0 and e<=E and (i-I)+(e-E)<=0,(name,i,e,l,a)
    if i+e==I+E:assert a*C>0,(name,i,e,l,a,C)
    checked+=1
   if name=='D5':
    top=max(5*i+j+13*l for i,j,l in poly)
    assert top==240 and sorted((i,l,c) for (i,j,l),c in poly.items() if 5*i+j+13*l==top)==[(10,10,1)]
   if name=='D6':
    top=max(5*i+j+13*l for i,j,l in poly)
    assert top==375 and sorted((i,l,c) for (i,j,l),c in poly.items() if 5*i+j+13*l==top)==[(9,19,-1),(15,15,1)]
   a,b,fs=scales[k];ref=r**a*q**b
   for u,v,m in fs:ref*=(z+r**u*q**v)**m
   deg=max(l for i,j,l in ref)
   for l in range(deg+1):
    _,I,E,C=tab[l];assert C>0
    terms=[(i,j,c) for (i,j,k0),c in ref.items() if k0==l]
    assert any((i,j)==(I,E) for i,j,c in terms)
    for i,j,c in terms:
     assert c>0 and j<=E and i-I+j-E<=0,(name,l,i,j,I,E)
     refchecked+=1
   assert [tab[l][1:] for l in range(deg+1,max(tab)+1)]==extra[name],(name,tab)
   if name=='D6':assert tab[15][1:]==(15,165,1)
   if name=='N6':assert tab[21][1:]==(15,180,1)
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
  coeff=(2*X+8*L,2*L,2*Y)
  if not poly:continue
  val,pt=max((i*coeff[0]+j*coeff[1]+k*coeff[2]-B,(i,j,k)) for i,j,k in poly)
  val=Q(val,L)
  if worst is None or val>worst:worst=val;term=pt;point=(x,y)
  assert val<=0, (name,x,y,val)
  assert val<=-(1-x)/4,(name,x,y,val)
  if name=='s1 k5 near6':assert val<=-(13-y)/10,(name,x,y,val)
  else:assert val<0,(name,x,y,val)
  if val>=0:ends.append((x,y,val))
 count+=len(poly)
 if worst is None:return True
 print(name,'terms',len(poly),'margin',-worst,'at',point,'term',term,'nonneg',ends[:8],flush=True)
 return worst<=0
valid=True
nhead=6
for s,start,ks,scales in [(1,nhead,range(nhead),D),(0,nhead+1,range(1,nhead+1),N)]:
 for k in ks:
  if s: rows=tuple(range(k+1));cols=tuple(range(1,k+1));scale=mult(D[k],D[k+1])
  else: rows=tuple(range(1,k+1));cols=tuple(range(1,k));scale=mult(N[k-1],N[k])
  n=2*start+s
  poly=det(rows,cols+(start+s,))
  if s==1 and k==5:
   top=max(5*i+j+13*l for i,j,l in poly)
   print('critical M56',top,sorted((i,l,c) for (i,j,l),c in poly.items() if 5*i+j+13*l==top),flush=True)
   assert top==393 and sorted((i,l,c) for (i,j,l),c in poly.items() if 5*i+j+13*l==top)==[(15,16,1)]
  valid=check(poly,mult(scale,hs(n)),name=f's{s} k{k} near{start}') and valid
  for i in rows:
   poly=det(tuple(x for x in rows if x!=i),cols)
   for j in range(start+1,13):
    n=2*j+s;m=j+s+i
    valid=check(poly,mult(scale,hs(n)),numscale=hs(m),name=f's{s} k{k} j{j} cofactor{i}') and valid
   j=13;n=2*j+s;m=j+s+i
   valid=check(poly,scale,extra=(5,2*m*(m-1)-n*(n-1)+10),name=f's{s} k{k} far{i}') and valid
for k in range(1,nhead+1):
 poly=det(tuple(range(k)),tuple(range(1,k+1)))
 valid=check(poly,mult(N[k-1],N[k]),extra=(1,5),name=f'index0 k{k}') and valid
assert valid
print('valid=',valid,'monomials',count,flush=True)
