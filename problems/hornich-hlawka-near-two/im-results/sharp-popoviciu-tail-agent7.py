"""Exact sharp weighted Popoviciu curvature-tail certificate, Agent 7.
Requires Python 3 and SymPy 1.14.0; uses integer/rational arithmetic only.
Proof: sharp-popoviciu-tail-agent7.md. Linux/macOS (multiprocessing fork).
Checks a dense open subset of strict sorted positive weights; continuity
extends the conclusion to all positive weights. No floating-point decisions.
"""
from itertools import combinations
from fractions import Fraction as F
from math import gcd,lcm,comb,factorial
from functools import reduce,lru_cache
from collections import Counter,defaultdict
import sympy as sp
import time
import multiprocessing as mp
Z=()
ONE=((0,0,1),)
A=((1,0,1),)
B=((0,1,1),)

def trim(d):return tuple((i,j,c) for (i,j),c in sorted(d.items()) if c)
def add(a,b):
 d=defaultdict(int)
 for i,j,c in a+b:d[i,j]+=c
 return trim(d)
def scale(a,c):return tuple((i,j,x*c) for i,j,x in a if x*c)
def neg(a):return scale(a,-1)
def sub(a,b):return add(a,neg(b))
def mul(a,b):
 d=defaultdict(int)
 for i,j,x in a:
  for k,l,y in b:d[i+k,j+l]+=x*y
 return trim(d)
def psum(a):return reduce(add,a,Z)
def ev(a,x,y):return sum(c*x**i*y**j for i,j,c in a)
def sign(a):return (a>0)-(a<0)
def prim(a):
 if not a:return a
 g=reduce(gcd,(c for i,j,c in a));return tuple((i,j,c//g) for i,j,c in a)
def det3(a,b,c):return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def cp(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def setup():
 c=sub(sub(ONE,A),B);om=sub(ONE,A);w=[A,B,c];u=[sub(ONE,v) for v in w]
 I=[tuple(int(i==j) for j in range(3)) for i in range(3)];S=(1,1,1);pairs=[tuple(1-v for v in x) for x in I]
 # L=a b c (1-a)(1-b)(1-c); all coefficients polynomial after scaling
 L=reduce(mul,w+u);terms=[]
 def add_terms(v,t,d):
  for s in [1,-1]:terms.append((tuple(s*x for x in v),neg(t),d))
 for i,v in enumerate(I):add_terms(v,mul(w[i],A),reduce(mul,w[:i]+w[i+1:]+u))
 add_terms(S,A,L)
 for i,v in enumerate(pairs):add_terms(v,mul(u[i],A),neg(reduce(mul,w+u[:i]+u[i+1:])))
 for i,v in enumerate(I):add_terms(v,mul(w[i],om),neg(reduce(mul,[A]+w[:i]+w[i+1:]+u[1:])))
 add_terms(S,om,reduce(mul,[A]+w+u[1:]))
 cons=[(S,Z)]
 planes=list(dict.fromkeys([(v,t) for v,t,d in terms]+cons))
 rays=set()
 for (a,A0),(b,B0),(c,C0) in combinations(planes,3):
  d=det3(a,b,c)
  if not d:continue
  cols=[cp(b,c),cp(c,a),cp(a,b)]
  z=tuple(scale(psum(scale(t,v[i]) for t,v in zip((A0,B0,C0),cols)),-sign(d)) for i in range(3))
  r=abs(d)
  g=reduce(gcd,[r]+[x for p in z for i,j,x in p]);z=tuple(tuple((i,j,x//g) for i,j,x in p) for p in z);r//=g
  rays.add(z+(((0,0,r),),))
 normals=list(dict.fromkeys(v for v,t in planes))
 for a,b in combinations(normals,2):
  p=cp(a,b);g=reduce(gcd,p)
  if g:
   for s in [1,-1]:rays.add(tuple(((0,0,s*x//g),) if x else Z for x in p)+(Z,))
 rays=sorted(rays)
 def evalray(r,v,t):return add(psum(scale(r[i],v[i]) for i in range(3)),mul(r[3],t))
 vals=[[evalray(r,v,t) for v,t,d in terms] for r in rays]
 cvs=[[evalray(r,v,t) for v,t in cons] for r in rays]
 return rays,vals,cvs,[d for v,t,d in terms],terms

# homogeneous coefficient test on sorted simplex: a=x/3,b=x/3+y/2,c=x/3+y/2+z
@lru_cache(None)
def bern(p):
 if not p:return 0
 d=max(i+j for i,j,c in p);out=defaultdict(int)
 # substitute a=X/3S,b=(2X+3Y)/6S, S=X+Y+Z, multiply (6S)^d
 for i,j,c in p:
  for k in range(j+1):
   t=c*2**i*comb(j,k)*2**(j-k)*3**k*6**(d-i-j)
   n=d-i-j
   for l in range(n+1):
    for h in range(n-l+1):out[i+j-k+l,k+h]+=t*comb(n,l)*comb(n-l,h)
 if all(v>=0 for v in out.values()):return 1
 if all(v<=0 for v in out.values()):return -1
 return 0
x,y=sp.symbols('a b')
@lru_cache(None)
def poly(p):return sp.Poly.from_dict({(i,j):c for i,j,c in p},(x,y),domain='ZZ')
@lru_cache(None)
def factors(p):
 if not p:return ()
 fs=poly(prim(p)).factor_list()[1]
 return tuple(tuple(sorted((i,j,int(c)) for (i,j),c in f.terms())) for f,k in fs if bern(tuple(sorted((i,j,int(c)) for (i,j),c in f.terms())))==0)

def as_uni(p):
 return sp.Poly(p,x,domain='ZZ')
def project(factors0):
 # input primitive irreducible factors, deg b <=1
 fs=[poly(f).as_expr() for f in factors0]+[y-x,2*y+x-1]
 # include a>=0,a<=1/3 in root isolation bounds
 unis=set(); lin=[]
 for f in fs:
  pp=sp.Poly(f,y)
  assert pp.degree()<=1
  if pp.degree()==0:unis.add(as_uni(f));continue
  q,p=pp.all_coeffs();lin.append((q,p));unis.add(as_uni(q))
 for (q,p),(s,r) in combinations(lin,2):
  unis.add(as_uni(q*r-p*s))
 fac=set()
 for p in unis:
  if p.is_zero:continue
  for f,k in p.factor_list()[1]:fac.add(f)
 fac=sorted(fac,key=str)
 print('projection',len(fac),'polys',flush=True)
 roots=sp.intervals(fac,eps=sp.Rational(1,10**18),inf=0,sup=sp.Rational(1,3),strict=True)
 samples=[];prev=F(0)
 for (a,b),ids in roots:
  a,b=F(a),F(b)
  if b<=0 or a>=F(1,3):continue
  assert prev<a,(prev,a,b)
  samples.append((prev+a)/2);prev=b
 if prev<F(1,3):samples.append((prev+F(1,3))/2)
 print('vertical intervals',len(samples),flush=True)
 cells=[]
 for a in samples:
  af=sp.Rational(a.numerator,a.denominator)
  bs={a,(1-a)/2}
  for q,p in lin:
   b=F(-p.subs(x,af)/q.subs(x,af))
   if a<b<(1-a)/2:bs.add(b)
  bs=sorted(bs)
  for b,c in zip(bs,bs[1:]):cells.append((a,(b+c)/2))
 return cells

def ieval(p,an,ad,bn,bd):
 if not p:return 0
 # all products same positive denominator, max degrees independently
 I=max(i for i,j,c in p);J=max(j for i,j,c in p)
 return sum(c*an**i*ad**(I-i)*bn**j*bd**(J-j) for i,j,c in p)

def sample_graph(vals,cvs,a,b):
 def s(p):return sign(ieval(p,a.numerator,a.denominator,b.numerator,b.denominator))
 signs={p:s(p) for row in vals+cvs for p in row}
 elig=[i for i,c in enumerate(cvs) if all(signs[p]>=0 for p in c)]
 masks={i:(sum((signs[p]>0)<<k for k,p in enumerate(vals[i])),sum((signs[p]<0)<<k for k,p in enumerate(vals[i]))) for i in elig}
 return elig,masks

@lru_cache(None)
def allfac(p):
 c,fs=poly(p).factor_list();return int(c),tuple((tuple(sorted((i,j,int(c)) for (i,j),c in f.terms())),int(k)) for f,k in fs)
@lru_cache(None)
def det(Q):
 n=len(Q)
 if n==0:return ONE
 if n==1:return Q[0][0]
 if n==2:return sub(mul(Q[0][0],Q[1][1]),mul(Q[0][1],Q[1][0]))
 return psum(scale(mul(Q[0][j],det(tuple(row[:j]+row[j+1:] for row in Q[1:]))),(-1)**j) for j in range(n) if Q[0][j])
def submat(Q,inds,cols=None):
 if cols is None:cols=inds
 return tuple(tuple(Q[i][j] for j in cols) for i in inds)
def matrix(mask):
 inds=[i for i in range(N) if mask>>i&1]
 return tuple(tuple(psum(TERM_MATS[k][i][j] for k in inds) for j in range(4)) for i in range(4))
def signfac(p):
 if not p:return 0
 if (s:=bern(p)):return s
 c,fs=allfac(prim(p));s=sign(c)
 for f,k in fs:
  if k%2:
   t=bern(f)
   if not t:return None
   s*=t
 return s

def work(mask):
 if any(mask>>i&3==3 for i in range(0,N,2)):return ('opposite',mask)
 for i,(v,t,d) in enumerate(TERMS):
  if v==(-1,-1,-1) and mask>>i&1:return ('opposite',mask)
 Q=matrix(mask)
 for r in range(3,-1,-1):
  found=False
  for J in combinations(range(3),r):
   h=det(submat(Q,J))
   if h:found=True;break
  if found:break
 K=tuple(i for i in range(3) if i not in J)
 zs={};H=submat(Q,J);l=tuple(neg(Q[i][3]) for i in J)
 for k,i in enumerate(J):
  C=tuple(row[:k]+(l[j],)+row[k+1:] for j,row in enumerate(H));zs[i]=det(C)
 for i in K:
  residual=add(psum(mul(Q[i][j],zs[j]) for j in J),mul(Q[i][3],h))
  if residual:return ('inconsistent',mask,r)
 q=det(submat(Q,J+(3,)))
 if not q:return ('zero',mask,r)
 sq,sh=signfac(q),signfac(h)
 if sq is not None and sh is not None and sq==sh:return ('nonnegative',mask,r)
 num,den=sp.cancel(poly(q).as_expr()/poly(h).as_expr()).as_numer_denom()
 pn=tuple(sorted((i,j,int(c)) for (i,j),c in sp.Poly(num,x,y).terms()));pd=tuple(sorted((i,j,int(c)) for (i,j),c in sp.Poly(den,x,y).terms()))
 sn,sd=signfac(pn),signfac(pd)
 if sn is not None and sd is not None and sn==sd:return ('nonnegative-cancel',mask,r)
 return ('residual',mask,r,J,K,h,zs,pn,pd,Q)

@lru_cache(None)
def sign_unknowns(p):
 if not p:return 0,()
 if (s:=bern(p)):return s,()
 c,fs=allfac(prim(p));s=sign(c);uf=[]
 for f,k in fs:
  if k%2:
   t=bern(f)
   if t:s*=t
   else:uf.append(f)
 return s,tuple(uf)

def rat_condition(num,den,want):
 if not num:return True
 s,fs=sign_unknowns(num);t,gs=sign_unknowns(den)
 uf=tuple(sorted(set(fs)^set(gs)));sgn=s*t*want
 if not uf:return sgn==1
 return uf,sgn

def prepare_exact(s):
 _,mask,r,J,K,h,zs,pn,pd,Q=s
 cond=[rat_condition(pn,pd,-1)]
 if cond[-1] is False:return None
 H=submat(Q,J);Ns={}
 for j in K:
  l=tuple(neg(Q[i][j]) for i in J)
  for k,i0 in enumerate(J):
   C=tuple(row[:k]+(l[q],)+row[k+1:] for q,row in enumerate(H));Ns[i0,j]=det(C)
 for i,(v,t,d) in enumerate(TERMS+[((1,1,1),Z,Z)]):
  # Only constraints independent of free variables are used for rank-deficient systems.
  if r<3:
   coef={j:add(psum(scale(Ns[k,j],v[k]) for k in J),scale(h,v[j])) for j in K}
   if any(coef.values()):continue
  p=add(psum(scale(zs[j],v[j]) for j in J),mul(t,h));want=1 if i==len(TERMS) or mask>>i&1 else -1
  c=rat_condition(p,h,want)
  if c is False:return None
  cond.append(c)
 return tuple(sorted(set(c for c in cond if c is not True)))

def sample_intervals(polys,var,lo,hi):
 # primitive distinct irreducible factors; simultaneous exact disjoint isolations
 fs=set()
 for p in polys:
  pp=sp.Poly(p,var,domain='QQ')
  if pp.is_zero or pp.degree()<1:continue
  for f,k in pp.factor_list()[1]:fs.add(f.monic())
 fs=sorted(fs,key=str)
 if not fs:return [(lo+hi)/2]
 roots=sp.intervals(fs,eps=sp.Rational(1,10**18),inf=lo,sup=hi,strict=True)
 out=[];prev=F(lo);hi=F(hi)
 for (a,b),ids in roots:
  a,b=F(a),F(b)
  if b<=F(lo) or a>=hi:continue
  # roots extremely near endpoints may have enclosure touching endpoint; refine as needed
  assert prev<a,(prev,a,b,fs)
  out.append((prev+a)/2);prev=b
 if prev<hi:out.append((prev+hi)/2)
 return out

def cad2(conds):
 # strict product sign constraints, factor keys canonical.
 if any((fs,-s) in conds for fs,s in conds):return 'direct-conflict',0,0,0
 # linear GF(2) elimination of signs (sign -1 encoded 1)
 factors=sorted(set(f for fs,s in conds for f in fs));index={f:i for i,f in enumerate(factors)}
 basis={}
 for fs,s in conds:
  mask=sum(1<<index[f] for f in fs);v=int(s<0)
  while mask:
   j=mask.bit_length()-1
   if j not in basis:basis[j]=(mask,v);break
   m,w=basis[j];mask^=m;v^=w
  if not mask and v:return 'parity-conflict',0,0,0
 # full sign-invariant cylindrical algebraic decomposition on open triangle.
 fs=[poly(f).as_expr() for f in factors]+[y-x,2*y+x-1]
 ps=[];proj=[]
 for f in fs:
  pp=sp.Poly(f,y)
  if pp.degree()==0:proj.append(f);continue
  proj.append(pp.LC());proj.append(sp.resultant(f,sp.diff(f,y),y));ps.append(f)
 for f,g in combinations(ps,2):proj.append(sp.resultant(f,g,y))
 aps=sample_intervals(proj,x,F(0),F(1,3));tot=0
 for a in aps:
  ar=sp.Rational(a.numerator,a.denominator);lo=a;hi=(1-a)/2
  bps=sample_intervals([f.subs(x,ar) for f in ps],y,lo,hi)
  for b in bps:
   sig={f:sign(ieval(f,a.numerator,a.denominator,b.numerator,b.denominator)) for f in factors};tot+=1
   if all(reduce(lambda u,f:u*sig[f],ff,1)==s for ff,s in conds):
    return 'counterexample',a,b,conds
 return 'cad-unsat',len(aps),tot,len(factors)

def work_exact(s):
 t=time.time();c=prepare_exact(s)
 if c is None:return s[1],('sign-excluded',0,0,0),time.time()-t
 if s[2]!=3:return s[1],('singular-unresolved',s[2],0,0),time.time()-t
 z=cad2(c);return s[1],z,time.time()-t

def main():
 global RAYS,VALS,CVS,COEFF,TERMS,N,TERM_MATS
 RAYS,VALS,CVS,COEFF,TERMS=setup();N=len(TERMS);ALL=(1<<N)-1
 aps={prim(p) if p[-1][2]>0 else neg(prim(p)) for row in VALS+CVS for p in row if p and bern(p)==0}
 fs=set(f for p in aps for f in factors(p));cells=project(fs)
 patterns=set();PATS=set()
 for a,b in cells:
  elig,masks=sample_graph(VALS,CVS,a,b);patterns.add(tuple(sorted(masks.items())))
 for pat in patterns:
  for i,(p,n) in pat:
   if not RAYS[i][3]:continue
   unknown=ALL^(p|n);u=unknown
   while True:
    PATS.add(p|u)
    if u==0:break
    u=(u-1)&unknown
 print('arrangement',len(RAYS),len(fs),len(cells),len(patterns),len(PATS),flush=True)
 TERM_MATS=[]
 for v,t,d in TERMS:
  row=[((0,0,x),) if x else Z for x in v]+[t]
  TERM_MATS.append([[mul(d,mul(x,y)) for y in row] for x in row])
 # Fork is only for speed. With one worker replace pool.imap_unordered by map.
 cnt=Counter();out=[];t=time.time()
 with mp.get_context('fork').Pool(4) as pool:
  for s in pool.imap_unordered(work,sorted(PATS),chunksize=2):
   cnt[s[0]]+=1
   if s[0]=='residual':out.append(s)
 print('stationarity',dict(sorted(cnt.items())),'residual ranks',dict(sorted(Counter(s[2] for s in out).items())),flush=True)
 assert sum(cnt.values())==len(PATS)
 cnt2=Counter();stats=Counter();bad=[];cad=[]
 with mp.get_context('fork').Pool(4) as pool:
  for s in pool.imap_unordered(work_exact,out,chunksize=1):
   cnt2[s[1][0]]+=1
   if s[1][0]=='cad-unsat':
    stats['vertical_intervals']+=s[1][1];stats['cells']+=s[1][2];stats['max_factors']=max(stats['max_factors'],s[1][3]);cad.append(s[:2])
   elif s[1][0] not in ('sign-excluded','direct-conflict','parity-conflict'):bad.append(s)
 for s in sorted(cad):print('CAD',s,flush=True)
 assert not bad,bad
 assert sum(cnt2.values())==len(out)
 print('PASS',dict(sorted(cnt2.items())),dict(sorted(stats.items())),flush=True)
if __name__=='__main__':main()
