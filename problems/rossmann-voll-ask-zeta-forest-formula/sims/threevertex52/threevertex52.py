"""Exact symbolic affine-parameter proof generator for 3-vertex incidence zetas.
Requires Python 3 and libz3 (via z3lite.py). No floating-point operations."""
from collections import defaultdict, Counter
from fractions import Fraction as F
from itertools import combinations
from math import gcd,lcm,comb
import json,re,time,sys
from hyperfaces52 import precompute
N=7 # six multiplicities plus affine constant, full-support omitted
ZERO=(0,)*N
ONE=(0,)*(N-1)+(1,)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def sub(a,b):return add(a,mul(-1,b))
def val(a,mu):return sum(x*y for x,y in zip(a,tuple(mu)+(1,)))
def norm(a):
 d=lcm(*(F(x).denominator for x in a)); A=tuple(int(x*d) for x in a)
 g=gcd(*A);return tuple(x//g for x in A) if g else A

def smtform(a):
 a=norm(a);ts=[]
 for i,c in enumerate(a[:-1]):
  if c==1:ts.append('m'+str(i+1))
  elif c:ts.append('(* %s m%s)'%(c,i+1))
 if a[-1]:ts.append(str(a[-1]))
 return '0' if not ts else ts[0] if len(ts)==1 else '(+ '+' '.join(ts)+')'
class Region:
 def __init__(self,mu):self.mu=mu;self.c=set();self.steps=[];self.fixed=(0,) if mu[0]==0 else (1,3)
 def require(self,op,a):
  a=norm(tuple(0 if i in self.fixed else x for i,x in enumerate(a)));v=val(a,self.mu)
  assert (v==0 if op=='=' else v>0 if op=='>' else v>=0), (op,a,self.mu,v)
  if not any(a[:-1]):return
  if op=='=' and next(x for x in a if x)!=abs(next(x for x in a if x)):a=mul(-1,a)
  self.c.add((op,a))
 def eq(self,a,b):self.require('=',sub(a,b))
 def compress(self):
  # Equality row reduction (exact rational); then inequality normalization
  # and dominance under the known nonnegative domain variables.
  E=[list(map(F,a)) for op,a in sorted(self.c) if op=='='];r=0;piv=[]
  for i in range(N-1):
   k=next((k for k in range(r,len(E)) if E[k][i]),None)
   if k is None:continue
   E[r],E[k]=E[k],E[r];E[r]=[x/E[r][i] for x in E[r]]
   for k in range(len(E)):
    if k!=r and E[k][i]:E[k]=[x-E[k][i]*y for x,y in zip(E[k],E[r])]
   piv.append(i);r+=1
  E=E[:r];out={('=',norm(a)) for a in E}
  def dom(a):
   if self.fixed==(0,):
    # m2=1+b, m4=m2+c; m3,m5,m6 >=0.
    return (a[1]+a[3],a[3],a[2],a[4],a[5],a[-1]+a[1]+a[3])
   # m1=1+b, m5=m3+c; m3,m6 >=0.
   return (a[0],a[2]+a[4],a[4],a[5],a[-1]+a[0])
  I={}
  for op,a in sorted(self.c):
   if op=='=':continue
   a=list(map(F,a))
   for i,e in zip(piv,E):
    if a[i]:a=[x-a[i]*y for x,y in zip(a,e)]
   a=norm(a)
   if op=='>':a=a[:-1]+(a[-1]-1,)
   g=gcd(*a[:-1]);
   if g:a=tuple(x//g for x in a)
   z=dom(a)
   if all(x>=0 for x in z):continue
   if not any(a[:-1]):continue
   I[a]=z
  # Drop a constraint only if another retained form dominates it on the domain.
  items=sorted(I.items(),key=lambda x:(sum(abs(y) for y in x[1]),x[0]));kept=[]
  for a,z in items:
   if any(all(u>=v for u,v in zip(z,w)) for _,w in kept):continue
   kept.append((a,z))
  out|={('>=',a) for a,z in kept};self.c=out
  return self
 def expr(self):return '(and '+' '.join('(%s %s 0)'%(op,smtform(a)) for op,a in sorted(self.c)) +')' if self.c else 'true'

def symbolic():
 L=[ZERO]
 for S in range(1,8):L.append(tuple(int(bool(S & i)) for i in range(1,7))+(-S.bit_count(),))
 P=defaultdict(int)
 for J,cs in precompute(3):
  e=ZERO
  for j in J:e=add(e,L[j])
  for k,c in cs:P[(len(J),add(e,mul(k,ONE)))]+=c
 return {key:v for key,v in P.items() if v}
P0=symbolic()

def groups(P,mu):
 g=defaultdict(list)
 for (j,a),c in P.items():g[j,val(a,mu)].append((a,c))
 return g

def collapse(P,R,all_groups=False):
 Q=defaultdict(int)
 for (j,e),g in groups(P,R.mu).items():
  C=sum(c for a,c in g)
  if all_groups or C==0:
   a=g[0][0]
   for b,c in g[1:]:R.eq(a,b)
   if C:Q[j,a]+=C
  else:
   for a,c in g:Q[j,a]+=c
 return {k:v for k,v in Q.items() if v}

def leading(P,mu):
 gs=groups(P,mu);b=max((F(-e,j) for (j,e),g in gs.items() if j and sum(c for a,c in g)),default=None)
 if b is None:return None,None,()
 terms=[(j,g) for (j,e),g in gs.items() if j and F(-e,j)==b and sum(c for a,c in g)]
 j,g=terms[0];B=mul(F(-1,j),g[0][0])
 H=[0]*(1+max(j for j,g in terms));H[0]=1
 for j,g in terms:H[j]=sum(c for a,c in g)
 return b,B,tuple(H)

def face_constraints(P,R,B,mingap=None):
 # The groups which cancel are collapsed earlier. All remaining terms
 # must be nonnegative-gap; require zero at face, >0 away from it.
 for (j,a),c in P.items():
  g=add(a,mul(j,B));v=val(g,R.mu)
  assert v>=0,(j,a,B,v)
  if v==0:R.require('=',g)
  elif mingap is not None:R.require('>=',sub(g,mul(mingap,ONE)))
  else:R.require('>',g)

def quotient(P,a,R):
 # Divide by 1-x^a T; prove exact via cancellation of finite remainder.
 Q=defaultdict(int);D=defaultdict(int,P);d=max(j for j,e in P)
 for j in range(d):
  for (k,b),c in list(D.items()):
   if k==j and c:
    Q[j,b]+=c;D[j,b]-=c;D[j+1,add(b,a)]+=c
 rem={k:v for k,v in D.items() if v}
 if any(sum(c for a,c in g) for g in groups(rem,R.mu).values()):return None
 for g in groups(rem,R.mu).values():
  for b,c in g[1:]:R.eq(g[0][0],b)
 return collapse({k:v for k,v in Q.items() if v},R)

# Exact unitary classification using cyclotomic polynomials degree <=7.
CYC=[(1,-1),(1,1),(1,1,1),(1,0,1),(1,1,1,1,1),(1,-1,1),(1,1,1,1,1,1,1),(1,0,0,0,1),(1,0,0,1,0,0,1),(1,-1,1,-1,1),(1,0,-1,0,1),(1,-1,1,-1,1,-1,1),(1,0,0,-1,0,0,1)]
def div_poly(P,Q):
 d=len(P)-len(Q)
 if d<0:return None
 R=list(P);D=[0]*(d+1)
 for j in range(d+1):
  c=R[j];D[j]=c
  for k,q in enumerate(Q):R[j+k]-=c*q
 return tuple(D) if not any(R) else None
def cyclo(H):
 P=H
 for Q in CYC:
  while len(P)>1:
   D=div_poly(P,Q)
   if D is None:break
   P=D
 return P==(1,)

def root_eval(P,B,xi,mu):
 D=defaultdict(list)
 for (j,a),c in P.items():
  g=add(a,mul(j,B));D[val(g,mu)].append((g,c*xi**j))
 nonzero=sorted((e,g) for e,g in D.items() if sum(c for a,c in g))
 return D,nonzero

def certify_eval(P,R,B,xi,need_rate):
 D,nz=root_eval(P,B,xi,R.mu)
 if not nz:return None
 e,g=nz[0];c=sum(c for a,c in g);a=g[0][0]
 # Force all lower zero groups to cancel. All terms at first nonzero
 # gap are equal, and every remaining term is strictly higher.
 for h,gg in D.items():
  if h<e:
   assert sum(c for b,c in gg)==0
   for b,k in gg[1:]:R.eq(gg[0][0],b)
  elif h==e:
   for b,k in gg[1:]:R.eq(a,b)
  else:
   for b,k in gg:R.require('>',sub(b,a))
 if need_rate:
  R.require('>',sub(ONE,a));R.require('>',a)
 return e,c,a

def analyze(mu):
 R=Region(mu);P=defaultdict(int)
 for (j,a),c in P0.items():P[j,tuple(0 if i in R.fixed else x for i,x in enumerate(a))]+=c
 P=collapse({k:v for k,v in P.items() if v},R)
 for k in range(8):
  b,B,H=leading(P,mu)
  if b is None:return None,('constant',mu,R.steps)
  # Cancel only exact unitary top factors when necessary.
  if not cyclo(H):
   face_constraints(P,R,B);R.steps.append(('noncyclotomic',B,H));return R,None
  if sum(H)==0:
   Q=quotient(P,mul(-1,B),R)
   if Q is not None:
    # No need to impose face constraints before a proved exact division.
    R.steps.append(('divide',mul(-1,B),H));P=Q;continue
  # Certify a simple real inward root with subunit displacement.
  for xi in (1,-1):
   if sum(c*xi**j for j,c in enumerate(H)):continue
   d=sum(j*c*xi**(j-1) for j,c in enumerate(H) if j)
   if not d:continue
   D,nz=root_eval(P,B,xi,mu)
   if not nz:continue
   e,g=nz[0];c=sum(c for a,c in g)
   if 0<e<1 and xi*c*d>0:
    face_constraints(P,R,B);z=certify_eval(P,R,B,xi,True)
    R.steps.append(('inward',B,H,xi,z[2],z[1]));return R,None
  # Complex primitive sixth root in the cubic face, xi^2=xi-1.
  if H==(1,0,0,1):
   powers=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
   G=defaultdict(list)
   for (j,a),c in P.items():
    g=add(a,mul(j,B));u,v=powers[j%6];G[val(g,mu)].append((g,c*u,c*v))
   nz=[]
   for e,gg in G.items():
    u=sum(a for _,a,b in gg);v=sum(b for _,a,b in gg)
    if u or v:nz.append((e,gg,u,v))
   if nz:
    e,gg,u,v=min(nz,key=lambda z:z[0])
    if 0<e<1 and 2*u+v<0:
     face_constraints(P,R,B);a=gg[0][0]
     for h,hh in G.items():
      if h<=e:
       for b,_,_ in hh[1:]:R.eq(hh[0][0],b)
      else:
       for b,_,_ in hh:R.require('>',sub(b,a))
     R.require('>',a);R.require('>',sub(ONE,a))
     R.steps.append(('complex_inward',B,H,'phi6',a,(u,v)));return R,None
  # Integer-gap (or no subunit gaps) simple +/-1 ghost(s).
  if H in ((1,1),(1,-1),(1,0,-1)) or sum(H)==0:
   by_gap=defaultdict(list)
   for (j,a),c in P.items():
    g=add(a,mul(j,B));by_gap[val(g,mu)].append((j,g,c))
   low=[];ok=True
   for e,gg in by_gap.items():
    if not 0<e<1:continue
    C=[0]*(1+max(j for j,g,c in gg))
    for j,g,c in gg:C[j]+=c
    while len(C)>1 and not C[-1]:C.pop()
    D=div_poly(C,H)
    if D is None:ok=False;break
    low.append((gg,D))
   if ok:
    xi=-1 if H in ((1,1),(1,0,-1)) else 1
    D,nz=root_eval(P,B,xi,mu)
    if nz:
     face_constraints(P,R,B)
     for e,gg in by_gap.items():
      if e>=1:
       for j,g,c in gg:R.require('>=',sub(g,ONE))
     for gg,D in low:
      a=gg[0][1]
      R.require('>',a);R.require('>',sub(ONE,a))
      for j,g,c in gg:R.eq(a,g)
     z=certify_eval(P,R,B,xi,False)
     R.steps.append(('simple_ghost' if H in ((1,1),(1,-1),(1,0,-1)) else 'root_one',B,H,xi,z[2],z[1]));return R,None
  return None,('unclassified',mu,b,H,[(e,sum(c for a,c in g)) for e,g in root_eval(P,B,1,mu)[1]][:4],[(e,sum(c for a,c in g)) for e,g in root_eval(P,B,-1,mu)[1]][:4],R.steps)
 return None,('too many divisions',mu)

def domain(case):
 base=' '.join('(declare-const m%d Int)'%i for i in range(1,7))+'\n'
 base+='(assert (and '+' '.join('(>= m%d 0)'%i for i in range(1,7))+'))\n'
 # Mask order: 1,2,3,4,5,6. Singleton vertices 1,2,4.
 if case==1:base+='(assert (and (= m1 0) (>= m2 1) (>= m4 m2)))\n'
 else:base+='(assert (and (>= m1 1) (= m2 0) (= m4 0) (<= m3 m5)))\n'
 # at least two incomparable row-pairs.
 p12='(and (or (> m1 0) (> m5 0)) (or (> m2 0) (> m6 0)))'
 p14='(and (or (> m1 0) (> m3 0)) (or (> m4 0) (> m6 0)))'
 p24='(and (or (> m2 0) (> m3 0)) (or (> m4 0) (> m5 0)))'
 base+='(assert (or (and %s %s) (and %s %s) (and %s %s)))\n'%(p12,p14,p12,p24,p14,p24)
 return base

def model(s):
 d={int(i):int(v) for i,v in re.findall(r'm([1-6]) -> (-?\d+)',s.model())}
 assert len(d)==6,(d,s.model())
 return tuple(d[i] for i in range(1,7))

def encode(x):
 if isinstance(x,F):return [x.numerator,x.denominator]
 raise TypeError(type(x))

def solve(case,limit=10000,out='regions52'):
 from z3lite import Solver
 s=Solver();base=domain(case);s.add(base);count=0;types=Counter();start=time.time();fn=f'{out}-{case}.jsonl';sf=f'{out}-{case}.smt2'
 import os
 resume=os.path.exists(fn) and os.path.exists(sf) and '--resume' in sys.argv
 if resume:
  prior=open(sf).read();assert '(check-sat)' not in prior
  # Rebuild solver with previous region exclusions.
  s=Solver();s.add(prior)
  for line in open(fn):
   row=json.loads(line);count+=1;types[row['steps'][-1][0],tuple(row['steps'][-1][2])]+=1
  print('RESUME',case,count,flush=True)
 with open(fn,'a' if resume else 'w') as f,open(sf,'a' if resume else 'w') as ss:
  if not resume:ss.write(base)
  while count<limit:
   v=s.check()
   if v==-1:
    print('UNSAT COVERED',case,count,types,'sec',time.time()-start,flush=True);ss.write('(check-sat)\n');return True
   if v!=1:print('UNKNOWN',case,count);return False
   mu=model(s);R,err=analyze(mu)
   if err:print('FAIL',case,err,flush=True);return False
   R.compress();a='(assert (not '+R.expr()+'))\n';s.add(a);ss.write(a);ss.flush()
   f.write(json.dumps({'sample':mu,'constraints':sorted(R.c),'steps':R.steps},default=encode)+'\n');f.flush();count+=1
   types[R.steps[-1][0],R.steps[-1][2]]+=1
   if count%100==0:print('progress',case,count,'sec',round(time.time()-start,1),'sample',mu,flush=True)
 print('LIMIT',case,count,types,'sec',time.time()-start,flush=True);return False
def replay(case):
 from pathlib import Path
 path=Path(__file__).parent
 samples=[tuple(map(int,l.split())) for l in (path/f'samples{case}.txt').read_text().splitlines() if l.strip()]
 rows=[]
 for m in samples:
  mu=(0,*m) if case==1 else (m[0],0,m[1],0,m[2],m[3])
  R,err=analyze(mu);assert not err,err
  R.compress();rows.append({'sample':mu,'constraints':sorted(R.c),'steps':R.steps})
 with (path/f'regions52-{case}.jsonl').open('w') as f:
  for row in rows:f.write(json.dumps(row,default=encode)+'\n')
 print('REPLAYED',case,len(rows))
if __name__=='__main__':
 if len(sys.argv)==1:
  for case in (1,2):replay(case)
 else:solve(int(sys.argv[1]),int(sys.argv[2]) if len(sys.argv)>2 else 10000)
