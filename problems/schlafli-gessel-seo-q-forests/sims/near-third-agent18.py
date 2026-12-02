#!/usr/bin/env python3
"""All-index near-diagonal cubic certificate and displacement-one finite residual.
Requires SymPy; the accompanying manuscript justifies degree-six interpolation.
"""
import sympy as s
from functools import lru_cache
import math,itertools,importlib.util
from pathlib import Path
B,Y=s.symbols('B Y');C=1+B;f=Y*(C+B*Y);m=4
Z=(s.Integer(0),)*m; O=(s.Integer(1),)+(s.Integer(0),)*(m-1)
def add(a,b):return tuple(s.cancel(x+y) for x,y in zip(a,b))
def mul(a,b):return tuple(s.cancel(sum(a[j]*b[i-j] for j in range(i+1))) for i in range(m))
def neg(a):return tuple(-x for x in a)
def sc(a,v):return tuple(s.cancel(x*v) for x in a)
def inv(a):
 c=[1/a[0]]
 for i in range(1,m):c.append(s.cancel(-sum(a[j]*c[i-j] for j in range(1,i+1))/a[0]))
 return tuple(c)
def qp(n):return tuple(s.Integer(math.comb(n,k)) for k in range(m))
@lru_cache(None)
def Q(n,k):
 if not 0<=k<=n:return Z
 if k in (0,n):return O
 return add(Q(n-1,k-1),mul(qp(k),Q(n-1,k)))
def weights(b):
 c=1+b
 p=2*b*(2*b**2+3*b+3)/c**2
 pp=b**2*(b+3)/c**2
 p2=b*(5*b**5+25*b**4+52*b**3+46*b**2+27*b+5)/c**5
 p3=2*b*(4*b**5+27*b**4+51*b**3+48*b**2+24*b+6)/c**5
 py=b*(b**5+6*b**4+2*b**3+18*b**2+3*b+2)/c**5
 l2=b**2*(b**5+2*b**4+12*b**3+6*b**2+9*b+2)/c**5
 l3=b*(9*b**6+6*b**5+107*b**4+4*b**3+63*b**2+2*b+1)/(2*c**5)
 return tuple(s.cancel(x) for x in (p,pp,p2,p3,py,l2,l3))
def kernel(n,b):
 g=[O]
 for h in range(1,n+1):g.append(mul(mul(g[-1],qp(h-1)),add(qp(h),neg(O))))
 out=[]
 for u in range(n+1):
  row=[Z]*(2*n+1);G=[O]*(u+1)
  for l in range(u-1,-1,-1):G[l]=mul(G[l+1],add(O,sc(add(qp(l),neg(O)),b)))
  for l in range(u+1):
   a=sc(mul(mul(Q(u,l),G[l]),qp(math.comb(l,2))),b**l)
   for h in range(min(l,u-l,m-1)+1):
    d=mul(mul(mul(a,g[h]),Q(l,h)),Q(u-l,h))
    for t in range(l+1):
     v=u-h+t;w=mul(mul(d,Q(l,t)),qp((u-h)*(l-t)));row[v]=add(row[v],w)
  out.append(row)
 return out
def upper(n,b):
 J=kernel(n,b)
 for u in range(n+1):
  for z in range(u):
   e=mul(J[u][z],inv(J[z][z]))
   for v in range(z,2*z+1):J[u][v]=add(J[u][v],neg(mul(e,J[z][v])))
  assert all(x==Z for x in J[u][:u])
 return J
def paths(u,b):
 c=1+b;p,pp,p2,p3,py,l2,l3=weights(b)
 dp=[[Z]*(2*u+1) for _ in range(u+1)];dp[0][0]=O
 for n in range(u):
  h=u-n-1
  for y in range(2*n+1):
   if dp[n][y]==Z:continue
   for ds,dy,w in ((1,1,(c,b+h*p+y*pp,h*p2+math.comb(h,2)*p3+math.comb(y,2)*py,0)),(1,2,(b,h*b,h*y*b/2,0)),(2,3,(0,0,h*l2+math.comb(h,2)*l3,0))):
    if n+ds<=u:dp[n+ds][y+dy]=add(dp[n+ds][y+dy],mul(dp[n][y],w))
 return dp[u]
z=s.symbols("z")
QQ=B*(6+9*B+5*B**2)/C;P=QQ+(B+7*B**2)*Y+B**2*Y**2
A2=B*(15*B**3+36*B**2+24*B+5)/(2*C**2)+5*B**2*Y
A3=B*(78*B**5+315*B**4+497*B**3+411*B**2+141*B+14)/(6*C**3)+B*(139*B**6+615*B**5+1053*B**4+896*B**3+369*B**2+63*B+1)*Y/(6*C**4)+B**2*(49*B+4)*Y**2/6+B**3*Y**3/2
A4=P**2/8
def ff(n,k):return s.prod(n-j for j in range(k))
def cb(n,k):return ff(n,k)/s.factorial(k) if k>=0 else 0
def normalized(n,d):
 def get(poly,k):return s.Poly(poly,Y).coeff_monomial(Y**k)
 def from_term(degree,poly):
  return sum(cb(n-degree,d-j)*B**(d-j)/C**(degree+d-j)*get(poly,j) for j in range(d+1))*C**d/B**d
 a0=cb(n,d)
 a1=n*from_term(1,B)+cb(n,2)*from_term(2,P)
 a2=sum(ff(n,k)*from_term(k,A) for k,A in [(2,A2),(3,A3),(4,A4)])
 return tuple(s.factor(x) for x in (a0,a1,a2))
def tadd(a,b):return tuple(s.factor(x+y) for x,y in zip(a,b))
def tneg(a):return tuple(-x for x in a)
def tmul(a,b):return tuple(s.factor(sum(a[j]*b[i-j] for j in range(i+1))) for i in range(3))
def tinv(a):
 a0,a1,a2=a;return tuple(s.factor(x) for x in (1/a0,-a1/a0**2,a1**2/a0**3-a2/a0**2))
w=(s.Integer(1),z*(B+s.Rational(3,2)),cb(z,2)+z*(z-1)/6+z*z/2+B*cb(z,2)+3*B*z*z/2)
D=normalized(z,0);A=normalized(z,1);H=normalized(z,2);Ap=normalized(z-1,1);Hp=normalized(z-1,2)
R0={
2:B*(4*B**8+23*B**7+64*B**6+132*B**5+191*B**4+141*B**3+68*B**2+16*B+1)/C**9,
3:B*(42*B**8+143*B**7+614*B**6+1172*B**5+1485*B**4+1069*B**3+594*B**2+112*B+17)/C**9,
4:B*(61*B**8+111*B**7+953*B**6+1177*B**5+2217*B**4+1097*B**3+887*B**2+123*B+30)/C**9}
R1={
2:B*(4*B**5+19*B**4+48*B**3+32*B**2+22*B+3)/C**6,
3:B*(167*B**8+878*B**7+3452*B**6+6448*B**5+8786*B**4+5918*B**3+3400*B**2+812*B+91)/(2*C**9),
4:(369*B**9+1329*B**8+6575*B**7+11023*B**6+16029*B**5+10189*B**4+6429*B**3+1353*B**2+206*B+2)/(2*C**9)}
def check_rows():
 J=upper(7,B)
 for u in range(1,8):
  p=paths(u,B)
  for v in range(2*u+1):
   assert all(s.cancel(x-y)==0 for x,y in zip(J[u][v][:3],p[v][:3]))
   if v>=u:
    # Independently verify the explicit first and second normalized row formula.
    norm=normalized(s.Integer(u),v-u)
    assert all(s.cancel(J[u][v][k]/(B**(v-u)*C**(2*u-v))-norm[k])==0 for k in range(3))
  D0=s.cancel((J[u][u][3]-p[u][3])/C**u)
  D1=s.cancel((J[u][u+1][3]-p[u+1][3])/(B*C**(u-1)))
  assert s.cancel(D0-sum(math.comb(u,k)*R0[k] for k in R0))==0
  assert s.cancel(D1-sum(math.comb(u,k)*((u-k)*R0[k]+R1[k]) for k in R1))==0
 print('PASS 14 symbolic residual identities at u=1..7 (all-index by degree-six interpolation)')
 for x in [*R0.values(),*R1.values()]:
  assert min(s.Poly(s.cancel(x*C**9),B).coeffs())>=0
def check_scalars():
 for name,term,minz in [('principal',tmul(tmul(A,A),tinv(D)),1),('same_coord',tmul(tmul(A,H),tinv(D)),2),('adjacent',tmul(tmul(A,tinv(D)),tadd(tmul(Ap,A),tneg(tmul(Hp,D)))),2)]:
  R=tmul(w,term);counts=[]
  for k in range(3):
   pol=s.Poly(s.cancel(R[k]*C**(3*k)).subs(z,z+minz).expand(),B,z)
   assert min(pol.coeffs())>=0,(name,k)
   counts.append(len(pol.terms()))
  print('PASS',name,'coefficient counts',counts)
def check_small():
 spec=importlib.util.spec_from_file_location("central_lower_agent18",Path(__file__).with_name("central-lower-agent18.py"))
 mod0=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod0)
 k_entries,det_mod,digits=mod0.k_entries,mod0.det_mod,mod0.digits
 n=10;mmax=4;M=max(map(max,k_entries(n,2,1)));width=(math.factorial(mmax)*M**mmax).bit_length()+2;stride=41;mod=1<<(width*stride*4);b=1<<width;r=1<<(width*stride);K=k_entries(n,1+r,b,mod)
 count=0;minv=None
 for m1 in range(1,5):
  for U in itertools.combinations(range(10),m1):
   if sum(U)!=9:continue
   for i in range(m1):
    V=U[:i]+(U[i]+1,)+U[i+1:]
    if any(V[j]>=V[j+1] for j in range(m1-1)) or any(max(a,b)>2*min(a,b) for a,b in zip(U,V)):continue
    d=det_mod(K,U,V,mod);a=list(digits(d,width,stride*4))[3*stride+9]
    assert a>=0,(U,V,a);count+=1
    minv=a if minv is None else min(minv,a)
 assert count==28 and minv==65965
 print('PASS',count,'complete c=9 delta=1 upward pairs, minimum coefficient',minv)
if __name__=='__main__':
 check_rows();check_scalars();check_small()
