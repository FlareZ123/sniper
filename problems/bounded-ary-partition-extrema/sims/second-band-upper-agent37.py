"""Exact all-parameter certificate for the upper second-band boundary diagonals.
Run with Python 3 + SymPy. No arguments: all 70 regions.
Optional arguments s,a0,h0 select a region. Every failed assertion is fatal.
"""
import sympy as S
from functools import lru_cache
T,A,H=S.symbols('t A H',nonnegative=True)

def coeffsign(p,vars=(A,H)):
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

def mats_region(s,a0,h0,vara,varh):
 a=a0+(A if vara else 0);h=h0+(H if varh else 0)
 r=a-s+h;L=r+a;q=L+r+s
 specs=[(0,q),(1,q),(2,q),(0,q+1),(1,q+1),(2,q+1)]
 if not vara and a0==s+1:specs.extend([(3,q),(3,q+1)])
 groups=[(r-i*L,L-i*L) if w==q else (-i*L,r-i*L) for i,w in specs]
 def mat(d):return S.Matrix([[S.expand(hi(0,lo(b,d-i+1)-hi(a,d-i-w+1))) for a,b in groups] for i,w in specs])
 ends={S.Integer(0),S.expand(L-1)}
 for i,w in specs:
  for aa,b in groups:
   for e in [aa+i-1,b+i-1,aa+i+w-1,b+i+w-1]:ends.add(S.expand(hi(0,lo(L-1,e))))
 ds=sorted(ends,key=lambda e:(e.subs({A:10,H:10}),str(e)))
 assert all(coeffsign(b-a)==1 for a,b in zip(ds,ds[1:])),ds
 return a,h,r,L,q,mat,ds

def candidate(s,a0,h0,vara,varh,verbose=False):
 a,h,r,L,q,mat,ds=mats_region(s,a0,h0,vara,varh)
 if s==-1:
  den=T**3-T+1
  v5=S.Matrix([T*(T-1)*(T+1),den,(T-1)*(T*T+T-1),T*T*(T+1),T*(T*T+T-1)])/den
  lsol=-(T+1)*(r*T*T+r*T-r-T**3)/den
 elif s==0:
  den=T*T-T+1
  v5=S.Matrix([T*(T-1),den,T*(T-1),T*T,T*T])/den
  lsol=-(r*T*T+r*T-r-T**3+T*T-T)/den
 else:
  den=T**3+T*T-T+1
  v5=S.Matrix([T*(T-1)*(T+2),den,T*(T*T+T-1),T*T*(T+2),(T+1)*(T*T-1+T)])/den
  lsol=-(r*T**3+3*r*T*T+r*T-2*r-T**4+2*T*T-2*T)/den
 mod=None
 if varh:subs={H:S.solve(lsol-L,H)[0]}
 elif vara:subs={A:S.solve(lsol-L,A)[0]}
 else:
  subs={};p=S.Poly(S.together(lsol-L).as_numer_denom()[0],T)
  factors=[f for f,e in S.factor_list(p)[1] if f.count_roots(q,q+1)>0]
  assert len(factors)==1
  mod=factors[0]
 @lru_cache(None)
 def simpl(z):
  z=S.cancel(z.subs(subs))
  if mod is not None:
   num,den=z.as_numer_denom();num=S.rem(num,mod.as_expr(),T);z=S.cancel(num/den)
  return z
 @lru_cache(None)
 def m(d):return mat(d).applyfunc(simpl)
 def mm(d,v):return (m(d)*v/T).applyfunc(simpl)
 per=[r,r-1] if s==-1 else [r] if s==0 else [r,r+1]
 n=mat(r).rows;M=S.eye(n)
 for d in per:M=(m(d)*M).applyfunc(simpl)
 assert all(z==0 for z in M[:5,5:]),('tail coupling',s,a0,h0,M[:5,5:])
 EE=M[5:,5:];tau=T**len(per);Z=tau*S.eye(n-5)-EE
 vtail=(Z.inv()*M[5:,:5]*v5).applyfunc(simpl)
 v=v5.col_join(vtail).applyfunc(simpl)
 assert all(simpl(z)==0 for z in M*v-tau*v),('period',s,a0,h0)
 z=S.symbols('z',nonnegative=True)
 bound=3*a-s+2*h0 if varh else S.Integer(3*a0-s+2*h0)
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
  aa=coeffsign(ns,(A,z));bb=coeffsign(ds,(A,z))
  return aa*bb if aa and bb else 0
 assert all(sign(tau-1-sum(EE[i,j] for j in range(EE.cols)))==1 for i in range(EE.rows)),('tail block',s,a0,h0,EE)
 if s==-1:
  if a0==1 and not vara:
   words=[(),(r,),(r-1,),(r,r-2),(r,r),(r,r,0),(r,r,r-2),(r,r,1)]
   if h0==1 and not varh:words.append((r,0))
  elif a0==2 and not vara:
   words=[(),(r,),(r-1,),(r+1,),(r,r-2),(r,r)]
   if h0==0 and not varh:words.extend([(r,0),(r,r,0),(r,r,1)])
  else:words=[(),(r,),(r-1,),(r+1,),(r,r)]
 elif s==0:
  if a0==1 and not vara:
   b=S.Matrix([v[6],v[0],v[1],v[3],v[3],v[4],v[2],v[5]])
   assert all(simpl(x)==0 for x in mm(0,b)-b),('second seed',s,a0,h0)
   if h0==0 and not varh:words=[(),(0,),(0,1)];bwords=[(),(1,),(1,0),(1,1)]
   else:words=[(),(r-1,)];bwords=[(),(1,)]
  else:
   words=[(),(r-1,),(r+1,)]
   if a0==2 and h0==0 and not vara and not varh:words.extend([(0,),(r+1,0),(r+1,1)])
 else:
  if a0==2 and not vara:
   words=[(),(r,),(r-1,),(r+1,),(r,r),(r+1,0),(r+1,1),(r+1,2),(r+1,r-1),(r+1,0,0)]
   words.extend([(0,),(1,),(r+1,r),(r+1,1,0)])
   if h0==0 and not varh:words.extend([(0,1),(r+1,r+1)])
  else:
   words=[(),(r,),(r-1,),(r+1,),(r,r),(r,r+2)]
   if a0==3 and h0==0 and not vara and not varh:words.extend([(0,),(r+1,0),(r+1,1)])
 def orbit(v,words):
  V=[]
  for w in words:
   u=v
   for d in w:
    assert coeffsign(d)==1 and coeffsign(L-1-d)==1,('digit',s,a0,h0,d)
    u=mm(d,u)
   V.append(u)
  return V
 V=orbit(v,words)
 if s==0 and a0==1 and not vara:V+=orbit(b,bwords)
 assert all(sign(x)==1 for vv in V for x in vv),('bad positive',s,a0,h0)
 table=[]
 for i,vv in enumerate(V):
  row=[]
  for digit in ds:
   w=mm(digit,vv)
   j=next((j for j,v0 in enumerate(V) if all(sign(x)==1 for x in v0-w)),None)
   if j is None:
    if verbose:print('failed',s,a0,h0,words[i] if i<len(words) else i,digit,flush=True)
    return False,(i,digit),len(V),len(ds)
   row.append(j)
  table.append(row)
 return True,table,len(V),len(ds)

if __name__=='__main__':
 import sys,time
 ss=[int(sys.argv[1])] if len(sys.argv)>1 else [-1,0,1]
 total=0
 for s in ss:
  for a0,vara in [(i,False) for i in range(max(1,s+1),5)]+[(5,True)]:
   if len(sys.argv)>2 and a0!=int(sys.argv[2]):continue
   for h0,varh in [(0,False),(1,False),(2,False),(3,False),(4,True)]:
    if len(sys.argv)>3 and h0!=int(sys.argv[3]):continue
    now=time.time()
    ok,data,n,m=candidate(s,a0,h0,vara,varh,True)
    assert ok,(s,a0,h0,data)
    print('PASS',s,a0,h0,'secs',round(time.time()-now,2),'gen',n,'end',m,flush=True)
    total+=1
 if len(sys.argv)==1:assert total==70
 print('PASS regions',total)
