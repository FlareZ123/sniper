"""Exact polynomial-state certificates for all-genus Hurwitz root bands.
No floating point calculations, no LP and no sampled parameter tests.
"""
from functools import lru_cache
from collections import Counter
from itertools import product
from math import comb
from fractions import Fraction as Q
from sympy.polys.rings import ring
from sympy import ZZ,QQ
import sympy as sp

@lru_cache(None)
def partitions(n,m=1):
 if not n:return ((),)
 return tuple((i,)+p for i in range(m,n+1) for p in partitions(n-i,i))
@lru_cache(None)
def splits(S):
 c=Counter(S);out=[]
 for mask in product(*(range(v+1) for v in c.values())):
  L=tuple(j for j,k in zip(c,mask) for _ in range(k))
  R=tuple(j for (j,v),k in zip(c.items(),mask) for _ in range(v-k))
  w=1
  for k,v in zip(mask,c.values()):w*=comb(v,k)
  out.append((L,R,w))
 return out
R,x,t=ring('x,t',ZZ)
S,z,X,T=ring('z,x,t',ZZ)
@lru_cache(None)
def F(G,mu):
 if G<0:return R.zero
 if mu==(1,):return R.one if G==0 else R.zero
 m=mu[-1]; rest=mu[:-1];p=R.zero
 for s,w in Counter(rest).items():
  S0=list(rest);S0.remove(s)
  p+=s*w*F(G,tuple(sorted((m+s,)+tuple(S0))))
 for a in range(1,m):
  b=m-a
  if G>=2:p+=x*F(G-2,tuple(sorted((a,b)+rest)))
  for L,Q0,w in splits(rest):
   for h in range(G+1):
    p+=w*F(h,tuple(sorted((a,)+L)))*F(G-h,tuple(sorted((b,)+Q0)))
 if G and m>1:p+=(m-1)*F(G-1,mu)
 if m>1:p+=(t-1)*F(G,tuple(sorted((m-1,)+rest)))
 return p
@lru_cache(None)
def den_factors(d):
 fs=[]
 for i in range(1,d+1):
  for j in range(i,d+1):
   if i*j>d or (i,j)==(1,1):continue
   q=1-(i-1)*z if i==j else 1-(i+j-2)*z+((i-1)*(j-1)-(j-i)**2*X)*z*z
   fs.append(((i,j),q,d//(i*j)))
 return tuple(fs)
@lru_cache(None)
def denominator(d):
 p=S.one
 for _,q,e in den_factors(d):p*=q**e
 return p

def rational(maxd):
 # Guess numerators from finite coefficients, THEN prove identities below.
 out={(1,):(S.one,S.one,{})}
 for d in range(2,maxd+1):
  den=denominator(d);M=den.degree(z)
  for mu in partitions(d):
   p=S.zero
   for G in range(M+2):
    for (a,b),c in F(G,mu).items():p[(G,a,b)]=c
   P=S.from_dict({m:c for m,c in (p*den).items() if m[0]<=M+1 and c})
   assert P.degree(z)<M
   es={tag:e for tag,q,e in den_factors(d)};qd=den
   for tag,q,e in den_factors(d):
    for _ in range(e):
     div,rem=P.div(q)
     if rem:break
     P=div;qd=qd.exquo(q);es[tag]-=1
   out[mu]=(P,qd,es)
 return out

def verify_recurrences(out,maxd):
 # Every distinguished indexed part, enumerate indexed subsets independently.
 count=0
 for d in range(2,maxd+1):
  D=denominator(d)
  def lift(mu):
   p,q,_=out[mu];return p*D.exquo(q)
  for mu in partitions(d):
   for index,m in enumerate(mu):
    rest=mu[:index]+mu[index+1:]
    rhs=(m-1)*z*lift(mu)
    for i,s in enumerate(rest):rhs+=s*lift(tuple(sorted((m+s,)+rest[:i]+rest[i+1:])))
    for a in range(1,m):
     b=m-a;rhs+=X*z*z*lift(tuple(sorted((a,b)+rest)))
     for mask in range(1<<len(rest)):
      L=tuple(s for i,s in enumerate(rest) if mask>>i&1)
      H=tuple(s for i,s in enumerate(rest) if not(mask>>i&1))
      p,q,_=out[tuple(sorted((a,)+L))];r,s,_=out[tuple(sorted((b,)+H))]
      rhs+=p*r*D.exquo(q*s)
    if m>1:rhs+=(T-1)*lift(tuple(sorted((m-1,)+rest)))
    assert rhs==lift(mu),(mu,index)
    count+=1
 print('exact indexed-part rational identities:',count,flush=True)

z0,x0,t0,U=sp.symbols('z x t u')
V,u=ring('u',QQ)

def make_state(es):
 # Largest paired-content block first; forward edges have weight 1.
 factors=[k for k,e in es.items() for _ in range(e)]
 factors.sort(key=lambda k:(sum(k),k[1]-k[0]),reverse=True)
 a=[];back={}
 for i,j in factors:
  if i==j:a.append(Q(i-1))
  else:
   h=Q(j-i,2);c=Q(i+j-2,2)
   back[len(a)]=h*h*u;a.extend([c,c])
 N=len(a)
 assert all(ai>0 for ai in a)
 def move(v):
  w=[a[i]*v[i]+(v[i-1] if i else V.zero) for i in range(N)]
  for i,b in back.items():w[i]+=b*v[i+1]
  return w
 return N,move,factors

def realize(p,q,es):
 n,move,fs=make_state(es)
 # Verify the determinant of I-zM via its 1x1 and 2x2 diagonal blocks.
 D=sp.Poly(q,z0);P=sp.Poly(p,z0)
 assert D.degree()==n and P.degree()<n and D.nth(0)==1
 check=sp.prod(1-(i-1)*z0 if i==j else 1-(i+j-2)*z0+((i-1)*(j-1)-(j-i)**2*x0)*z0*z0 for i,j in fs)
 assert sp.expand(q-check)==0
 ps=[V.from_expr(P.nth(i).subs(x0,(U-1)/4)) for i in range(n)]
 ds=[V.from_expr(D.nth(i).subs(x0,(U-1)/4)) for i in range(n+1)]
 cs=[]
 for k in range(n):cs.append(ps[k]-sum((cs[j]*ds[k-j] for j in range(k)),V.zero))
 # Shortest path from state n-1-k to output has length k and weight 1.
 # Thus solve triangularly for a unique polynomial initial state.
 v=[V.zero]*n
 for k,c in enumerate(cs):
  w=v[:]
  for _ in range(k):w=move(w)
  v[n-1-k]=c-w[-1]
 # Both generating functions have denominator D and numerator degree <n.
 # Checking n coefficients proves the full rational identity.
 w=v[:]
 for c in cs:assert c==w[-1];w=move(w)
 return v,move

STATE_CHECKS=0
def state_positive(p,q,es,G=0,strict=True):
 global STATE_CHECKS
 v,move=realize(p,q,es)
 for _ in range(G):v=move(v)
 assert all(c>=0 for r in v for c in r.values()),(p,G,v)
 if strict:assert v[-1].get((0,),0)>0
 STATE_CHECKS+=1

def coeffs(out,mu):
 p,q,es=out[mu];d=sum(mu);p=p.as_expr();q=q.as_expr();P=sp.Poly(p,t0)
 assert P.nth(0)==0 and P.degree()==d-1
 assert all(P.nth(j)==P.nth(d-j) for j in range(1,d))
 return [P.nth(j) for j in range(1,d)],q,es

def finite_poly(G,mu):
 return sp.Poly(F(G,mu).as_expr(),t0)

def Qval(A,B,C,d,y):
 return (y*y-2)*A+y*B+C if d==6 else (y*y-y-1)*A+(y-1)*B+C

def main():
 out=rational(7);verify_recurrences(out,7)
 for d in range(2,8):
  for mu in partitions(d):
   co,q,es=coeffs(out,mu);A=co[0];B=co[1] if len(co)>1 else None
   state_positive(A,q,es)
   if d==4:
    state_positive(2*B-5*A,q,es,strict=False)
    state_positive(3*A-B,q,es,strict=False)
   elif d==5:
    state_positive(B-4*A,q,es)
    state_positive(21*A-4*B,q,es,2)
   elif d in (6,7):
    C=co[2]
    def val(y):return Qval(A,B,C,d,y)
    state_positive(val(-2),q,es)
    state_positive(-val(Q(-17,4)),q,es)
    state_positive((-1 if d==6 else 1)*val(Q(-12,5)),q,es)
    if d==6:
     state_positive(-val(-3),q,es)
     state_positive(val(Q(-51,10)),q,es,5)
    else:state_positive(-val(Q(-51,10)),q,es)
 # Size 5->6, G=0 or 1. Parameters disappear by homogeneity.
 bridge56=0
 for G in [0,1]:
  for mu in partitions(5):
   P=finite_poly(G,mu);a,b=P.nth(1),P.nth(2)
   assert a>0 and b>4*a and x0 not in P.as_expr().free_symbols
   Y=a-b
   for nu in partitions(6):
    P=finite_poly(G,nu);A,B,C=[P.nth(i) for i in [1,2,3]]
    assert x0 not in P.as_expr().free_symbols
    assert A*(Y*Y-2*a*a)+B*Y*a+C*a*a<0;bridge56+=1
 # Size 6->7, G=1..4. Universal rational cuts at each G.
 bridge67=0
 for G,y in [(1,-7),(2,Q(-63,10)),(3,-6),(4,Q(-57,10))]:
  for d in (6,7):
   for mu in partitions(d):
    P=finite_poly(G,mu);A,B,C=[P.nth(i) for i in [1,2,3]]
    a=sp.Poly(((-1 if d==7 else 1)*Qval(A,B,C,d,y)).subs(x0,(U-1)/4),U)
    assert a.nth(0)>0 and all(c>=0 for c in a.all_coeffs());bridge67+=1
 # G=0: only the adjacent profiles in Conjecture 4.22 are required.
 bridge0=0
 for mu in partitions(6):
  P=finite_poly(0,mu);A,B,C=[P.nth(i) for i in [1,2,3]]
  assert x0 not in P.as_expr().free_symbols
  for j in range(len(mu)):
   nu=tuple(sorted(mu[:j]+(mu[j]+1,)+mu[j+1:]));P=finite_poly(0,nu);a,b,c=[P.nth(i) for i in [1,2,3]]
   assert x0 not in P.as_expr().free_symbols
   assert any(Qval(A,B,C,6,Q(k,100))>0 and Qval(a,b,c,7,Q(k,100))<0 for k in range(-1300,-425)),(mu,nu)
   bridge0+=1
 print('PASS exact positive-state certificates:',STATE_CHECKS,'; low-genus bridges:',bridge56,bridge67,bridge0,flush=True)
if __name__=='__main__':main()
