"""Centered bulk coefficients via the formal Gaussian loop identity.
All variables are normalized by a+z=1, p=a/(a+z).
"""
from collections import Counter, defaultdict
from itertools import product
from functools import lru_cache
from math import factorial, comb, prod
from sympy import QQ
from sympy.polys.rings import ring
import time
D=6
P,p=ring('p',QQ); PY,pp,y=ring('p,y',QQ); PR,pr,r=ring('p,r',QQ)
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
A=[factorial(n)*sum(p**k*spow(phi,k,D+1)[n] for k in range(n+1)) for n in range(D//2+1)]
beta=[P.one]
for n in range(1,D//2+1):beta.append(-sum(A[j]*beta[n-j] for j in range(1,n+1)))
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
def mult(part):return prod(factorial(c) for c in Counter(part).values())
def falling(n,k):return prod(n-i for i in range(k))
R,p0,r0,c=ring('p,r,c',QQ); T,t,e=ring('t,e',QQ)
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
@lru_cache(None)
def centered(D):
 G={}
 for n in range(D+1):
  for part in parts(n):
   f=expect(mul(distinct(tuple(sorted(part))),W[D-n]));g,rem=f.div(PR(falling(r,len(part))))
   assert not rem,(part,rem)
   G[part]=g/mult(part)
 GG={part:R.from_dict({(*key,0):co for key,co in g.items()}) for part,g in G.items()}
 F=defaultdict(lambda:R.zero)
 for part,g in GG.items():
  for vv in product(*(bcoef(k).items() for k in part)):
   ds=tuple(sorted(d for d,_ in vv));co=g*prod(x for _,x in vv)
   for powers,v0 in distinct_center(ds).items():
    if 1 in powers:continue
    F[tuple(k for k in powers if k>1)]+=co*v0*r0**powers.count(0)
 return {key:v for key,v in F.items() if v}
F1,F2,F3=(centered(i) for i in (2,4,6))
assert set(F1)=={(),(2,)}
assert set(F2)=={(),(2,),(3,),(4,),(2,2)}
assert F1[(2,)]==(r0+1)/2
assert F2[(3,)]==-(1-p0*p0)*(r0+1)*(r0+2)/12
assert F2[(2,2)]==r0*(r0+1)/8 and F2[(4,)]==-r0*(r0+1)/24
assert F3[(5,)]==r0*(r0+1)*(r0+2)*(1-p0*p0)/48
assert F3[(2,3)]==-2*F3[(5,)]
assert F3[(6,)]==r0*r0*(r0+1)/144
assert F3[(2,4)]==-r0*(r0-2)*(r0+1)/48
assert F3[(3,3)]==-r0*(r0+1)/36
assert F3[(2,2,2)]==r0*(r0-1)*(r0+1)/48
# All normalized shifted exponent formulae have polynomial extension in r.
L1=p0+c-1+(r0-1)*p0*p0/2
# L2: R2(m)-average R2(m-e_i).  Expand differences in c exactly.
# use rational Laurent temporary ring by multiplying by r^4 before dividing.
def shifted(f,j):
 out=R.zero
 for (i,k,l),co in f.items():
  if l>=j:out+=co*comb(l,j)*(-1)**j*p0**i*r0**(k+4-j)*c**(l-j)
 return out
# r^4(F(c)-F(c-1/r))
def diff(f):return -sum((shifted(f,j) for j in range(1,5)),R.zero)
# r^4 F(c-1/r), exact shifted
sh2=sum((shifted(F2[(2,)],j) for j in range(3)),R.zero)
# average variance correction: A=(r-1)/r; B=A(1-2/r);
# avg(3V2'^2-V4')-(3V2^2-V4)=6(1+1/r^2)V2+A(2-3/r^2)
C3=-F2[(3,)];C4=-F2[(4,)]
# r^5 times constant to avoid any negative exponents in sh2*A
L20num=r0*diff(F2[()])-(r0-1)*sh2-C3*r0**3*(r0-1)*(r0-2)-C4*r0**2*(r0-1)*(2*r0*r0-3)
L22num=diff(F2[(2,)])-6*C4*r0*r0*(r0*r0+1)
L20,rem=L20num.div(R(r0**5));assert not rem,rem
L22s,rem=L22num.div(R(r0**3));assert not rem,rem
