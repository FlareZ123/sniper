#!/usr/bin/env python3
"""Exact finite-corank chromatic-root certificates, coranks 3 through 7.
Run: python CorankFinite11.py --max-rank 7 [--backend numpy|python]
NumPy only accelerates bounded signed-integer subset transforms; no floats
enter any decision. The pure-Python backend uses balanced-base encoding.
Use --lean-core-dir DIR to emit independent Lean rank-3/4 core checks
from the adjacent CorankCoreCheck11.lean template. See manuscript.
"""
from itertools import combinations
from collections import defaultdict, Counter
from functools import lru_cache, reduce
from fractions import Fraction as F
from math import comb, gcd
from pathlib import Path
import argparse, time

def canon(v,es):
 a=[[0]*v for _ in range(v)]
 for i,j in es:a[i][j]+=1;a[j][i]+=1
 def refine(cells):
  while True:
   nxt=[]
   for cl in cells:
    d=defaultdict(list)
    for i in cl:
     # counts of each multiplicity from i into each current cell
     sig=tuple(tuple(sorted(a[i][j] for j in c)) for c in cells)
     d[sig].append(i)
    nxt.extend(tuple(d[s]) for s in sorted(d))
   nxt=tuple(nxt)
   if len(nxt)==len(cells):return nxt
   cells=nxt
 def rec(cells):
  cells=refine(cells)
  if len(cells)==v:
   p=[c[0] for c in cells];return tuple(a[p[i]][p[j]] for i in range(v) for j in range(i+1,v))
  idx=min((i for i in range(len(cells)) if len(cells[i])>1),key=lambda i:(len(cells[i]),i));c=cells[idx]
  return min(rec(cells[:idx]+((j,),tuple(i for i in c if i!=j))+cells[idx+1:]) for j in c)
 d=defaultdict(list)
 for i in range(v):d[sum(a[i])].append(i)
 return rec(tuple(tuple(d[s]) for s in sorted(d)))

def decode(v,a):return [e for e,x in zip(combinations(range(v),2),a) for _ in range(x)]

def expand(v,a):
 es=decode(v,a);m=len(es)
 # add between vertices
 for x,y in combinations(range(v),2):yield v,es+[(x,y)]
 # choose unique parallel-edge representatives
 inds=[i for i,e in enumerate(es) if not i or e!=es[i-1]]
 # one existing endpoint and one new endpoint inside edge
 for i in inds:
  x,y=es[i];base=es[:i]+es[i+1:]+[(x,v),(v,y)]
  for z in range(v):yield v+1,base+[(v,z)]
 # two new endpoints on same edge
 for i in inds:
  x,y=es[i];yield v+2,es[:i]+es[i+1:]+[(x,v),(v,v+1),(v+1,y),(v,v+1)]
 # two new endpoints on distinct edges (can be parallel copies)
 for i,j in combinations(range(m),2):
  if i not in inds or (j not in inds and es[i]!=es[j]) or (es[i]==es[j] and j!=i+1):continue
  x,y=es[i];z,t=es[j]
  yield v+2,[e for q,e in enumerate(es) if q not in (i,j)]+[(x,v),(v,y),(z,v+1),(v+1,t),(v,v+1)]

@lru_cache(None)
def cores(k):
 if k==2:return ((2,(3,)),)
 out=set()
 for v,a in cores(k-1):
  for n,e in expand(v,a):out.add((n,canon(n,e)))
 return tuple(sorted(out))

def basis(v,es):
 adj=[[] for _ in range(v)];c=[];p=list(range(v))
 def find(x):
  while p[x]!=x:x=p[x]
  return x
 def path(x,y,prev=-1):
  if x==y:return 0
  for z,i in adj[x]:
   if z!=prev:
    t=path(z,y,x)
    if t is not None:return t|(1<<i)
  return None
 for i,(x,y) in enumerate(es):
  a,b=find(x),find(y)
  if a==b:c.append(path(x,y)|(1<<i))
  else:p[a]=b;adj[x].append((y,i));adj[y].append((x,i))
 return c

def terms_python(v,es):
 m=len(es);B=basis(v,es);cyc=[0]
 for c in B:cyc += [a^c for a in cyc]
 N=1<<m;cnt=[0]*N;allmask=N-1
 for c in cyc:
  # count cycles contained in each subset; all masks including c
  free=allmask^c;s=free
  while True:
   cnt[c|s]+=1
   if not s:break
   s=(s-1)&free
 shift=m+len(B)+2;base=1<<shift;bm=base-1
 powers=[(base+1)**i for i in range(len(B)+1)]
 p=[powers[c.bit_length()-1] for c in cnt]
 for j in range(m):
  step=1<<j
  for start in range(step,N,2*step):
   for i in range(start,start+step):p[i]-=p[i-step]
 T=[]
 for F,n in enumerate(p):
  if not F or not n:continue
  cc=[]
  for i in range(len(B)+1):
   a=n&bm
   if a>=base//2:a-=base
   cc.append(a);n=(n-a)//base
  assert n==0
  while not cc[-1]:cc.pop()
  T.append((tuple(i for i in range(m) if F>>i&1),tuple(cc)))
 return T

def terms_numpy(v,es):
 import numpy as np
 m=len(es);B=basis(v,es);k=len(B);N=1<<m
 assert m+k+2<63
 cyc=[0]
 for c in B:cyc += [a^c for a in cyc]
 cnt=np.zeros(N,dtype=np.int64);cnt[cyc]=1
 for j in range(m):
  step=1<<j;a=cnt.reshape(-1,2*step);a[:,step:]+=a[:,:step]
 lookup=np.zeros(1<<k|1,dtype=np.int64)
 for i in range(k+1):lookup[1<<i]=i
 binom=np.array([[comb(i,j) if j<=i else 0 for j in range(k+1)] for i in range(k+1)],dtype=np.int64)
 assert np.all(cnt == (1 << lookup[cnt]))
 p=binom[lookup[cnt]]
 for j in range(m):
  step=1<<j;a=p.reshape(-1,2*step,k+1);a[:,step:,:]-=a[:,:step,:]
 T=[]
 for F in np.flatnonzero(np.any(p,axis=1)):
  if not F:continue
  cc=tuple(int(c) for c in p[F]);d=len(cc)
  while not cc[d-1]:d-=1
  T.append((tuple(i for i in range(m) if int(F)>>i&1),cc[:d]))
 return T

def schur_status(p,R): # reciprocal of p; ensure w roots strictly inside R
 d=len(p)-1
 a=[p[i]*R.numerator**(d-i)*R.denominator**i for i in range(d+1)]
 while len(a)>1:
  if abs(a[-1])>=abs(a[0]):return -1 if abs(a[-1])>abs(a[0]) else 0
  a=[a[0]*a[i]-a[-1]*a[-1-i] for i in range(len(a)-1)]
  g=reduce(gcd,a);a=[x//g for x in a]
 return 1 if a[0] else 0


RADII={3:F(39,20),4:F(233,100),5:F(68,25),6:F(307,100),7:F(341,100)}

# Compute a certified positive lower bound for P using a truncated reciprocal.
def inverse_bound(p,r):
 b=[1];d=len(p)-1
 for n in range(1,513):
  b.append(-sum(p[j]*b[n-j] for j in range(1,min(n,d)+1)))
  if n&(n-1):continue
  # residual 1-PB supported in n+1..n+d
  E=sum(abs(sum(p[j]*b[i-j] for j in range(max(0,i-n),min(i,d)+1)))*r**i for i in range(n+1,n+d+1))
  if E<1:
   return (1-E)/sum(abs(c)*r**i for i,c in enumerate(b)),n
 raise ValueError(('inverse bound failure',p,r))

def rounded(x):
 if x<=0:raise ValueError(('not positive',x))
 scale=10**6
 while x*scale<1:scale*=10**6
 return F(int(x*scale),scale)

@lru_cache(None)
def theta_margin(b,r):
 h=b+1
 # 2-terminal parallel graph, all paths length >=2, or one direct edge
 T=terms(2,[(0,1)]*h)
 raw=sum(abs(a)*r**(2*len(f)-j) for f,p in T for j,a in enumerate(p))
 return min(1-raw,(1-r*r)**b)

def tail_poly(T,e,L):
 # polynomial with nonnegative integer coefficients in r
 pp=[0]*(L+max(len(f) for f,p in T))
 for f,p in T:
  if e not in f:continue
  for j,c in enumerate(p):pp[L+len(f)-1-j]+=abs(c)
 return tuple(pp)

def evalp(p,r):
 s=F(0)
 for c in reversed(p):s=s*r+c
 return s

def anchor(k,r,history):
 # margins for any simple graph of corank <= b
 g=[F(1)];audit=[]
 for b in range(1,k):
  th=theta_margin(b,r)
  if b<3:margin=th;other=None
  else:
   d=history[b];rr=1/d['R']
   shrink=1-r/rr
   inverse=min(inverse_bound(p,r)[0] for p in d['exc']) if d['exc'] else F(1)
   long=g[b-1]-d['anchor']/2
   other=min(shrink,inverse,long)
   margin=min(th,other)
  if margin<=0:raise ValueError(('anchor margin nonpositive',k,b,th,other))
  bound=min([g[-1]]+[margin*g[b-i] if i==b else block[i]*g[b-i] for i in range(1,b+1)]) if b>1 else margin
  if b==1:block=[F(1),margin]
  else:block.append(margin)
  g.append(rounded(bound))
  audit.append((b,rounded(th),None if other is None else rounded(other),g[-1]))
 return g[-1],audit


def certify_fast(k,R,anchor,verbose=False):
 r=1/R;N,D=R.numerator,R.denominator
 data={'R':R,'anchor':anchor,'tail':set(),'exc':set(),'stats':[],'certs':[],'bad':[]}
 total=len(cores(k));t0=time.time();print('CORE COUNT',k,total,flush=True)
 for cid,(v,a) in enumerate(cores(k)):
  if v==2:continue
  es=decode(v,a);T=terms(v,es);m=len(es)
  groups=[[i for i,e in enumerate(es) if e==pair] for pair in sorted(set(es))]
  two=sum(1<<i for g in groups for i in g[1:]);M0=2*m
  pw0=[D**i*N**(M0-i) for i in range(M0+1)]
  rawterms=[];W=[0]*m
  for f,p in T:
   mask=sum(1<<i for i in f);d=mask.bit_count()+(mask&two).bit_count()
   val=sum(abs(c)*pw0[d-j] for j,c in enumerate(p))
   rawterms.append((mask,p,val))
   for i in f:W[i]+=val
  if sum(vv for _,_,vv in rawterms)<N**M0:
   data['stats'].append((cid,v,m,0,1,1,0,0,0,0))
   if cid%500==0 or cid==total-1:print('core',cid,'universal prune','elapsed',round(time.time()-t0,2),flush=True)
   continue
  tailbase=[tail_poly(T,e,1) for e in range(m)]
  val=max(evalp(p,r) for p in tailbase);L=1
  while val>=anchor/2:L+=1;val*=r
  L=max(L,2);tails=[(0,)*(L-1)+p for p in tailbase]
  assert all(evalp(p,r)<anchor/2 for p in tails)
  # Tail checks are local; no large data file is required.
  M=m*L;pw=[D**i*N**(M-i) for i in range(M+1)];one=N**M
  # Put groups having greatest raw contribution first; this is only an order.
  groups.sort(key=lambda g:(-sum(W[i] for i in g),g[0]))
  order=[i for g in groups for i in g];group={i:sum(1<<j for j in g) for g in groups for i in g};first={g[0] for g in groups}
  poly={(mask,-j):c for mask,p,_ in rawterms for j,c in enumerate(p) if c}
  visits=0;prune=0;leaves=0;bad=[];exc=set();polys=set();ls=[0]*m
  def bound(p,mask,extra):
   if extra==0:return sum(abs(c)*pw[e+f.bit_count()+(f&two).bit_count()] for (f,e),c in p.items())
   return sum(abs(c)*pw[e+f.bit_count()+(f&two).bit_count()+extra*(f&mask).bit_count()] for (f,e),c in p.items())
  def assign(p,i,x):
   bit=1<<i;sg=(-1)**x;res={}
   for (f,e),c in p.items():
    if f&bit:key=(f^bit,e+x);c*=sg
    else:key=(f,e)
    res[key]=res.get(key,0)+c
   return {f:c for f,c in res.items() if c}
  def rec(ix,p,prev):
   nonlocal visits,prune,leaves
   visits+=1
   if ix==m:
    if bound(p,0,0)<one:prune+=1;return
    leaves+=1
    mx=max(e for (f,e) in p);c=[0]*(mx+1);c[0]=1
    for (f,e),val in p.items():assert f==0 and e>0;c[e]=val
    while len(c)>1 and not c[-1]:c.pop()
    c=tuple(c);polys.add(c);exc.add(c)
    if k==3 and v==4 and all(x==1 for x in ls) and all(x==1 for x in a):return
    if schur_status(c,R)!=1:bad.append((tuple(ls),c))
    return
   i=order[ix];mask=group[i];lo=1 if i in first else max(2,prev)
   for x in range(lo,L):
    # Pre-substitution upper bound with current edge at x and later
    # members of the same group at max(2,x). Monotone in x.
    if i in first:
     # min on first edge is 1, remaining base 2
     bit=1<<i;extra=max(0,x-2);rem=mask^bit
     val=sum(abs(c)*pw[e+f.bit_count()+(f&two).bit_count()+((x-1) if f&bit else 0)+extra*(f&rem).bit_count()] for (f,e),c in p.items())
    else:val=bound(p,mask,x-2)
    if val<one:prune+=1;break
    ls[i]=x;q=assign(p,i,x)
    # all remaining path lengths at minimal legal values for this prefix
    if ix+1==m:nextmask=0;ex=0
    elif order[ix+1] in first:nextmask=0;ex=0
    else:nextmask=mask;ex=max(0,x-2)
    if bound(q,nextmask,ex)<one:prune+=1;continue
    rec(ix+1,q,x)
   ls[i]=0
  rec(0,poly,0)
  stat=(cid,v,m,L,visits,prune,leaves,len(polys),len(exc),len(bad));data['stats'].append(stat);data['exc'].update(exc);data['bad'].extend((v,a,ls,p) for ls,p in bad)
  # don't retain all W_F lists in history; reproducible from core generator
  if verbose or bad or cid%500==0 or cid==total-1:print('core',stat,'elapsed',round(time.time()-t0,2),flush=True)
  if bad:print('BAD',bad[:4],flush=True)
 print('RANK',k,'cores',total,'nodes',sum(s[4] for s in data['stats']),'leaves',sum(s[6] for s in data['stats']),'exc',len(data['exc']),'bad',len(data['bad']),'sec',round(time.time()-t0,2),flush=True)
 return data


def emit_core_lean(k,R,a,out):
 if k not in (3,4):return
 template=Path(__file__).with_name('CorankCoreCheck11.lean').read_text()
 pre=template.rsplit('end CorankFinite11',1)[0]
 r=1/R
 out.mkdir(parents=True,exist_ok=True)
 for cid,(v,ma) in enumerate(cores(k)):
  if v==2:continue
  es=decode(v,ma);T=terms(v,es);L=2
  while max(evalp(tail_poly(T,e,L),r) for e in range(len(es)))>=a/2:L+=1
  el='['+', '.join('(%d,%d)'%x for x in es)+']'
  ts='['+', '.join('⟨%d,%d,%d⟩'%(sum(1<<i for i in f),j,c) for f,p in T for j,c in enumerate(p) if c)+']'
  name=f'core{k}_{cid}';t=f'terms{k}_{cid}';s=pre+f'\ndef {t} : List Term := {ts}\n'
  for start in range(0,1<<len(es),32):
   count=min(32,(1<<len(es))-start);nm=f'{t}_zeta_{start}'
   s+=f'\ntheorem {nm} : termsCheck {v} {k} {el} {t} {start} {count} = true := by decide\n#print axioms {nm}\n'
  s+=f'\ntheorem {name} : checkGiven {v} {k} {R.numerator} {R.denominator} {L} {a.numerator} {a.denominator} {el} {t} = true := by decide\n#print axioms {name}\n\nend CorankFinite11\n'
  (out/f'{k}_{cid}.lean').write_text(s)

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--max-rank',type=int,choices=range(3,8),default=7)
 ap.add_argument('--backend',choices=['numpy','python'],default='numpy');ap.add_argument('--lean-core-dir',type=Path)
 args=ap.parse_args();terms=terms_numpy if args.backend=='numpy' else terms_python
 history={}
 for k in range(3,args.max_rank+1):
  R=RADII[k];h=k+1;p=[comb(h,i)*(-1)**i for i in range(h+1)];p[1]+=1
  assert schur_status(p,R)==-1
  a,audit=anchor(k,1/R,history);print('ANCHOR',k,R,a,audit,flush=True)
  data=certify_fast(k,R,a);data['audit']=audit;history[k]=data
  assert not data['bad'],data['bad']
  if args.lean_core_dir:emit_core_lean(k,R,a,args.lean_core_dir)
  print('EXCEPTIONS',k,sorted(data['exc']),flush=True)
 print('PASS all requested coranks; graph and analytic bridge in manuscript',flush=True)
