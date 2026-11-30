"""Exact parametric certificate for seventh greedy B_h digits (h=300n+r).
Run with Python 3 (no -O), libz3.so.4, and the sixth-term certificate in this directory.
The accompanying JSON supplies candidate digits and sufficient witness families.
Z3 supplies rational proof objects; an independent exact checker verifies them.
"""
from fractions import Fraction as F
from importlib import import_module
from pathlib import Path
from math import gcd
import json,sys,ctypes as ct

C=import_module('sixth-term-certificate-agent25')
C.D=6;C.Z=(0,)*7;C.feasible.cache_clear()
NAMES='nabcde'
Proof=C.Proof;clause=C.clause;neg=C.neg;infeasible=C.infeasible
class Checker(C.Checker):
 def __init__(self,assertions):
  self.env={'true':True,'false':False,**{v:('lin',tuple(int(i==j) for i in range(7))) for j,v in enumerate(NAMES)}}
  self.assertions=frozenset(assertions)
 def val(self,x):
  if isinstance(x,str) and x not in self.env:return ('lin',(0,)*6+(F(x),))
  if isinstance(x,list) and x[0]=='unit-resolution':
   a=[self.val(v) for v in x[1:]];ps=a[:-1];c=a[-1];C.stats['unit-resolution']+=1
   assert all(isinstance(p,Proof) for p in ps)
   left=set(clause(ps[0].conclusion))
   for p in ps[1:]:
    unit=p.conclusion;assert len(clause(unit))==1;left.discard(neg(unit))
   if not left<=clause(c):
    assert all(infeasible([u,*[p.conclusion for p in ps[1:]],*[neg(v) for v in clause(c)]]) for u in clause(ps[0].conclusion))
   return Proof(c,frozenset().union(*(p.hypotheses for p in ps)))
  return super().val(x)

ZERO=(0,0)
def add(*v):return (sum(x[0] for x in v),sum(x[1] for x in v))
def mul(k,v):return (k*v[0],k*v[1])
def sub(x,y):return add(x,mul(-1,y))
def const(k):return (0,k)
def value(v,n):return v[0]*n+v[1]
def param(r):
 _,p,g6=C.affine(r%30);b=r//30
 return (300,r),[tuple((10*a,a*b+c) for a,c in row[::-1]) for row in [*p,g6]]
def interval(qs,n0,hi=None):
 lo=n0
 for a,b in qs: # a*n+b<=0, n integer
  if a==0:
   if b>0:return None
  elif a>0:hi=(-b)//a if hi is None else min(hi,(-b)//a)
  else:lo=max(lo,-((-b)//(-a)))
  if hi is not None and hi<lo:return None
 return lo,hi

def upper(r,d,n0):
 h,c=param(r);B=(64,32,16,8,4)
 # q<=2 from 3*d6>h, weight ratios >=h/3 from diagonal digits.
 assert interval([sub(mul(3,d[-1]),h)],n0) is None
 for row in c:assert interval([add(sub(mul(3,row[-1]),h),const(1))],n0) is None
 # Canonicality: each lower prefix is lexicographically strictly less than
 # the corresponding descending carry row. All digits nonnegative.
 for j,row in enumerate(c,1):
  eq=[]
  for i in range(j-1,-1,-1):
   dif=sub(d[i],row[i]);assert interval(eq+[add(mul(-1,dif),const(1))],n0) is None
   eq += [dif,mul(-1,dif)]
  assert interval(eq,n0) is None
 assert all(interval([add(v,const(1))],n0) is None for v in d)
 assert interval([sub(d[-1],const(1))],n0) is None
 count=0
 for q in (1,2):
  def rec(j,s,es,lim):
   nonlocal count
   if j<0:
    e=add(mul(q,d[0]),*(mul(-z,c[l][0]) for l,z in enumerate(s)))
    all_e=(e,)+es;count+=1
    pqs=[]
    for mask in range(1,64):
     v=add(*(all_e[i] for i in range(6) if mask>>i&1));pqs+=[sub(v,h),sub(mul(-1,v),sub(h,const(q)))]
    assert interval(pqs,*lim) is None,('collision',r,q,s)
    return
   for z in range(-B[j],B[j]+1):
    ee=add(mul(q,d[j+1]),const(z),*(mul(-a,c[l][j+1]) for l,a in zip(range(j+1,5),s)))
    new=(ee,)+es;cond=[]
    for mask in range(1,1<<len(new)):
     v=add(*(a for i,a in enumerate(new) if mask>>i&1));cond+=[sub(v,h),sub(mul(-1,v),sub(h,const(q)))]
    test=interval(cond,*lim)
    if test is None:continue
    # e_j lacks only the unit s_{j-1}; its magnitude bound gives necessary inequalities.
    p=add(mul(q,d[j]),*(mul(-a,c[l][j]) for l,a in zip(range(j,5),(z,)+s)))
    w=B[j-1] if j else 0
    test=interval([sub(add(p,const(-w)),h),sub(add(mul(-1,p),const(-w)),sub(h,const(q)))],*test)
    if test is not None:rec(j-1,(z,)+s,new,test)
  rec(4,(),(),(n0,None))
 return count

Z=(0,)*7
V=[tuple(int(i==j) for i in range(7)) for j in range(6)]
def av(v):return (v[0],0,0,0,0,0,v[1])
def plus(*v):return tuple(map(sum,zip(*v))) if v else Z
def scale(k,v):return tuple(k*x for x in v)
def minus(x,y):return plus(x,scale(-1,y))
def normalize(v):
 # Equivalent on integers: a*x+b<=0, g=gcd(a), divide a by g and use ceil(b/g).
 g=gcd(*v[:-1])
 if g>1:v=tuple(a//g for a in v[:-1])+(-((-v[-1])//g),)
 return C.norm(v)
def smt(v):
 terms=[]
 for x,a in zip(NAMES,v[:-1]):
  if a==1:terms.append(x)
  elif a==-1:terms.append(f'(- {x})')
  elif a:terms.append(f'(* {a} {x})')
 t='0' if not terms else terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
 return f'(<= {t} {-v[-1]})'
def lower_cnf(r,d,n0,branch,ws,canonical=False):
 h,c=param(r);bounds=[row[-1] for row in c]
 if branch==5:top=sub(d[-1],const(1));j=5
 else:top=d[-1];j=branch+1
 hi=[bounds[i] if branch==5 or i<j-1 else sub(d[i],const(1)) if i==j-1 else d[i] for i in range(5)]
 lo=[ZERO if i<j else d[i] for i in range(5)]
 x=[V[i+1] if i<j else av(d[i]) for i in range(5)]
 base=[minus(av(const(n0)),V[0])]
 for i in range(j):base += [minus(av(lo[i]),x[i]),minus(x[i],av(hi[i]))]
 cs=[(v,) for v in base]
 if canonical:
  for length,row in enumerate(c,1):
   for k in range(length-1,-1,-1):
    z=[plus(minus(x[i],av(row[i])),av(const(1))) for i in range(k+1,length)]
    z.append(plus(minus(x[k],av(row[k])),av(const(int(k==0)))))
    cs.append(tuple(normalize(v) for v in z))
 for q,s in ws:
  assert q in (1,2) and len(s)==5 and s[-1]>=-q
  e=[plus(scale(q,x[i]),av(add(const(s[i-1] if i else 0),*(mul(-s[l],c[l][i]) for l in range(i,5))))) for i in range(5)]
  e6=av(add(mul(q,top),const(s[-1])))
  pos=minus(av(h),e6);negcap=av(sub(h,const(q)))
  assert interval([add(add(mul(q,top),const(s[-1])),const(1))],n0) is None
  bad=[]
  for mask in range(32):
   p=plus(*(v for i,v in enumerate(e) if mask>>i&1))
   bad.append(plus(pos,scale(-1,p),av(const(1))))
   if mask:bad.append(plus(negcap,p,av(const(1))))
  cc=[];sat=False
  for v in bad:
   p=(v[0],v[-1]);mn=add(p,*(mul(a,lo[i] if a>=0 else hi[i]) for i,a in enumerate(v[1:-1])));mx=add(p,*(mul(a,hi[i] if a>=0 else lo[i]) for i,a in enumerate(v[1:-1])))
   # These implications hold over the whole real ray n>=n0.
   if mx[0]<=0 and value(mx,n0)<=0:sat=True;break
   if mn[0]>=0 and value(mn,n0)>0:continue
   cc.append(normalize(v))
  if not sat:cs.append(tuple(dict.fromkeys(cc)))
 return cs

_CB=ct.CFUNCTYPE(None,ct.c_void_p,ct.c_int)
C.z.Z3_set_error_handler.argtypes=[ct.c_void_p,_CB]
def run_smt(q):
 cfg=C.z.Z3_mk_config();ctx=C.z.Z3_mk_context(cfg);C.z.Z3_del_config(cfg)
 cb=_CB(lambda ctx,n:None);C.z.Z3_set_error_handler(ctx,cb)
 try:return C.z.Z3_eval_smtlib2_string(ctx,q.encode()).decode()
 finally:C.z.Z3_del_context(ctx)
def lower(r,d,n0,branch,ws,canonical=False):
 cs=lower_cnf(r,d,n0,branch,ws,canonical)
 p=['(set-option :timeout 180000)','(set-option :produce-proofs true)','(set-logic QF_LRA)']+['(declare-const '+x+' Real)' for x in NAMES]
 for c in cs:
  a=[smt(v) for v in c];p.append('(assert '+('false' if not a else a[0] if len(a)==1 else '(or '+' '.join(a)+')')+')')
 s=run_smt('\n'.join(p+['(check-sat)','(get-proof)']))
 assert s.startswith('unsat'),(r,branch,s[:300])
 C.stats.clear();assert Checker([C.disj(*(C.lit(v) for v in c)) for c in cs]).check(s)
 C.feasible.cache_clear()
 return [C.stats[x] for x in ('th-lemma','unit-resolution','lemma')]

SLOPES=((106,116,22,152,66,112),(0,5,105,175,80,115),(116,22,106,152,66,112),(26,116,22,152,66,112),(26,116,106,152,66,112))
ALPHABET='0123456789abcdefghijklmnopqrstuvwxyz'
def decode(s):
 assert len(s)%6==0
 return [(int(s[i]),tuple(ALPHABET.index(x)-16 for x in s[i+1:i+6])) for i in range(0,len(s),6)]
def load_data():
 import base64,zlib,hashlib
 full=Path(__file__).with_name('seventh-term-affine-digit-full-agent25.b64')
 if full.exists():
  raw=zlib.decompress(base64.b64decode(full.read_text()))
  assert hashlib.sha256(raw).hexdigest()=='4167ab2c70c4e42ce6357ba2d2b5092515b49e696119a2a581b319157ae5cecb'
  data=json.loads(raw)
  assert len(data['rows'])==300 and [row[0] for row in data['rows']]==list(range(300))
  assert len(data['sets'])==45 and data['n0']==10
  assert [row[0] for row in data['rows'] if row[3]]==[15,35,45,51,75,95,105,111,135,155,165,171,195,215,225,231,255,275,285,291]
  assert all(row[3] in (0,2) for row in data['rows'])
 else:
  data=json.loads(Path(__file__).with_name('seventh-term-affine-digit-data-agent25.json').read_text())
 return data

def polyadd(p,q):
 return [sum((p[i] if i<len(p) else 0,q[i] if i<len(q) else 0)) for i in range(max(len(p),len(q)))]
def polymul(p,q):
 out=[0]*(len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):out[i+j]+=a*b
 return out
def substitute(p,a,b):
 out=[0]
 for x in p[::-1]:out=polyadd(polymul(out,[b,a]),[x])
 return out
def consequences(data):
 G={};neg=[0]*7;negative=0
 for r,ints,*_ in data['rows']:
  _,c=param(r);w=[[1]]
  d=tuple(zip(SLOPES[C.B[r%30][0]],ints))
  for row in [*c,d]:
   p=[0]
   for (a,b),v in zip(row,w):p=polyadd(p,polymul([b,a],v))
   w.append(p)
  G[r]=w[-1]
  p=substitute(G[r],F(1,300),F(-r,300))[:7]
  assert len(p)==7 and p[6]==(F(46,675) if r%30 in (1,5,11,15,21) else F(224,3375))
  negative+=any(x<0 for x in p)
  for j,x in enumerate(p):neg[j]+=x<0
 assert sorted(G)==list(range(300))
 down=0
 for r in G:
  sigma=-1 if r%30 in (1,5,11,15,21) else 1
  other=G[(r+1)%300] if r<299 else substitute(G[0],1,1)
  diff=polyadd(other,[-x for x in G[r]])
  coeff=[sigma*x for x in substitute(diff,1,10)]
  assert coeff[0]>0 and all(x>=0 for x in coeff),(r,coeff)
  down+=sigma<0
 assert down==50 and negative==240 and neg==[150,177,211,216,115,0,0]
 print('PASS 300 adjacent signs, 240 negative-coefficient constituents, counts',neg[::-1])

def main():
 data=load_data();n0=data['n0']
 if sys.argv[1:]==['--table']:
  import csv
  w=csv.writer(sys.stdout);w.writerow(['r','type','b1','b2','b3','b4','b5','b6'])
  for r,ints,*_ in data['rows']:w.writerow([r,C.B[r%30][0],*ints])
  return
 if sys.argv[1:]==['--consequences']:
  consequences(data);return
 want=set(map(int,sys.argv[1:])) if len(sys.argv)>1 else {row[0] for row in data['rows']}
 done=set()
 for r,intercepts,ids,*more in data['rows']:
  if r not in want:continue
  mask=more[0] if more else 0
  assert 0<=r<300 and r not in done and len(intercepts)==6 and len(ids)==6 and 0<=mask<64
  d=tuple(zip(SLOPES[C.B[r%30][0]],intercepts));u=upper(r,d,n0)
  stats=[lower(r,d,n0,b,decode(data['sets'][ids[b]]),canonical=bool(mask&(1<<b))) for b in range(5,-1,-1)]
  print('PASS',r,'upper survivors',u,'lower stats',stats,flush=True);done.add(r)
 assert done==want
 if len(done)==300:consequences(data)
if __name__=='__main__':main()
