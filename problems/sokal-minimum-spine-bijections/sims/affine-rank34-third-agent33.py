"""Exact rank-three/four third band via finite gap-type polynomial certificates."""
from itertools import permutations,product
from functools import lru_cache
from math import factorial
import sympy as S
from sympy.polys.rings import ring
from sympy import QQ
a,z,u=S.symbols('a z u');L=a+z
D=4
phi=[S.S(0),S.S(1)]
for n in range(2,D+3):
 p=sum(phi[j]*u**j for j in range(1,len(phi)))
 q=sum(sum(z**j/factorial(j)*a**(k-j) for j in range(k+1))*S.Poly(p**k,u).nth(n-1) for k in range(n))
 phi.append(S.expand(q/n))
p=sum(phi[j]*u**j for j in range(1,len(phi)))
logs=[0]+[S.expand(sum(a**k/k*S.Poly(p**k,u).nth(j) for k in range(1,j+1))) for j in range(1,D+1)]
Es=[S.S(1)]
for n in range(1,D+1):Es.append(S.expand(sum(j*(logs[j]*u**j+phi[j+2]*u**(j+2))*Es[n-j] for j in range(1,n+1))/n))
@lru_cache(None)
def amom(n,q):
 P=S.Poly(Es[q],u);return S.expand(factorial(n)*sum(P.nth(n-2*j)*L**j/(2**j*factorial(j)) for j in range(n//2+1)))
beta=[S.S(1),-a,-a*(2*a+z)]
def pb(x,n):return S.sympify(S.prod(x-i for i in range(n)))/factorial(n)
@lru_cache(None)
def kmom(n,q):
 return S.expand(sum(beta[l]*pb(-l,h)*amom(n+h,q-2*l-h) for l in range(q//2+1) for h in range(q-2*l+1)))
def sign(p):return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
def det(M):return S.expand(sum(sign(p)*S.prod(M[i][j] for i,j in enumerate(p)) for p in permutations(range(len(M)))))
def conv(A,B,n):return [S.expand(sum(A[i]*B[j-i] for i in range(j+1))) for j in range(n+1)]
@lru_cache(None)
def md(K,J,n):
 s=len(K);out=[S.S(0)]*(n+1)
 for p in permutations(range(s)):
  q=[S.S(1)]+[S.S(0)]*n
  for i,j in enumerate(p):q=conv(q,[kmom(K[i]+J[j],k) for k in range(n+1)],n)
  out=[x+sign(p)*y for x,y in zip(out,q)]
 return tuple(S.expand(x) for x in out)
def parts(n,m):
 if not m:
  if n==0:yield ()
  return
 for j in range(n+1):
  for pp in parts(n-j,m-1):
   if not pp or j>=pp[0]:yield (j,)+pp
def V(L):return S.prod(L[j]-L[i] for i in range(len(L)) for j in range(i+1,len(L)))
c=S.Symbol('c');g=S.symbols('g:4');h=S.symbols('h:4')
@lru_cache(None)
def bulk(s):
 U=tuple(sum(g[:i]) for i in range(s));W=tuple(c+sum(h[:i]) for i in range(s))
 K=[(n,tuple(i+p for i,p in enumerate(reversed(part)))) for n in range(5) for part in parts(n,s)]
 db={}
 for n,ks in K:
  for side,Z in ((0,U),(1,W)):
   db[side,ks]=S.cancel(det([[pb(i,j) for j in ks] for i in Z])/V(Z));assert S.denom(db[side,ks]).is_number
 out=[S.S(0)]*3
 for n,ks in K:
  if not db[0,ks]:continue
  for m,js in K:
   if n+m>4:continue
   base=db[0,ks]*db[1,js]
   if not base:continue
   ms=md(ks,js,4-n-m)
   for j in range(3):
    if 2*j>=n+m:out[j]+=base*ms[2*j-n-m]
 out=tuple(S.expand(p) for p in out)
 assert S.expand(out[0]-L**(s*(s-1)//2)/S.prod(factorial(i) for i in range(s)))==0
 print('bulk rank',s,'normalized terms',[len(S.Add.make_args(p)) for p in out],flush=True)
 return out
mm=[S.S(1)]
for n in range(8):mm.append(S.expand((n+1)*L*mm[n]+a*a*S.diff(mm[n],a)+a*sum(mm[l]*mm[n-l] for l in range(n+1))))
def bb(n,j):return [mm[n],z*mm[n]+mm[n+1],z*z*mm[n]+(a+3*z)*mm[n+1]+mm[n+2]][j]
X=S.symbols('x:6');Y=S.symbols('y:6')
def cases(rr,X):
 rest=tuple(1+X[i] for i in range(2,rr-1))
 return [((3+X[0],1+X[1])+rest,[(0,0)]),((2,1+X[1])+rest,[(0,0),(1,2)]),((1,2+X[1])+rest,[(0,0),(1,1)]),((1,1)+rest,[(0,0),(1,1),(2,2)])]
@lru_cache(None)
def bterms(s,j):return S.Poly(bulk(s)[j],a,z,c,*g[:s-1],*h[:s-1]).terms()
for rr in (3,4):
 s=rr-1;bulk(s); count=0;bad=[]
 R,*gens=ring((a,z)+X[:rr-1]+Y[:rr-1],QQ)
 @lru_cache(None)
 def tail_coeff(s,U,W,j):
  vals=[gens[0],gens[1],R.from_expr(U[0]+W[0])]+[R.from_expr(U[i+1]-U[i]) for i in range(s-1)]+[R.from_expr(W[i+1]-W[i]) for i in range(s-1)]
  terms=bterms(s,j); maxima=[max(e[k] for e,c0 in terms) for k in range(len(vals))]
  powers=[[R.one]+[v**n for n in range(1,mx+1)] for v,mx in zip(vals,maxima)]
  out=R.zero
  for e,c0 in terms:
   p0=R.ground_new(QQ.convert(c0))
   for k,n in enumerate(e):
    if n:p0*=powers[k][n]
   out+=p0
  for Z in (U,W):
   for i in range(s):
    for k in range(i+1,s):out*=R.from_expr(Z[k]-Z[i])
  return out
 for n0 in range(rr-1):
  for ic,(gaps,rows) in enumerate(cases(rr,X)):
   for jc,(gaps2,cols) in enumerate(cases(rr,Y)):
    if jc<ic:continue
    I=[sum(gaps[:i]) for i in range(rr)];J=[n0+sum(gaps2[:i]) for i in range(rr)];ans=R.zero
    for ri,rd in rows:
     for ci,cd in cols:
      delta=rd+cd
      if delta>2:continue
      U=tuple(I[i] for i in range(rr) if i!=ri);W=tuple(J[j] for j in range(rr) if j!=ci)
      for q in range(3-delta):ans+=(-1)**(ri+ci)*R.from_expr(bb(n0+delta,q))*tail_coeff(s,U,W,2-delta-q)
    neg=[(m,c0) for m,c0 in ans.items() if c0<0]
    count+=len(ans);print('rank',rr,'n0',n0,'types',ic,jc,'terms',len(ans),'neg',len(neg),flush=True)
    if neg:bad.append((n0,ic,jc,neg[:2]))
 print('RANK',rr,'coefs',count,'BAD',bad,flush=True)
 assert not bad
D0=mm[0]*mm[2]-mm[1]**2;A0=mm[0]*mm[3]-mm[1]*mm[2]
count=0
for u0 in (1,2+X[0]):
 for U0 in (1,2+Y[0]):
  I=(0,1,1+u0,2+u0+X[1]);J=(0,1,1+U0,2+U0+Y[1]);U=I[2:];W=J[2:]
  ans=R.from_expr(D0)*tail_coeff(2,U,W,1)+R.from_expr(2*z*D0+A0)*tail_coeff(2,U,W,0)
  if u0==1:ans-=R.from_expr(A0)*tail_coeff(2,(1,I[3]),W,0)
  if U0==1:ans-=R.from_expr(A0)*tail_coeff(2,U,(1,J[3]),0)
  assert all(co>=0 for co in ans.values()),(u0,U0)
  count+=len(ans)
print('Rank 4 k=2 one-above-minimum coefficients',count,flush=True)
