"""Exact rational diagnostics for all single-hole shapes at every shift."""
from pathlib import Path
import runpy
_base = runpy.run_path(str(Path(__file__).with_name("ramanujan-affine-interior-hole-agent4.py")))
globals().update({k:v for k,v in _base.items() if not k.startswith("__")})
@lru_cache(None)
def L1(k):return k*R(k)+P(1-x)*R(k).diff()-C(k)
@lru_cache(None)
def G(r,i,s):
 return sum((a*b*C(s+j+k) for j,a in enumerate(lag(r,s)) for k,b in enumerate(lag(i,s+1))),Z)*Q((-1)**(r-i+1),f(r)*f(i))
@lru_cache(None)
def Aplus(r,i):
 d=r-i
 return sum((U(m)*U(l)*Q(f(r-1-l)*f(i-m+l),f(i-m)*f(r)) for m in range(i+1) for l in range(m+d)),Z)
@lru_cache(None)
def Dplus(r,i,t):
 d=r-i
 return sum((W(i,t,m)*U(m+d)*U(m).shift(1) for m in range(i+1)),Z)
@lru_cache(None)
def Qplus(r,i,t):
 d=r-i
 return sum((W(r,t,k)*Q(comb(i-m+k-1,k),comb(r,k)*(m+1))*U(k)*U(m).shift(1) for k in range(t+1,r) for m in range(max(0,k-d),i)),Z)
@lru_cache(None)
def pplus(r,i,t):
 d=r-i
 return sum((W(r,t,k)*Q(comb(i+k-(1 if t else 0),k),comb(r,k))*U(k) for k in range(t+1,d)),Z)
@lru_cache(None)
def pminus(r,i,t):
 d=r-i
 p=sum((W(r,t,k)*U(k)*U(k-d).shift(1) for k in range(d,min(t,r)+1)),Z)
 if 1<=t<d:p+=Q(d,r)*W(r,t,d)*U(d)
 return p
@lru_cache(None)
def neg(r,i,s):return sum((R(h)*pminus(r,i,s-1-h).shift(h) for h in range(s-1)),Z)
def check_cross(r,i,s):
 a=Aplus(r,i)
 assert a==G(r,i,0) and a.eval(0)==Q(1,r) and ge(a)
 assert P(x)*a.shift(1)-Dplus(r,i,0)==pplus(r,i,0)+P(x)*Qplus(r,i,0),(r,i,'first')
 for t in range(1,s):
  assert P(x*(x+1))*Qplus(r,i,t-1).shift(1)-Dplus(r,i,t)==pplus(r,i,t)-pminus(r,i,t)+P(x)*Qplus(r,i,t),(r,i,t,'telescope')
 if s:
  pp=sum((R(h)*pplus(r,i,s-1-h).shift(h) for h in range(s)),Z)
  assert G(r,i,s)==pp-neg(r,i,s)+P(x)*Qplus(r,i,s-1),(r,i,s,'cross')
@lru_cache(None)
def Sdiag(i,s):
 w=R(s+i+1)*Q(1,f(s+i))
 return (s+1+2*i)*w+P(1-x)*w.diff()+Q(f(i),f(s+i))*boundary(i,i,s+1)
@lru_cache(None)
def Vprime(r,l):
 return sum((comb(r,k)*R(k-1).shift(l-k+1)*Q(1,f(k-1)) for k in range(1,min(l,r)+1)),Z)
@lru_cache(None)
def Lcross(r,i,s):
 return sum((a*b*L1(s+j+k) for j,a in enumerate(lag(r,s)) for k,b in enumerate(lag(i,s+1))),Z)
def check_hole(r,K,s):
 n=r-1;N=s+r;w=R(N)*Q(1,f(N-1));lam=Q(f(r),f(N-1));weights=[Q(comb(i,K-1),comb(r,K)) for i in range(K-1,r)]
 assert sum(weights)==1
 gg=sum((p*G(r,i,s) for i,p in zip(range(K-1,r),weights)),Z)
 # Coefficient ratio derivative c'/c0 times R_N, computed directly from shifted kernel.
 direct=Z
 for i,p in zip(range(K-1,r),weights):
  cross=Lcross(r,i,s)
  direct+=Q((-1)**(r+i)*p,f(i))*cross
 target=-sum(((s+l+1)*R(N).exquo(P(x+s+l)) for l in range(K)),Z)+f(r)*gg
 assert direct==target,(r,K,s,'cofactor derivative')
 for l in range(K):
  if s+l==0:continue
  w0=R(s+l+1)*Q(1,f(s+l))
  assert ge(Sdiag(l,s),(s+l+1)*w0.exquo(P(x+s+l))),(r,K,s,l,'proper budget')
 if not s:
  assert ge(gg,P(Q(1,r)))
  assert ge(Sdiag(n,s)+lam*gg,w.exquo(P(x)))
 else:
  gneg=sum((p*neg(r,i,s) for i,p in zip(range(K-1,r),weights)),Z)
  assert ge(Sdiag(n,s),lam*gneg),(r,K,s,'negative budget')
  assert ge(gg+gneg)
  assert ge(Sdiag(n,s)+lam*gg)
  # Separate prefix budgets and the new truncated Vandermonde inequality.
  for l in range(1,s):
   assert ge(R(n).shift(l+1)*Q(1,f(n)),Vprime(r,l))

if __name__=='__main__':
 cases=holes=0
 for r in range(2,11):
  for s in range(0,10):
   for i in range(r):check_cross(r,i,s);cases+=1
   for K in range(1,r):check_hole(r,K,s);holes+=1
  print('PASS r=',r,flush=True)
 print('PASS',cases,'cross cases;',holes,'hole cases')
