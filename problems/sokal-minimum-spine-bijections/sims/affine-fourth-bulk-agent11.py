"""Sixth-order formal Gaussian bulk calculation, normalized a+z=1."""
from collections import Counter, defaultdict
from itertools import product, permutations
from functools import lru_cache
from math import factorial, comb
from sympy import QQ
from sympy.polys.rings import ring
D=6
P,p=ring('p',QQ); PY,pp,y=ring('p,y',QQ); PR,pr,r=ring('p,r',QQ)
# exact truncated series in u with coefficients in Q[p]
def trunc(a,n):return (a+[P.zero]*n)[:n]
def smul(a,b,n):
 c=[P.zero for _ in range(n)]
 for i,x in enumerate(a[:n]):
  if x:
   for j,w in enumerate(b[:n-i]):
    if w:c[i+j]+=x*w
 return c
def spow(a,k,n):
 c=[P.one]
 for _ in range(k):c=smul(c,a,n)
 return trunc(c,n)
phi=[P.zero,P.one]
for n in range(2,D+3):
 c=P.zero
 for k in range(n):c+=sum((1-p)**j*p**(k-j)/factorial(j) for j in range(k+1))*spow(phi,k,n)[n-1]
 phi.append(c/n)
L=[sum(p**k/k*spow(phi,k,D+1)[j] for k in range(1,j+1)) for j in range(D+1)]
# A_n(0)=n! [u^n](1-p phi(u))^-1; beta inverse ordinary series
A=[factorial(n)*sum(p**k*spow(phi,k,D+1)[n] for k in range(n+1)) for n in range(D//2+1)]
beta=[P.one]
for n in range(1,D//2+1):beta.append(-sum(A[j]*beta[n-j] for j in range(1,n+1)))
print('beta',beta,flush=True)
# E_j(u), polynomial dict in u, coefficients Q[p]
def umul(A,B):
 C=defaultdict(lambda:P.zero)
 for i,x in A.items():
  for j,w in B.items():C[i+j]+=x*w
 return dict(C)
E=[{0:P.one}]
for n in range(1,D+1):
 C=defaultdict(lambda:P.zero)
 for j in range(1,n+1):
  for k,v in umul({j:L[j],j+2:phi[j+2]},E[n-j]).items():C[k]+=v*j/n
 E.append(dict(C))
H=[PY.one,y]
for i in range(2,3*D+1):H.append(y*H[-1]-(i-1)*H[-2])
def lift(x):return PY.from_dict({(e[0],0):c for e,c in x.items()})
d=[sum((lift(c)*H[j] for j,c in e.items()),PY.zero) for e in E]
kill=[]
for j in range(D+1):
 kill.append(sum((lift(beta[k])*(-1)**(j-2*k)*comb(k+j-2*k-1,j-2*k)*y**(j-2*k) for k in range(1,j//2+1)),PY.one if j==0 else PY.zero))
f=[sum((d[i]*kill[j-i] for i in range(j+1)),PY.zero) for j in range(D+1)]
l=[PY.zero]
for j in range(1,D+1):l.append(f[j]-sum((i*l[i]*f[j-i] for i in range(1,j)),PY.zero)/j)
print('log degrees',[(j,l[j].degree(y),len(l[j])) for j in range(1,D+1)],flush=True)
# symmetric power-sum products in y, coefficients Q[p]
ps=[{}]
for j in range(1,D+1):
 a=defaultdict(lambda:P.zero)
 for (i,k),co in l[j].items():a[(k,)]+=co*p**i
 ps.append(dict(a))
def mul(A,B):
 C=defaultdict(lambda:P.zero)
 for a,x in A.items():
  for b,w in B.items():C[tuple(sorted(a+b))]+=x*w
 return {k:v for k,v in C.items() if v}
def add(*As):
 C=defaultdict(lambda:P.zero)
 for A,m in As:
  for k,x in A.items():C[k]+=m*x
 return {k:v for k,v in C.items() if v}
W=[{():P.one}]
for j in range(1,D+1):W.append(add(*[(mul(ps[i],W[j-i]),QQ(i,j)) for i in range(1,j+1)]))
print('W sizes',[len(x) for x in W],flush=True)
@lru_cache(None)
def moment(ds):
 if not ds:return PR.one
 if ds[0]==0:return r*moment(ds[1:])
 if sum(ds)%2:return PR.zero
 k=ds[-1]-1;other=ds[:-1]
 v=sum((d*moment(tuple(sorted(other[:i]+other[i+1:]+(k+d-1,)))) for i,d in enumerate(other)),PR.zero)
 v+=sum((moment(tuple(sorted(other+(i,k-1-i)))) for i in range(k)),PR.zero)
 return v
def liftpr(x):return PR.from_dict({(e[0],0):c for e,c in x.items()})
def expect(A):return sum((liftpr(c)*moment(ds) for ds,c in A.items() if sum(ds)%2==0),PR.zero)
@lru_cache(None)
def distinct(part):
 if not part:return {():P.one}
 v=part[-1]; rest=part[:-1]
 return add((mul({(v,):P.one},distinct(rest)),1),*[(distinct(tuple(sorted(rest[:i]+(k+v,)+rest[i+1:]))),-1) for i,k in enumerate(rest)])
def parts(n,m=None):
 if n==0:yield ();return
 if m is None:m=n
 for i in range(min(n,m),0,-1):
  for pp in parts(n-i,i):yield (i,)+pp
def mult(part):return __import__('math').prod(factorial(c) for c in Counter(part).values())
def falling(n,k):return __import__('math').prod(n-i for i in range(k))
G={}
for n in range(D+1):
 for part in parts(n):
  f=expect(mul(distinct(tuple(sorted(part))),W[D-n]));g,rem=f.div(PR(falling(r,len(part))))
  assert not rem,(part,rem)
  G[part]=g/mult(part)

# Convert ordered distinct-coordinate products to centered power sums V_j.
# Retain a separate ring from the previous calculation.
R,p0,r0,c=ring('p,r,c',QQ); T,t,e=ring('t,e',QQ)
GG={part:R.from_dict({(*key,0):co for key,co in g.items()}) for part,g in G.items()}
@lru_cache(None)
def bcoef(k):
 pol=falling(t+e,k)/factorial(k) if k else T.one
 C=defaultdict(lambda:R.zero)
 for (i,j),co in pol.items():C[j]+=co*c**i
 return dict(C)
@lru_cache(None)
def distinct_center(part):
 if not part:return {():R.one}
 v0=part[-1]; rest=part[:-1];ans=defaultdict(lambda:R.zero)
 for key,co in distinct_center(rest).items():ans[tuple(sorted(key+(v0,)))]+=co
 for i,j in enumerate(rest):
  for key,co in distinct_center(tuple(sorted(rest[:i]+(j+v0,)+rest[i+1:]))).items():ans[key]-=co
 return {key:co for key,co in ans.items() if co}
F=defaultdict(lambda:R.zero)
for part,g in GG.items():
 for vv in product(*(bcoef(k).items() for k in part)):
  ds=tuple(sorted(d for d,_ in vv));co=g*__import__('math').prod(x for _,x in vv)
  for powers,v0 in distinct_center(ds).items():
   if 1 in powers:continue
   F[tuple(k for k in powers if k>1)]+=co*v0*r0**powers.count(0)
F={key:v for key,v in F.items() if v}
assert set(F)=={(),(2,),(3,),(4,),(2,2),(5,),(2,3),(6,),(2,4),(3,3),(2,2,2)}
assert F[(5,)]==r0*(r0+1)*(r0+2)*(1-p0*p0)/48
assert F[(2,3)]==-2*F[(5,)]
assert F[(6,)]==r0*r0*(r0+1)/144
assert F[(2,4)]==-r0*(r0-2)*(r0+1)/48
assert F[(3,3)]==-r0*(r0+1)/36
assert F[(2,2,2)]==r0*(r0-1)*(r0+1)/48

# Homogenize every a,z coefficient separately, then test the two quadratic
# discriminants with half of the fourth-degree budget allocated to each.
T,h,v=ring('h,v',QQ)
@lru_cache(None)
def sbase(j,k,s0,c0,slope):return (s0+slope*h)**j*(c0+v)**k

def test_bulk(s0,c0,slope,deg):
 counts=[0]*8
 for poly in F.values():
  high=defaultdict(lambda:T.zero)
  for (i,j,k),co in poly.items():
   if i>deg:high[i]+=co*sbase(j,k,s0,c0,slope)
  assert all(not q for q in high.values())
 for ell in range(deg+1):
  H=lambda poly:sum((co*comb(deg-i,ell-i)*sbase(j,k,s0,c0,slope) for (i,j,k),co in poly.items() if i<=ell),T.zero)
  const=H(F[()]);A=H(F[(2,)]);B=-H(F[(3,)]);C=H(F[(2,2)]);D=-H(F[(4,)]);K=H(F[(5,)]);E=C-D;J=H(r0*r0*(r0+1)/180)
  tests=[const,A,B,D,K,E,2*A*E-B*B,2*E*J-(QQ(9,8)*K)**2]
  for i,q in enumerate(tests):
   counts[i]+=len(q);assert all(x>=0 for x in q.values()),(s0,c0,ell,i)
 print('Centered bulk',s0,c0,slope,deg,counts,'PASS',flush=True)
 return counts
assert test_bulk(5,0,1,12)==[637,390,187,195,48,195,910,312]
assert test_bulk(4,1,0,9)==[70,50,29,30,9,30,70,30]
assert test_bulk(3,2,0,6)==[49,35,20,21,6,21,49,21]

# Both minimizing cut gaps >=3: subtract the worst possible negative boundary
# Toeplitz correction and both excess-three swaps. Homogeneous degree 12.
S,pp,kk,tt,rr,cc=ring('p,k,t,r,c',QQ)
P0=S.from_dict({(i,0,0,j,l):co for (i,j,l),co in F[()].items()})
N=kk*(kk+tt-1);M=2*kk+tt-2;U=N+kk+(N+M+1)*pp
expr=P0-U*(U+1+2*pp)-rr*(rr+1)*(rr+2)*U*(U+1+2*pp)*(U+2+4*pp)/3
T,u,w,h,v=ring('u,w,h,v',QQ)
cases=[]
for d in range(-1,7):
 if d<=2:cases.extend([(d,T(1),max(0,3-d)+w),(d,T(2),max(0,1-d)+w),(d,3+u,w)])
 else:cases.append((d,1+u,w))
cases.append((7+h,1+u,w))
count=0
for d,K,tt0 in cases:
 s=2*K+tt0+d; C=2*K+tt0+4 if isinstance(d,int) else s-2
 powers=[[T.one]+[x**i for i in range(1,13)] for x in (K,tt0,s,C+v)]
 result=[T.zero for _ in range(13)]
 for (i,j,l,m,n),co in expr.items():
  b=co*powers[0][j]*powers[1][l]*powers[2][m]*powers[3][n]
  for x in range(i,13):result[x]+=b*comb(12-i,x-i)
 assert all(co>=0 for x in result for co in x.values()),(d,K,tt0)
 count+=sum(len(x) for x in result)
print('Minimizing gaps >=3',count,'PASS',flush=True)
