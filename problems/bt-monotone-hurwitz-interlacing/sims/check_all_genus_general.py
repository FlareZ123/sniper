"""Exact all-genus Hurwitz proof via integer positive states and Bezout matrices.
Usage: python check_all_genus_general.py [max_degree default 10].
All arithmetic exact; no sampled parameters, approximate roots or LP solver.
"""
from functools import lru_cache
from collections import Counter,defaultdict
from itertools import product
from math import comb
from sympy.polys.rings import ring
from sympy import ZZ
import time,sys
@lru_cache(None)
def partitions(n,m=1):
 if not n:return ((),)
 return tuple((i,)+p for i in range(m,n+1) for p in partitions(n-i,i))
@lru_cache(None)
def splits(S):
 c=Counter(S);out=[]
 for mask in product(*(range(v+1) for v in c.values())):
  L=tuple(j for j,k in zip(c,mask) for _ in range(k))
  H=tuple(j for (j,v),k in zip(c.items(),mask) for _ in range(v-k))
  w=1
  for k,v in zip(mask,c.values()):w*=comb(v,k)
  out.append((L,H,w))
 return out
R,x,t=ring('x,t',ZZ)
S,z,X,T=ring('z,x,t',ZZ)
@lru_cache(None)
def factor(k):
 i,j=k
 return 1-(i-1)*z if i==j else 1-(i+j-2)*z+((i-1)*(j-1)-(j-i)**2*X)*z*z
@lru_cache(None)
def exponents(d):return {(i,j):d//(i*j) for i in range(1,d+1) for j in range(i,d+1) if i*j<=d and (i,j)!=(1,1)}
@lru_cache(None)
def factors_product(es):
 p=S.one
 for k,e in es:p*=factor(k)**e
 return p
@lru_cache(None)
def denominator(d):return factors_product(tuple(sorted(exponents(d).items())))
def qquot(d,*eds):
 es=exponents(d).copy()
 for ed in eds:
  for k,e in ed.items():es[k]-=e
 assert min(es.values(),default=0)>=0
 return factors_product(tuple(sorted((k,e) for k,e in es.items() if e)))
def zcoeffs(p):
 cs=defaultdict(dict)
 for (g,a,b),c in p.items():cs[g][(a,b)]=c
 return {g:R.from_dict(v) for g,v in cs.items()}
def pairkey(L,R):return (L,R) if L<=R else (R,L)

class Builder:
 def __init__(self):self.out={(1,):(S.one,S.one,{})}
 def degree(self,d):
  out=self.out;D=denominator(d);M=D.degree(z);mus=sorted(partitions(d),key=lambda p:(len(p),p))
  rhs={};joins={};cuts={};flips={}
  @lru_cache(None)
  def prodlift(A,B):
   p,q,es=out[A];r,s,et=out[B]
   return p*r*qquot(d,es,et)
  @lru_cache(None)
  def lift(A):
   p,q,es=out[A];return p*qquot(d,es)
  for mu in mus:
   m=mu[-1];rest=mu[:-1];j=Counter();c=Counter();p=Counter()
   for s,k in Counter(rest).items():
    L=list(rest);L.remove(s);j[tuple(sorted((m+s,)+tuple(L)))]+=s*k
   for a in range(1,m):
    b=m-a;c[tuple(sorted((a,b)+rest))]+=1
    for L,Q,k in splits(rest):p[pairkey(tuple(sorted((a,)+L)),tuple(sorted((b,)+Q)))]+=k
   A=sum((k*prodlift(*AB) for AB,k in p.items()),S.zero)
   if m>1:A+=(T-1)*lift(tuple(sorted((m-1,)+rest)))
   rhs[mu]=zcoeffs(A);joins[mu]=j;cuts[mu]=c;flips[mu]=m-1
  print('d',d,'RHS built',len(mus),'den degree',M,flush=True)
  cs=[]
  for G in range(M+2):
   row={}
   for mu in mus:
    A=rhs[mu].get(G,R.zero)
    A=A+sum((k*row[p] for p,k in joins[mu].items()),R.zero)
    if G:A+=flips[mu]*cs[G-1][mu]
    if G>=2:A+=x*sum((k*cs[G-2][p] for p,k in cuts[mu].items()),R.zero)
    row[mu]=A
   cs.append(row)
  assert all(not cs[G][mu] for G in [M,M+1] for mu in mus)
  for mu in mus:
   P=S.from_dict({(G,a,b):c for G,row in enumerate(cs) for (a,b),c in row[mu].items()});q=D;es=exponents(d).copy()
   assert P.degree(z)<M
   for k,e in es.items():
    f=factor(k)
    for _ in range(e):
     A,B=P.div(f)
     if B:break
     P=A;q=q.exquo(f);es[k]-=1
   out[mu]=(P,q,{k:e for k,e in es.items() if e})
  print('d',d,'constructed',len(mus),flush=True)
 def verify(self,d):
  # Independent literal indexed-part/subset equality after clearing D_d.
  out=self.out;D=denominator(d)
  @lru_cache(None)
  def lift(A):
   p,q,es=out[A];k=qquot(d,es);assert q*k==D;return p*k
  @lru_cache(None)
  def prodlift(A,B):
   p,q,es=out[A];r,s,et=out[B];k=qquot(d,es,et);assert q*s*k==D;return p*r*k
  count=0
  for mu in partitions(d):
   for m in sorted(set(mu)):
    rr=list(mu);rr.remove(m);rest=tuple(rr)
    rhs=(m-1)*z*lift(mu)
    for i,s in enumerate(rest):rhs+=s*lift(tuple(sorted((m+s,)+rest[:i]+rest[i+1:])))
    pairs=Counter()
    for a in range(1,m):
     b=m-a;rhs+=X*z*z*lift(tuple(sorted((a,b)+rest)))
     for mask in range(1<<len(rest)):
      L=tuple(s for i,s in enumerate(rest) if mask>>i&1);H=tuple(s for i,s in enumerate(rest) if not(mask>>i&1))
      pairs[pairkey(tuple(sorted((a,)+L)),tuple(sorted((b,)+H)))]+=1
    rhs+=sum((k*prodlift(*AB) for AB,k in pairs.items()),S.zero)
    if m>1:rhs+=(T-1)*lift(tuple(sorted((m-1,)+rest)))
    assert rhs==lift(mu),(mu,m)
    count+=mu.count(m)
  print('d',d,'exact indexed-part identities',count,flush=True);return count
from fractions import Fraction as Q
from sympy import QQ
W,Z,U,Y=ring('z,u,y',ZZ)
J,U0,Y0=ring('u,y',ZZ)
V,u=ring('u',ZZ)
@lru_cache(None)
def binom_shift(a):return tuple(comb(a,j)*(-1)**(a-j) for j in range(a+1))

def reduce_y(co,d):
 # Strip t; in odd d strip (1+t); rewrite reciprocal factor via y=t+1/t.
 assert len(co)==d-1 and co==co[::-1]
 if d%2:
  cc=[co[0]]
  for a in co[1:-1]:cc.append(a-cc[-1])
  assert cc[-1]==co[-1];co=cc
 m=(d-2)//2;assert len(co)==2*m+1 and co==co[::-1]
 p=[0]*(m+1);p[0]=co[m];a,b=[2],[0,1]
 for j in range(1,m+1):
  for k,v in enumerate(b):p[k]+=co[m+j]*v
  nxt=[0]+b
  for k,v in enumerate(a):nxt[k]-=v
  a,b=b,nxt
 return p

def transform(P,d=None):
 # z_old=2z, x=(u-1)/4. Every monomial has g>=2a, hence integer scale.
 # If d is specified, reduce the palindromic t polynomial at each z,x.
 groups=defaultdict(lambda:[0]*(d-1)) if d is not None else None
 if d is not None:
  for (g,a,b),c in P.items():assert 1<=b<=d-1;groups[g,a][b-1]=c
  terms=((g,a,b,c) for (g,a),co in groups.items() for b,c in enumerate(reduce_y(co,d)) if c)
 else:
  assert all(b==0 for g,a,b in P);terms=((g,a,0,c) for (g,a,b),c in P.items())
 out=defaultdict(int)
 for g,a,b,c in terms:
  assert g>=2*a
  c*=2**(g-2*a)
  for j,k in enumerate(binom_shift(a)):out[g,j,b]+=c*k
 return W.from_dict({m:c for m,c in out.items() if c})

def wc(P,k):return W.from_dict({(0,a,b):c for (g,a,b),c in P.items() if g==k})
def shift(P,k):
 assert all(g>=k for g,a,b in P)
 return W.from_dict({(g-k,a,b):c for (g,a,b),c in P.items()})

@lru_cache(None)
def state_factors(esc):
 fs=[k for k,e in esc for _ in range(e)];fs.sort(key=lambda k:(sum(k),k[1]-k[0]),reverse=True)
 qs=[W.one];pairs=[];a=[];back={}
 for i,j in fs:
  if i==j:
   c=2*(i-1);q=1-c*Z;a.append(c)
  else:
   c=i+j-2;h=j-i;q=(1-c*Z)**2-h*h*U*Z*Z
   back[len(a)]=h*h;a.extend([c,c])
  pairs.append((i,j,c));qs.append(qs[-1]*q)
 assert all(c>0 for c in a)
 def move(v,var):
  w=[a[i]*v[i]+(v[i-1] if i else 0) for i in range(len(a))]
  for i,b in back.items():w[i]+=b*var*v[i+1]
  return w
 return pairs,qs,move

def realize(P,Q0,es,d):
 esc=tuple(sorted(es.items()));pairs,qs,move=state_factors(esc)
 P=transform(P,d);Q0=transform(Q0);assert Q0==qs[-1] and P.degree(Z)<Q0.degree(Z)
 v=[]
 for (i,j,a),q in reversed(list(zip(pairs,qs[:-1]))):
  b=wc(P,0);v.append(b)
  if i==j:P=shift(P-b*q,1)
  else:
   # P=((1-az)*v_B+z*v_A)Q_prev + z^2 P_prev
   c=wc(P-b*(1-a*Z)*q,1);v.append(c)
   P=shift(P-(b*(1-a*Z)+Z*c)*q,2)
 assert not P
 return [J.from_dict({(a,b):c for (g,a,b),c in p.items()}) for p in v[::-1]],move

def eval_state(p,c,m):
 # Evaluate y at a rational cut, multiplied by its denominator^m > 0.
 a,b=c.numerator,c.denominator;out=defaultdict(int)
 for (i,j),v in p.items():out[i]+=v*a**j*b**(m-j)
 return V.from_dict({(i,):v for i,v in out.items() if v})
def lead_state(p,m):return V.from_dict({(i,):v for (i,j),v in p.items() if j==m})

class Series:
 def __init__(self,out):self.out=out;self.cache={};self.initial={};self.moves={}
 def init(self,mu):
  if mu in self.initial:return
  p,q,es=self.out[mu];d=sum(mu)
  v,move=realize(p,q,es,d);self.initial[mu]=v;self.moves[mu]=move;self.cache[mu]=[v]
  pairs,_,_=state_factors(tuple(sorted(es.items())))
  assert pairs[-1][0]!=pairs[-1][1],("no output pair",mu)
 @lru_cache(None)
 def qcoeff(self,G,mu):
  self.init(mu);c=self.cache[mu]
  while len(c)<=G:c.append(self.moves[mu](c[-1],U0))
  out=c[G][-1];m=(sum(mu)-2)//2;co=[V.zero for _ in range(m+1)]
  for (a,b),v in out.items():assert b<=m;co[b][(a,)]=v
  return co
 def certify(self,mu,c,sign=1,maxg=80):
  self.init(mu);m=(sum(mu)-2)//2;move=self.moves[mu]
  v=[sign*(lead_state(p,m) if c is None else eval_state(p,c,m)) for p in self.initial[mu]]
  for G in range(maxg+1):
   if all(a>=0 for p in v for a in p.values()) and v[-1].get((0,),0)>0:
    # The output is the second state of a pair. Its two-step self-loop
    # has a positive u term, so top-u positivity at one even G persists.
    if G%2==0 and v[-1].get((G//2,),0)>0:return G
   v=move(v,u)
  raise AssertionError(('positive-state search failed',mu,c,sign,maxg))

def lim(d):
 D=d-1;return [-(Q(i,D-i)+Q(D-i,i)) for i in range(1,(D+1)//2)]
def cuts(d,e):
 tagged=sorted([(r,0) for r in lim(d)]+[(r,1) for r in lim(e)])
 assert all(k==1-(i%2) for i,(r,k) in enumerate(tagged))
 roots=[r for r,k in tagged];assert len(set(roots))==len(roots) and all(r<-2 for r in roots)
 cs=[]
 for a,b in zip(roots,roots[1:]):
  y=(a+b)/2;r=Q(round(100*y),100);cs.append(r if a<r<b else y)
 return cs+[Q(-2)]
def tailbands(series,d,maxg=80):
 e=d+1;ys=cuts(d,e);maxthr=0;count=0
 for k in (d,e):
  rs=lim(k)
  for mu in partitions(k):
   fs=[(None,1)]+[(y,(-1)**sum(r>y for r in rs)) for y in ys]
   for y,sgn in fs:maxthr=max(maxthr,series.certify(mu,y,sgn,maxg));count+=1
 print('tail',d,'->',e,'threshold',maxthr,'cuts',ys,'state certificates',count,flush=True)
 return maxthr,count

def bezout(g,f):
 # (g(X)f(Y)-g(Y)f(X))/(X-Y), symmetric coefficient matrix.
 n=len(g)-1;assert len(f)<=len(g)
 B=[[V.zero for _ in range(n)] for _ in range(n)];f=f+[V.zero]*(n+1-len(f))
 for i in range(1,n+1):
  for j in range(i):
   c=g[i]*f[j]-f[i]*g[j]
   if c:
    for k in range(i-j):B[i-1-k][j+k]+=c
 return B

def variations(s):
 s=[v for v in s if v];return sum(a!=b for a,b in zip(s,s[1:]))
def sign(v):return (v>0)-(v<0)
STURM=0
Qring,qu=ring('u',QQ)
def strict_pos(p):
 global STURM
 if not p or p.get((0,),0)<=0:return False
 if all(c>=0 for c in p.values()):return True
 # Exact Sturm at 0 and +infinity; p(0)>0 excludes endpoint.
 STURM+=1;p=Qring.from_dict(dict(p));s=[p,p.diff(qu)]
 if not s[-1]:return True
 while s[-1]:
  a,b=s[-2:];r=-a.rem(b)
  if not r:break
  r=r/abs(r.LC);s.append(r)
 return variations([sign(a.get((0,),0)) for a in s])==variations([sign(a.LC) for a in s])

def pd(B):
 # Fraction-free Bareiss: consecutive pivots are leading principal minors.
 n=len(B);M=[r[:] for r in B];prev=V.one
 for k in range(n):
  q=M[k][k]
  assert strict_pos(q),('nonpositive Bezout minor',k,q)
  for i in range(k+1,n):
   for j in range(k+1,n):M[i][j]=(q*M[i][j]-M[i][k]*M[k][j]).exquo(prev)
  prev=q
 return n

def evalp(p,y):
 ans=V.zero
 for a in reversed(p):ans=ans*y+a
 return ans

def finite(series,d,threshold):
 count=pc=minor=b0pair=b0minor=0
 for G in range(threshold):
  for e in [d,d+1]:
   for mu in partitions(e):
    p=series.qcoeff(G,mu)
    assert strict_pos(p[-1]) and strict_pos(evalp(p,-2)),('root endpoint',G,mu)
    pc+=2
    if G%2==0:
     assert all(not a or a.degree()<=G//2 for a in p)
     pi=[V(a.get((G//2,),0)) for a in p]
     assert strict_pos(pi[-1]) and strict_pos(evalp(pi,-2)),('b=0 endpoint',G,mu)
  for mu in partitions(d):
   f=series.qcoeff(G,mu)
   for m in set(mu):
    rest=list(mu);rest.remove(m);nu=tuple(sorted(rest+[m+1]));g=series.qcoeff(G,nu)
    # Odd->even: g has degree one higher; even->odd: equal degree,
    # orientation makes larger-size roots occur just before smaller-size ones.
    B=bezout(g,f) if d%2 else bezout(f,g)
    minor+=pd(B);count+=1
    if G%2==0:
     fi=[V(a.get((G//2,),0)) for a in f];gi=[V(a.get((G//2,),0)) for a in g]
     b0minor+=pd(bezout(gi,fi) if d%2 else bezout(fi,gi));b0pair+=1
  print('prefix',d,'->',d+1,'G',G,'pairs',count,'minors',minor,'b=0 pairs',b0pair,'Sturm',STURM,flush=True)
 return count,pc,minor,b0pair,b0minor

def main():
 maxd=int(sys.argv[1]) if len(sys.argv)>1 else 10
 assert maxd>=3
 start=time.time();b=Builder();s=Series(b.out);ident=states=pairs=ends=minors=b0pairs=b0minors=0;thresholds=[]
 for d in range(2,maxd+1):
  b.degree(d);ident+=b.verify(d)
  if d>=3:
   th,c=tailbands(s,d-1);states+=c;thresholds.append(th)
   a,e,m,bp,bm=finite(s,d-1,th);pairs+=a;ends+=e;minors+=m;b0pairs+=bp;b0minors+=bm
  print('through size',d,'elapsed',round(time.time()-start,2),flush=True)
 print('PASS all-genus through',maxd,'thresholds',thresholds,'identities',ident,'states',states,'pairs',pairs,'endpoints',ends,'minors',minors,'b=0 pairs',b0pairs,'b=0 minors',b0minors,'Sturm',STURM,flush=True)
if __name__=='__main__':main()
