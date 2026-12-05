"""Exact all-parameter certificate for the lower critical stripe.
Run with Python 3 + SymPy. No arguments: all 57 regions.
Optional arguments select region prefixes. Every failed assertion is fatal.
"""
import sympy as S
from functools import lru_cache
T,A,R=S.symbols('t A R',nonnegative=True)

def coeffsign(p,vars=(A,R)):
 cs=S.Poly(S.expand(p),*vars).coeffs()
 if all(c>=0 for c in cs):return 1
 if all(c<=0 for c in cs):return -1
 return 0

def lo(a,b):
 c=coeffsign(a-b)
 if c==1:return b
 if c==-1:return a
 raise ValueError(f'not comparable: {a} vs {b}')
def hi(a,b):return -lo(-a,-b)

def candidate(r,a,elim=None,verbose=False):
 r=S.sympify(r);a=S.sympify(a);r0=int(r.subs({A:0,R:0}));a0=int(a.subs({A:0,R:0}));varr=bool(r.free_symbols);vara=bool(a.free_symbols);L=r+a;q=r+2*a
 sp=[(0,q),(1,q),(2,q),(0,q+1),(1,q+1),(2,q+1)]
 if r0==1 and not varr:sp.extend([(3,q),(3,q+1)])
 groups=[(r-i*L,L-i*L) if w==q else (-i*L,r-i*L) for i,w in sp]
 def mat(d):return S.Matrix([[S.expand(hi(0,lo(b,d-i+1)-hi(aa,d-i-w+1))) for aa,b in groups] for i,w in sp])
 ends={S.Integer(0),S.expand(L-1)}
 for i,w in sp:
  for aa,b in groups:
   for e in [aa+i-1,b+i-1,aa+i+w-1,b+i+w-1]:ends.add(S.expand(hi(0,lo(L-1,e))))
 ds=sorted(ends,key=lambda e:(e.subs({A:10,R:10}),str(e)))
 # All clipped breakpoints are included; numerical order is not used for inference.
 if r0==1 and not varr:
  if a0==1 and not vara:
   p=T**5-T**4-7*T**3-5*T*T-3*T-1
   v=S.Matrix([-(19*T**4-16*T**3-149*T*T-84*T-45)/16,(T**4-2*T**3-5*T*T-1)/2,
     -(5*T**4-16*T**3-19*T*T+36*T+21)/32,-(3*T**4-37*T*T-4*T+3)/16,1,
     -(11*T**4-16*T**3-61*T*T-68*T-5)/32,(5*T**4-51*T*T-28*T-11)/16,
     (25*T**4-32*T**3-175*T*T-52*T-31)/8])
  else:
   p=T**6-2*a*T**5-(2*a+4)*T**4+(3*a-1)*T**3+(a+1)*(T*T+T)+1
   F=T**3+2*T*T+T+1;D=(T-1)*(T+1)*F
   v=S.Matrix([(T**5+T**4-T**3+1)/D,T/(T+1),T*T*(T**3+T*T-2*T-1)/D,
     T*T*(T*T+T-1)/((T-1)*F),1,T*(T**4+2*T**3-T-1)/D,
     T*T*(T**3+T*T-T+1)/D,(T**5+T**4-T**3+T*T-T+1)/(T*(T-1)*F)])
 else:
  p=T**4-(q-1)*T**3-(2*L+2)*T*T+(3*a-1)*T+L
  D=T*T+T-1
  v=S.Matrix([0,T/(T+1),(T**3+T*T-2*T-1)/((T+1)*D),T*(T+1)/D,1,T*T*(T+2)/((T+1)*D)])
 mod=None
 if elim is not None:subs={elim:S.solve(p,elim)[0]}
 else:
  subs={};pp=S.Poly(p,T);factors=[f for f,e in S.factor_list(pp)[1] if f.count_roots(q,q+1)>0]
  assert len(factors)==1;mod=factors[0]
 @lru_cache(None)
 def simpl(z):
  z=S.cancel(z.subs(subs))
  if mod is not None:
   num,den=z.as_numer_denom();num=S.rem(num,mod.as_expr(),T);z=S.cancel(num/den)
  return z
 @lru_cache(None)
 def m(d):return mat(d).applyfunc(simpl)
 def mm(d,v):return (m(d)*v/T).applyfunc(simpl)
 M=(m(1)*m(0)).applyfunc(simpl)
 if r0!=1 or varr:
  assert all(z==0 for z in M[:,0])
  v[0]=simpl((M*v)[0]/T**2)
 v=v.applyfunc(simpl)
 assert all(simpl(z)==0 for z in M*v-T*T*v),('period',r0,a0)
 z=S.symbols('z',nonnegative=True);bound=q.subs(elim,0) if elim is not None else q
 @lru_cache(None)
 def sign(f):
  f=simpl(f)
  if f==0:return 1
  if mod is not None:
   ns,ds=f.as_numer_denom()
   for eps in [S.Rational(1,10)**i for i in (6,12,24,48)]:
    ivs=S.polys.polytools.intervals(mod,eps=eps)
    cand=[(lo,hi) for ((lo,hi),m) in ivs if lo>=q and hi<=q+1]
    if len(cand)!=1:continue
    lo,hi=cand[0]
    if all(S.Poly(p,T).count_roots(lo,hi)==0 for p in (ns,ds)):
     return 1 if f.subs(T,(lo+hi)/2)>=0 else -1
   return 0
  ns,ds=f.as_numer_denom();ns=S.expand(ns.subs(T,bound+z));ds=S.expand(ds.subs(T,bound+z))
  aa=coeffsign(ns,(R,A,z));bb=coeffsign(ds,(R,A,z))
  return aa*bb if aa and bb else 0
 assert all(sign(x)==1 and simpl(x)!=0 for x in v),('seed positive',r0,a0)
 if r0==1 and not varr and a0==1 and not vara:
  words=[(),(0,),(1,),(0,0),(1,0),(1,1),(0,0,1),(1,0,0),(1,0,1),(0,0,1,1),(1,0,0,1),(0,0,1,1,1)]
 elif r0==1 and not varr:
  j3=lo(3,L-1)
  words=[(),(0,),(1,),(2,),(0,0),(0,2),(0,j3),(0,L-1),(1,0),(0,0,1),(0,0,2),(0,0,j3),(0,0,L-1)]
  if a0>=6:words=[(),(0,),(1,),(2,),(0,0),(0,2),(0,3),(0,0,L-1)]
 else:
  j3=lo(3,L-1)
  words=[(),(0,),(1,),(0,0),(0,2),(0,j3),(0,0,1),(0,0,2),(0,0,j3),(0,0,L-1),(0,L-1)]
  if r0>=3 and a0>=3:words=[(),(0,),(1,),(0,0),(0,0,L-1)]
  if r0==2 and a0>=4:words=[(),(0,),(1,),(0,0),(0,2),(0,0,L-1)]
 V=[]
 for w in words:
  u=v
  for d in w:
   assert coeffsign(d)==1 and coeffsign(L-1-d)==1
   u=mm(d,u)
  V.append(u)
 assert all(sign(x)==1 for vv in V for x in vv),('generator positive',r0,a0)
 for i,vv in enumerate(V):
  for d in ds:
   w=mm(d,vv)
   j=next((j for j,v0 in enumerate(V) if all(sign(x)==1 for x in w-v0)),None)
   if j is None:
    if verbose:print('failed',r0,a0,words[i],d,flush=True)
    return False,(i,d),len(V),len(ds)
 return True,None,len(V),len(ds)

def regions():
 for r in (1,2,3):
  for a in range(1,7):yield (f'r{r}a{a}',r,a,None)
  yield (f'r{r}a7+',r,7+A,A)
 for a in range(1,7):
  c=max(4,a+4)
  for r in range(4,c):yield (f'r{r}a{a}',r,a,None)
  yield (f'r{c}+a{a}',c+R,a,R)
 yield ('r>=a+4',11+A+R,7+A,R)
 yield ('a>=r+4',4+R,8+R+A,A)
 for d in range(-3,4):yield (f'r=a{d:+d}',7+d+A,7+A,A)

if __name__=='__main__':
 import sys,time
 total=0
 for name,r,a,elim in regions():
  if len(sys.argv)>1 and not any(name.startswith(p) for p in sys.argv[1:]):continue
  tm=time.time()
  ok,data,n,m=candidate(r,a,elim,True)
  assert ok,(name,data)
  print('PASS',name,'secs',round(time.time()-tm,2),'gen',n,'end',m,flush=True)
  total+=1
 if len(sys.argv)==1:assert total==57
 print('PASS regions',total)
