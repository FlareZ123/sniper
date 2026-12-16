# exact simplex certificate via homogeneous integer coefficients.
import itertools as I
import math
import sympy as S
from functools import lru_cache
@lru_cache(None)
def exponents(n,d):
 if n==1:return ((d,),)
 return tuple((i,)+t for i in range(d+1) for t in exponents(n-1,d-i))

def make_polys():
 # directly form homogeneous degree 5 on seven-variable simplex.
 c,d,x,z,y,j,l,e,f=S.symbols('c d x z y j l e f');vs=(c,d,x,z,y,j,l,e,f)
 a=S.symbols('a:4');u=S.symbols('u:4');v=S.symbols('v:4');r=S.symbols('r');la=S.Rational(1024,343)
 A=x+z+y+j+l;B=x+y;C=z+j+l;U=c+d+C;V=c+d+B;R=c+x+z+l;hS=c+d+A;hT=e+f
 for k in range(3):
  if k==0: aa=(A/2,A/2,c,d);uu=(U/2,U/2,x,y);vv=(V/2,V/2,z,j);ht=1
  if k==1: aa=(A*hT-B*e,B*e,c*hT,d*hT);uu=(0,U*hT,x*hT,y*hT);vv=((c+d)*hT+B*e,B*f,z*hT,j*hT);ht=hT
  if k==2: aa=(A*hT-C*e,C*e,c*hT,d*hT);uu=((c+d)*hT+C*e,C*f,x*hT,y*hT);vv=(0,V*hT,z*hT,j*hT);ht=hT
  P=lambda z:S.Poly(z,*vs)
  aa,uu,vv=map(lambda z:tuple(map(P,z)),(aa,uu,vv));R0=P(R*ht);H=P(hS*ht);w=aa[:3]+(aa[3]+R0,)
  out=P(0)
  for i,j0 in I.combinations(range(4),2):
   k0,l0=[h for h in range(4) if h not in [i,j0]]
   out+=(uu[i]*vv[j0]+vv[i]*uu[j0])*w[k0]*w[l0]*H
   for m,h in [(k0,l0),(l0,k0)]:
    out+=(uu[i]*uu[j0]*vv[m]+vv[i]*vv[j0]*uu[m])*(w[h]*H-(la*(H-aa[m])*R0 if h==3 else P(0)))
   out+=(1-la)*uu[i]*uu[j0]*vv[k0]*vv[l0]*H
  for m in range(4):
   T=[i for i in range(4) if i!=m]
   out+=(H-la*(H-aa[m]))*(vv[m]*S.prod(uu[i] for i in T)+uu[m]*S.prod(vv[i] for i in T))
   out+=uu[m]*vv[m]*S.prod(w[i] for i in T)
  if k:
   # dehomogenize e+f=1 and homogenize degree2 in the interval.
   deh=S.Poly(out.as_expr().subs(f,1-e).expand(),*vs[:-1]);assert deh.degree(e)<=2
   out=P(0)
   for ex,coef in deh.terms():
    out+=P(coef*S.prod(v**h for v,h in zip(vs[:-2],ex[:-1]))*e**ex[-1]*hT**(2-ex[-1]))
  scale=math.lcm(*(int(coef.q) for ex,coef in out.terms()))
  assert all(sum(ex[:7])==5 and ex[7]+ex[8]==(2 if k else 0) for ex,coef in out.terms())
  dct={ex[:7]+(ex[7],):int(coef*scale) for ex,coef in out.terms()}
  yield k,dct,scale

class Cert:
 def __init__(self,n=7,d=5,e=0):
  self.n=n;self.d=d;self.e=e;self.exps=tuple(t+(k,) for t in exponents(n,d) for k in range(e+1));self.idx={a:k for k,a in enumerate(self.exps)}
  self.pairs=list(I.combinations(range(n),2))+([(n,n+1)] if e else [])
  self.transform={}
  self.denom=[]
  for ex in self.exps:
   self.denom.append(math.factorial(d)//math.prod(math.factorial(a) for a in ex[:n])*math.comb(e,ex[n]))
  # coefficient transform for replacement xi -> xi+xj/2, xj -> xj/2, times 2^d; vice versa.
  for p in self.pairs:
   for i,j in [p,p[::-1]]:
    maps=[]
    for ex in self.exps:
     full=ex+(e-ex[-1],)
     mapped=[];a,b=full[i],full[j]
     deg=e if i>=n else d
     for k in range(a+1):
      new=list(full);new[i]=a-k;new[j]=b+k
      mapped.append((self.idx[tuple(new[:-1])],math.comb(a,k)*2**(deg-b-k)))
     maps.append(mapped)
    self.transform[i,j]=maps
 def split(self,f,p):
  out=[]
  for ij in [p,p[::-1]]:
   g=[0]*len(f)
   for val,maps in zip(f,self.transform[ij]):
    if val:
     for k,c in maps:g[k]+=c*val
   out.append(g)
  return out
 def verify(self,coef,maxnodes=200000):
  assert set(coef)<=set(self.exps)
  F=[coef.get(ex,0) for ex in self.exps]
  # The selection rule uses exact integers. Every accepted leaf is certified
  # by nonnegative monomial coefficients, independently of this rule.
  common=math.lcm(*self.denom)
  wt=[common//d for d in self.denom]
  st=[(F,0)];nodes=0;md=0
  while st:
   f,depth=st.pop();nodes+=1;md=max(md,depth)
   neg=[i for i,c in enumerate(f) if c<0]
   if not neg:continue
   assert nodes<=maxnodes and depth<=100, (nodes,depth)
   m=min(neg,key=lambda i:f[i]*wt[i]);ex=self.exps[m]
   support=[i for i,a in enumerate(ex[:self.n]) if a]
   choices=list(I.combinations(support,2))
   if self.e and 0<ex[-1]<self.e:choices.append((self.n,self.n+1))
   assert choices, ('negative vertex',ex,depth)
   best=None
   for p in choices:
    g,h=self.split(f,p)
    # All children have a known positive scale. Normalize the score by it.
    degree=self.e if p[0]>=self.n else self.d
    score=sum(max(0,-v*wt[i]) for child in (g,h) for i,v in enumerate(child))*2**(max(self.d,self.e)-degree)
    key=(score,p)
    if best is None or key<best[0]:best=(key,g,h)
   _,g,h=best;st.extend([(g,depth+1),(h,depth+1)])
  return nodes,md
if __name__=='__main__':
 expected=[(29,6),(511,15),(465,13)]
 for k,coef,scale in make_polys():
  print('case',k,'terms',len(coef),'scale',scale,flush=True)
  result=Cert(e=2 if k else 0).verify(coef)
  assert result==expected[k],result
  print('PASS',result,flush=True)
