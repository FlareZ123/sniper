"""Exact all-rank third-band certificate. Requires adjacent Agent33 bulk replay."""
from pathlib import Path
from itertools import combinations, permutations
from math import prod
from sympy.polys.rings import ring
from sympy import QQ
exec(Path(__file__).with_name('affine-third-agent33.py').read_text().split('N=S.Poly(num,*M)')[0])
# The preceding exact Gaussian computation defines F, r,a,z,lam,M.
c,k,v,w,i,j,n,m,V2,V3,V4=S.symbols('c k v w i j n m V2 V3 V4')
vs=[r,0,V2,V3,V4]
fc=S.Poly(S.expand(num.subs({M[d-1]:sum(S.binomial(d,e)*c**(d-e)*vs[e] for e in range(d+1)) for d in range(1,5)})),V2,V3,V4)
F0=S.cancel(fc.coeff_monomial((0,0,0))/(288*lam**6))
C2=S.cancel(fc.coeff_monomial((1,0,0))/(288*lam**6))
C3=z*(2*a+z)*(r+1)*(r+2)/12
C4=r*lam**2*(r+1)/24
assert S.cancel(F-(F0+C2*V2-C3*V3+C4*(3*V2**2-V4)).subs({c:M[0]/r,V2:M[1]-M[0]**2/r,V3:M[2]-3*M[0]*M[1]/r+2*M[0]**3/r**2,V4:M[3]-4*M[0]*M[2]/r+6*M[0]**2*M[1]/r**2-3*M[0]**4/r**3},simultaneous=True))==0
alpha=lam*(r+1)/2
C=(6*a**4+16*a**3*z+15*a**2*z**2+8*a*z**3+2*z**4)/12
R1=r*a*((2*r-4)*a+(r-3)*z)/(2*lam)+r*(r-1)*(r-2)*C/lam**3+r*c*a+lam*r*c*(r/2-1)+lam*r*c**2/2+r*(r-1)*c*a*a/(2*lam)
N=k*(t+k-1);M0=2*k+t-2
U=(2*N+k+M0+1)*a+(N+k)*z

def cases_general():
 yield -1,3+u,w
 yield -1,S.S(2),1+w
 yield -1,S.S(1),3+w
 for d in (0,1,2):
  yield d,2+u,w
  yield d,S.S(1),max(0,2-d)+w
 yield 3+h,1+u,w

# Exact sparse substitution, with the target ring's variables in the displayed order.
def mapper(srcvars,tgtvars,vals):
 R,*_=ring(','.join(str(x) for x in tgtvars),QQ)
 powers=[]
 for val in vals:
  x=R.from_expr(val);p=[R.one]
  for _ in range(15):p.append(p[-1]*x)
  powers.append(p)
 @lru_cache(None)
 def pm(mon):
  x=R.one
  for i,e in enumerate(mon):x*=powers[i][e]
  return x
 @lru_cache(None)
 def subst(expr):
  x=R.zero
  for mon,co in S.Poly(expr,*srcvars).terms():
   if co:x+=pm(mon)*QQ.convert(co)
  return x
 return subst

def params(d,kk,tt):
 s=2*kk+tt+d
 m0=2*kk+tt if isinstance(d,int) else s-2
 return s,m0

variance=C2-C3*(r-1)*c
single=[24*lam**2*(variance+k*z*alpha-(2*r-1)*U*alpha),24*lam**2*(variance-(r-1)*U*alpha),288*lam**6*(F0-(r-1)*U*R1-r*k*z*U-(2*r-1)*U*(U+3*a+z))]
counts=[]
for expr in single:
 expr=S.cancel(expr);count=0
 for d,kk,tt in cases_general():
  s,m0=params(d,kk,tt)
  p=mapper((a,z,k,t,r,c),(a,z,u,w,v,h),(a,z,kk,tt,s,m0+v))(expr)
  assert all(co>=0 for co in p.values());count+=len(p)
 counts.append(count)
assert counts==[1245,1245,5850]
print('Variance and one-unit polynomial coefficients:',counts,flush=True)

# Both unit cuts: derivative-sensitive lower bounds for A and B.
Lp=(n+k+1)*lam+(2*k-1)*a
Lr=a+lam*(c-1)+(r-1)*a*a/(2*lam)
Lc=a+lam*(m-1)+(r-1)*a*a/(2*lam)
h0=(r-1)*(r-2)/2
P=S.Poly(S.cancel(288*lam**6*(F0+k*z*R1+k*(k+1)*z*z/2)),a,z)
QR=S.Poly(S.cancel(288*lam**6*((1-r)*R1+a+(k+2-r*k)*z+r*Lr+h0*(Lp+j*a))),a,z)
QC=S.Poly(S.cancel(288*lam**6*(-R1-k*z+Lc+(r-1)*(Lp+j*a))),a,z)
Pv=[P.coeff_monomial(a**l*z**(8-l)) for l in range(9)]
Rv=[QR.coeff_monomial(a**l*z**(7-l)) for l in range(8)]
Cv=[QC.coeff_monomial(a**l*z**(7-l)) for l in range(8)]
def bern(l,choice,shift):
 if not 0<=l-shift<=7:return [S.S(0)]*6
 Q=(Rv[l-shift]+(r*Cv[l-shift] if choice==2 else 0)).subs(j,i+shift)
 U0=n+k+(M0+1+i if shift else 0)
 pol=S.Poly(S.expand(Q*U0),n,i);D=pol.as_dict();assert pol.total_degree()<=2
 b0,bn,bi,bnn,bni,bii=(D.get(e,0) for e in [(0,0),(1,0),(0,1),(2,0),(1,1),(0,2)])
 return [b0,b0+(bn+bi)*N+(bnn+bni+bii)*N**2,b0+bn*N+bnn*N**2,b0+(bn+bi)*N/2,b0+bn*N/2,b0+(bn+bi/2)*N+(bnn+bni/2)*N**2]
A=[[bern(l,ch,1) for ch in (1,2)] for l in range(9)]
Z=[[bern(l,ch,0) for ch in (1,2)] for l in range(9)]
def both(d,kk,tt,extra=0):
 s,m0=params(d,kk,tt)
 sub=mapper((k,t,r,c,m),(u,w,v,h),(kk,tt,s,m0+v+extra,m0))
 count=0
 for l in range(9):
  pp=sub(Pv[l])
  for b in range(6):
   aa=[sub(A[l][ch][b]) for ch in range(2)]
   zz=[sub(Z[l][ch][b]) for ch in range(2)]
   keys=set(pp)|set(aa[0])|set(aa[1])|set(zz[0])|set(zz[1])
   for e in keys:
    # Minimum coefficient over independent 3 choices on each side.
    assert pp.get(e,0)+min(0,aa[0].get(e,0),aa[1].get(e,0))+min(0,zz[0].get(e,0),zz[1].get(e,0))>=0,(d,kk,tt,extra,l,b,e)
    count+=1
 return count
cases=[(-1,5+u,w),(-1,S.S(4),2+w),(-1,S.S(3),3+w),(-1,S.S(2),3+w),(-1,S.S(1),3+w)]
for d in (0,1,2):cases.extend([(d,2+u,w),(d,S.S(1),max(0,2-d)+w)])
cases.append((3+h,1+u,w))
count=sum(both(*cs) for cs in cases)
assert count==37800,count
exceptions=[(2,1,2),(2,2,1),(3,0,2),(3,1,2),(3,2,1),(4,0,2),(4,1,1)]
count2=sum(both(-1,S.S(kk),S.S(tt),S.Rational(E,2*kk+tt-1)) for kk,tt,E in exceptions)
assert count2==1890,count2
print('Both-unit Bernstein coefficient minima:',count,count2,flush=True)

# Remaining finite prefixes, exact signed boundary expansion at a=1.
@lru_cache(None)
def moment_m(n):
 if n==0:return S.Poly(1,z,domain='ZZ')
 p=moment_m(n-1)
 return (n*S.Poly(1+z,z)+n-1)*p-S.Poly(z,z)*p.diff()+sum((moment_m(l)*moment_m(n-1-l) for l in range(n)),S.Poly(0,z))
@lru_cache(None)
def boundary(n):
 p,q,r0=[moment_m(n+i) for i in range(3)]
 return p,S.Poly(z,z)*p+q,S.Poly(z*z,z)*p+S.Poly(1+3*z,z)*q+r0
def pmul(p,q):
 return tuple(sum((p[i]*q[j-i] for i in range(j+1)),S.Poly(0,z)) for j in range(3))
@lru_cache(None)
def bdet(I,J):
 d=[S.Poly(0,z)]*3
 for perm in permutations(range(len(I))):
  p=(S.Poly(1,z),S.Poly(0,z),S.Poly(0,z))
  for i,j in enumerate(perm):p=pmul(p,boundary(I[i]+J[j]))
  sign=(-1)**sum(perm[i]>perm[j] for i in range(len(perm)) for j in range(i+1,len(perm)))
  d=[x+sign*y for x,y in zip(d,p)]
 return d
def vand(I):return prod(I[j]-I[i] for i in range(len(I)) for j in range(i+1,len(I)))
def var(I):
 s=len(I);mean=S.Rational(sum(I),s)
 return (sum((x-mean)**2 for x in I)-S.Rational(s*(s*s-1),12))/(s+1)
@lru_cache(None)
def r1(U,V):
 s=len(U);mean=S.Rational(sum(U)+sum(V),s)-(s-1)
 return S.Poly(S.cancel((288*lam**6*(R1+alpha*V2)).subs({a:1,r:s,c:mean,V2:var(U)+var(V)})),z,domain='QQ')
@lru_cache(None)
def r2(s,mm,excess):
 ex=[S.S(mm)]*s;ex[-1]+=excess
 mean=sum(ex)/s;vv=[sum((x-mean)**j for x in ex) for j in range(2,5)]
 return S.Poly(S.cancel((288*lam**6*(F0+C2*V2-C3*V3+C4*(3*V2*V2-V4))).subs({a:1,r:s,c:mean,V2:vv[0],V3:vv[1],V4:vv[2]})),z,domain='QQ')
base=S.Poly(288*(1+z)**6,z,domain='QQ')
def subsets(I,kk):
 for p in combinations(range(len(I)),kk):
  P=tuple(I[i] for i in p)
  if sum(P)-sum(I[:kk])<=2:yield p,P,tuple(I[i] for i in range(len(I)) if i not in p)
def finite(I,J,kk,mm,ex):
 mins=sum(I[:kk])+sum(J[:kk]);D=S.Poly(0,z,domain='QQ')
 for pi,ip,U in subsets(I,kk):
  for pj,jp,V in subsets(J,kk):
   d0=sum(ip)+sum(jp)-mins
   if d0>2:continue
   d=bdet(ip,jp);coef=base*d[2-d0]
   if d0<=1:coef+=r1(U,V)*d[1-d0]
   if d0==0:coef+=r2(len(U),mm,ex)*d[0]
   D+=(-1)**(sum(pi)+sum(pj)-kk*(kk-1))*vand(U)*vand(V)*coef
 assert all(co>=0 for co in D.coeffs()),(I,J,kk)
 return len(D.terms())
count=cnt=0
for kk,tt,E in exceptions:
 s=2*kk+tt-1;rr=kk+s;last=kk+tt-1;mm=2*kk+tt
 for prefix in combinations(range(last),kk-1):
  for ex in range(E):
   tail=tuple(range(last+1,last+s+1));tail=tail[:-1]+(tail[-1]+ex,)
   count+=finite(tuple(range(rr)),prefix+(last,)+tail,kk,mm,ex);cnt+=1
assert (cnt,count)==(27,474)
print('Finite exceptions:',cnt,'minimizing-prefix polynomials,',count,'nonzero coefficients PASS')
