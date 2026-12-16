#!/usr/bin/env python3
"""Exact quotient-15 finite-base verifier, agent106.
All LLL output is checked as an integer combination of an explicitly valid
CRT basis. Floating-point planning or reduction can only cause a failure to
find a certificate, never a successful false exclusion.
"""
import sys,time,os,subprocess
if hasattr(sys,"set_int_max_str_digits"):sys.set_int_max_str_digits(0)
from math import gcd,log2,isqrt,prod
from functools import lru_cache
from fractions import Fraction as F
import sympy as sp
from sympy import integer_nthroot,jacobi_symbol
from repunit_finite13 import R,bounds,check,search,coprime_part,poly_pow,primitive,modular_excludes
def prime_certificate(p):
 return p>2 and p%2==1 and all(p%d for d in range(3,isqrt(p)+1,2))

def primitive_qq(p):
 _,g=p.clear_denoms(convert=True)
 return g.primitive()[1]

def exact_gcd(p,q):
 while not q.is_zero:p,q=q,p.rem(q)
 return p.monic() if not p.is_zero else p

def integer_roots(ps,lo,hi):
 """Use exact Euclidean gcd and Sturm bisection, not unverified factoring."""
 z=sp.Symbol('k');g=sp.Poly(0,z,domain=sp.QQ)
 for p in ps:
  g=exact_gcd(g,sp.Poly.from_list(list(reversed(p)),z,domain=sp.QQ))
  if g.degree()==0:return []
 g=g.exquo(exact_gcd(g,g.diff()));sturm=[g,g.diff()]
 while not sturm[-1].is_zero:
  r=-sturm[-2].rem(sturm[-1])
  if r.is_zero:break
  sturm.append(r)
 coeffs=[list(map(int,primitive_qq(p).all_coeffs())) for p in sturm if not p.is_zero]
 @lru_cache(None)
 def variation(num):
  signs=[]
  for p in coeffs:
   v=p[0];scale=2
   for c in p[1:]:v=v*num+c*scale;scale*=2
   if v:signs.append(1 if v>0 else -1)
  return sum(a!=b for a,b in zip(signs,signs[1:]))
 todo=[(lo,hi)];roots=[]
 while todo:
  a,b=todo.pop()
  if a>b or variation(2*a-1)==variation(2*b+1):continue
  if a==b:
   if g.eval(a)==0:roots.append(a)
   continue
  m=(a+b)//2;todo.extend(((a,m),(m+1,b)))
 return roots

@lru_cache(None)
def jmin(i,u,v):
 return next(j for j in range(max(u,v)+1) if max(u-j,0)+max(v-j,0)<=i)

@lru_cache(None)
def esplit(d,u,v):return sum(jmin(i,u,v) for i in range(d))

@lru_cache(None)
def esimple(d,e,h):return sum(max(h-i//e,0) for i in range(d))

def parameters(a,t,Y,X,dmax=28):
 q=abs(a-1);n1=R(a,t);n2=abs(R(a,t-1));x=abs(a);N1=coprime_part(n1,q)
 B=max(1,x*q*Y-1);K=Y;C=x*Y-1
 assert gcd(n1,n2)==1 and gcd(a,N1)==1 and gcd(a,n2)==1
 logX=log2(X);logB=log2(B);logK=log2(K);logC=log2(C);logN1=log2(N1)
 groups=[]
 for strip_q in (True,False):
  Q=coprime_part(q,n2) if strip_q else q;M2=n2 if strip_q else coprime_part(n2,q);loss=n2//M2
  assert gcd(Q,N1)==gcd(Q,M2)==gcd(N1,M2)==1
  groups.append((Q,M2,loss,log2(Q),log2(M2),log2(loss)))
 for d in range(3,dmax+1):
  thresh=logX*(d-1)/2+log2(d)/2+(d-1)/4;options=[]
  for Q,M2,loss,lq,l2,ll in groups:
   h0=max(((h*lq-lq*esimple(d,2,h)/d,h) for h in range((d+1)//2+1)),default=(0,0)) if Q>1 else (0,0)
   m0=max(((m*logB-logN1*esimple(d,1,m)/d,m) for m in range(d+1)),default=(0,0)) if N1>1 else (0,0)
   uv0=max(((u*logK+v*logC-max(u,v)*ll-l2*esplit(d,u,v)/d,u,v) for u in range(d+1) for v in range(d+1-u)),default=(0,0,0)) if M2>1 else (0,0,0)
   score=h0[0]+m0[0]+uv0[0]-thresh
   if score>0:
    h,m,u,v=h0[1],m0[1],uv0[1],uv0[2]
    T=F(Q**h*B**m*K**u*C**v,loss**max(u,v));T=(T.numerator+T.denominator-1)//T.denominator
    # The integer target ceil(T) is a lower bound for the integer divisor product.
    options.append((score,(d,(Q,N1,M2),(h,m,u,v),T)))
  for _,plan in sorted(options,reverse=True):yield plan

def basis_split(a,t,X,plan):
 d,(Q,N1,M2),(h,m,u,v),T=plan
 fs=([1-t,-1,1],[pow(a*(a-1),-1,N1),1] if N1>1 else [0,1],[-pow(a,-1,M2),1] if M2>1 else [0,1]);groups=[(Q,h),(N1,m),(M2,max(u,v))]
 active=[(i,M,e,M**e) for i,(M,e) in enumerate(groups) if e];P=prod(Mh for _,_,_,Mh in active);crt=[(P//Mh)*pow(P//Mh,-1,Mh) for _,_,_,Mh in active]
 rows=[]
 for i in range(d):
  j=jmin(i,u,v);lc=Q**max(h-i//2,0)*N1**max(m-i,0)*M2**j
  coeff=[0]*i+[lc]+[0]*(d-i-1);res=[]
  for g,M,e,Mh in active:
   if g<2:
    deg=2 if g==0 else 1;r=min(e,i//deg);pp=[0]*(i-deg*r)+poly_pow(fs[g],r)
   else:
    U,V=max(u-j,0),max(v-j,0);pp=[0]*(i-V)+poly_pow(fs[2],V)
    assert i>=U+V
   assert len(pp)==i+1 and pp[-1]==1
   res.append([x*lc for x in pp])
  for k in range(i):coeff[k]=sum(p[k]*C for p,C in zip(res,crt))%P
  for k in range(i-1,-1,-1):
   z=(coeff[k]+rows[k][k]//2)//rows[k][k]
   if z:
    for l in range(k+1):coeff[l]-=z*rows[k][l]
  rows.append(coeff)
 return [[v*X**i for i,v in enumerate(row)] for row in rows]

def exact_short(b,X,T):
 n=len(b);powx=[X**i for i in range(n)]
 def verify(tr):
  assert len(tr)==n and all(len(r)==n for r in tr);ps=[]
  for row in tr:
   v=[sum(row[j]*b[j][i] for j in range(n)) for i in range(n)]
   if not any(v) or sum(map(abs,v))>=T:continue
   assert all(x%u==0 for x,u in zip(v,powx));ps.append([x//u for x,u in zip(v,powx)])
  return ps
 try:
  from fpylll import IntegerMatrix,LLL
 except ImportError:pass
 else:
  for delta in (0.75,0.99):
   A=IntegerMatrix.from_matrix(b);U=IntegerMatrix.identity(n)
   try:LLL.reduction(A,U,delta=delta)
   except Exception:continue
   ps=verify([[int(U[i,j]) for j in range(n)] for i in range(n)])
   if ps:return ps
  return None
 # Local fallback; the executable is an untrusted transformation generator.
 raw=(str(n)+'\n'+'\n'.join(' '.join(map(str,row)) for row in b)+'\n').encode()
 exe=os.path.join(os.path.dirname(__file__),'repunit_lll106')
 for precision in (512,1024,2048,4096,8192,16384):
  try:out=subprocess.check_output([exe,str(precision)],input=raw,timeout=60)
  except (subprocess.CalledProcessError,subprocess.TimeoutExpired):continue
  ps=verify([list(map(int,l.split())) for l in out.splitlines()])
  if ps:return ps
 return None

def split_task(args):
 t,s,sg,p,step=args;st=time.monotonic();a=sg*3**s;q=abs(a-1);delta=4*t-3
 assert isqrt(delta)**2!=delta
 if p:
  assert prime_certificate(p) and q%p==0 and pow(delta,(p-1)//2,p)==p-1
  return (s,sg,'prime',p,0,0,round(time.monotonic()-st,3))
 Q=coprime_part(q,2*delta)
 if jacobi_symbol(delta,Q)==-1:return (s,sg,'jacobi',0,0,0,round(time.monotonic()-st,3))
 lo,hi=bounds(a,t);Y=lo;n=dim=0
 if q<=100000 and hi//q<=1000000:
  residues=[k for k in range(q) if (k*k-k-(t-1))%q==0]
  for r in residues:
   for sign in (-1,1):
    R0=(sign*r-lo)%q+lo;assert all(not check(a,t,sign*y) for y in range(R0,hi+1,q))
  return (s,sg,'brute',0,0,0,round(time.monotonic()-st,3))
 while Y<=hi:
  if hi-Y<=5000:
   assert not search(a,t,Y,hi);break
  X=min(hi,Y*max(2,int(integer_nthroot(abs(a),step)[0])))
  chosen=None
  while X>=Y:
   for plan in parameters(a,t,Y,X):
    ps=exact_short(basis_split(a,t,X,plan),X,plan[3])
    if ps:chosen=(plan,ps);break
   if chosen:break
   if X==Y:break
   X=(X+Y)//2
  assert chosen is not None,('no exact certificate',a,Y,X)
  plan,ps=chosen;prim=[primitive(v) for v in ps]
  if not modular_excludes(prim):
   for k in integer_roots(prim,Y,X)+integer_roots(prim,-X,-Y):
    assert not (Y<=abs(k)<=X and check(a,t,k)),('COUNTEREXAMPLE',a,k)
  n+=1;dim=max(dim,plan[0]);Y=X+1
 return (s,sg,'lattice',0,n,dim,round(time.monotonic()-st,3))

PRIMES15=(5, 11, 13, 17, 23, 31, 37, 47, 67, 79, 83, 103, 137, 151, 223, 233, 239, 241, 263, 337, 347, 353, 359, 373, 439, 443, 467, 479, 491, 503, 523, 547, 587, 607, 617, 647, 719, 761, 787, 809, 907, 929, 1093, 1153, 1223, 1289, 1399, 1549, 1583, 1777, 1789, 1861, 1871, 2029, 2131, 2161, 2203, 2297, 2383, 2389, 2441, 2473, 2803, 3169, 3187, 3373, 3517, 3881, 4057, 4513, 4933, 4993, 5107, 5153, 5197, 6247, 6481, 7177, 7507, 8089, 8513, 9851, 10223, 11987, 12119, 12289, 13711, 14327, 14341, 14561, 14929, 15401, 16087, 16193, 18481, 23747, 28537, 28603, 29723, 29833, 48973, 50077, 58207, 58451, 63247, 66361, 67369, 68737, 76631, 76801, 78901, 87793, 90863, 116491, 150001, 158071, 167911, 189223, 207241, 218233, 256057, 264331, 275201, 280321, 291481, 298583, 311713, 344969, 362053, 366829, 398581, 430697, 472027, 490309, 509027, 681229, 709957, 1206587, 1351123, 1614913, 2017549, 2313511, 2370037, 2382953, 5390821, 8916443, 9272983)
assert all(prime_certificate(p) and pow(57,(p-1)//2,p)==p-1 for p in PRIMES15)

def run(lo,hi,step=8):
 counts={};intervals=dim=0;st=time.monotonic()
 for s in range(lo,hi+1):
  for sg in (-1,1):
   p=next((p for p in PRIMES15 if sg*pow(3,s,p)%p==1),0)
   r=split_task((15,s,sg,p,step));_,_,typ,_,i,j,_=r
   counts[typ]=counts.get(typ,0)+1;intervals+=i;dim=max(dim,j)
   print('PASS',*r,flush=True)
 print('FINITE PASS 15',lo,hi,'counts',counts,'intervals',intervals,'maxdim',dim,'elapsed',round(time.monotonic()-st,3),flush=True)
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]) if len(sys.argv)>3 else 8)
