"""Exact adaptive rank-tail certificate. Floats propose duals and pressure only."""
from itertools import product,combinations
from functools import lru_cache
from collections import defaultdict, Counter
from math import comb
from fractions import Fraction
from time import time
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
from roots import roots
from fastphase import phase_ok, input_functional
import json,sys,subprocess
from pathlib import Path
M=2; J=4; S=3; RS=2; SCALE=10**8; D=10**18
XS=[Fraction(i,1000) for i in range(450,851,20)]+[Fraction(2,3),Fraction(2,5),Fraction(9,10)]
FINE=[Fraction(i,1000) for i in range(500,801,5)]
def decode(n):return bin(n)[3:].translate(str.maketrans('01','ab'))
def enc(s):return int('1'+s.translate(str.maketrans('ab','01')),2)
@lru_cache(None)
def info(w):return w.count('a'),w.count('b'),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b'))
def g(j,s):return 0 if s<0 else (3**s if not j else sum(comb(k+j-1,j-1)*3**(s-k) for k in range(s+1)))
@lru_cache(None)
def cost(w):
 a,b,_,_=info(w); k=S-b
 return g(J-a,k) if a<J else 2**(a-J)*g(0,k-a+J)
@lru_cache(120000)
def _sp(C):
 seen=set();todo=[]
 for w,v in combinations(C,2):
  if w.startswith(v):todo.append(w[len(v):])
  if v.startswith(w):todo.append(v[len(w):])
 while todo:
  w=todo.pop()
  if not w:return False
  if w in seen:continue
  seen.add(w)
  for v in C:
   if w.startswith(v):todo.append(w[len(v):])
   if v.startswith(w):todo.append(v[len(w):])
 return True
def sp(C):return _sp(tuple(sorted(C)))
def sparse(C):return all(n<=1 for n in Counter(info(w)[:2] for w in C if 1<=info(w)[0]<=RS).values())
def clean(base,V):
 types={info(v)[:2] for v in base if 1<=info(v)[0]<=RS}
 return [w for w in V if w not in base and info(w)[:2] not in types and sp(base+[w])]
def candidates(base):
 return clean(base,[w for l in range(3,J+S+1) for seq in product('ab',repeat=l) if (w:=''.join(seq)) not in base and 1<=info(w)[0]<=5 and 2<=info(w)[1]<=S and cost(w)>0])

def trimmed_lists(base,V,I,T,orientation,kmax=1):
 if orientation=='column':base=[w[::-1] for w in base];V=[w[::-1] for w in V]
 words=[(w,*info(w),0) for w in base if 'a' in w]+[(w,*info(w),1<<k) for k,w in enumerate(V)]
 bykey=defaultdict(Counter)
 def visit(v,a,b,l,r,mask):
  key=(v,l);bykey[key][mask]+=1
  if a>=I:return
  for w,aa,bb,ll,rr,vm in words:
   if a+aa>I:continue
   nmask=mask|vm
   if nmask.bit_count()>kmax:continue
   bb0=bb-ll-rr;ng=r+ll
   if b+bb0+ng>T:continue
   for t in range(ng,T-b-bb0+1,M):visit(v+'b'*t+w.strip('b'),a+aa,b+t+bb0,l,rr,nmask)
 for w,a,b,l,r,vm in words:
  if a<=I and b-l-r<=T:visit(w.strip('b'),a,b-l-r,l%M,r,vm)
 return bykey

def automaton(D):
 root={}
 for w in D:
  t=root
  for a in w:t=t.setdefault(a,{})
  t['!']=True
 table=[];dic={}
 def sig(t):
  key=tuple(sig(t[a]) if a in t else -1 for a in 'ab')+(int('!' in t),)
  if key not in dic:dic[key]=len(table);table.append(key)
  return dic[key]
 start=sig(root)
 @lru_cache(None)
 def move(state,letter):
  out=set()
  for v in state:
   u=table[v][letter]
   if u<0:continue
   if table[u][2]:out.add(start)
   if table[u][0]>=0 or table[u][1]>=0:out.add(u)
  return tuple(sorted(out))
 states=[(start,)];idx={states[0]:0};edges=[]
 for st in states:
  ed=[];r=st
  for k in range(12):
   v=move(r,1)
   if v:
    if v not in idx:idx[v]=len(states);states.append(v)
    ed.append((k,idx[v]))
   r=move(r,0)
   if not r:break
  else:raise ValueError('unexpected a-run')
  edges.append(ed)
 return edges

def prices(base,V,xs):
 edges=automaton(base+V);n=len(edges)
 rr=[];cc=[];kk=[]
 for i,ed in enumerate(edges):
  for k,j in ed:rr.append(i);cc.append(j);kk.append(k)
 kk=np.array(kk)
 out=[]
 for x in xs:
  Mx=csr_matrix((float(x)**kk,(rr,cc)),shape=(n,n));q=np.ones(n)
  for t in range(90):
   r=Mx@q;q=np.maximum(r/max(r),1e-10)
  q=[max(1,round(z*10**10)) for z in q]
  assert all(k<=10 for ed in edges for k,j in ed)
  a,b=x.numerator,x.denominator
  r=[sum(a**k*b**(10-k)*q[j] for k,j in ed) for ed in edges]
  yi=min((SCALE*b**10*q[i]//v for i,v in enumerate(r) if v),default=SCALE)
  yi=min(yi,SCALE);assert yi>0
  y=Fraction(yi,SCALE)
  coeff=lambda w:x**info(w)[0]*y**info(w)[1]
  rhs=(SCALE*(1-sum(coeff(w) for w in base)))//1
  row=[int(SCALE*coeff(w)) for w in V]
  assert all(yi*v<=SCALE*b**10*q[i] for i,v in enumerate(r))
  out.append((row,rhs))
 return out

class Rows:
 def __init__(self,N):self.N=N;self.rows=[];self.rhs=[];self.keys=set()
 def add(self,row,b):
  row=tuple(row);b=int(b)
  if b<0:raise ValueError('impossible row')
  if sum(max(0,a) for a in row)<=b:return False
  key=(row,b)
  if key in self.keys:return False
  self.keys.add(key);self.rows.append(row);self.rhs.append(b);return True
 def unit(self,ii,b=1):
  row=[0]*self.N
  for i in ii:row[i]=1
  return self.add(row,b)
 def dual(self,V):
  scales=[max(1,max(map(abs,row)),b) for row,b in zip(self.rows,self.rhs)]
  A=csr_matrix(np.array(self.rows,dtype=float)/np.array(scales)[:,None])
  b=np.array(self.rhs,dtype=float)/np.array(scales)
  c=[cost(w) for w in V]
  lp=linprog(-np.array(c,dtype=float),A_ub=A,b_ub=b,bounds=(0,1),method='highs')
  if not lp.success:raise RuntimeError(lp.message)
  lam=[max(0,round(-v*D/s)) for v,s in zip(lp.ineqlin.marginals,scales)]
  red=[D*x for x in c];u=0
  for row,b,l in zip(self.rows,self.rhs,lam):
   if not l:continue
   u+=b*l
   for i,a in enumerate(row):red[i]-=l*a
  return u+sum(max(0,x) for x in red),red,lp.x,lam

def slot_rows(R,base,V,o,I,T,kmax=1):
 bykey=trimmed_lists(base,V,I,T,o,kmax)
 for key,terms in bykey.items():
  row=[0]*len(V)
  for m,c in terms.items():
   if m.bit_count()==1:row[m.bit_length()-1]=c
  R.add(row,1-terms.get(0,0))
 return bykey

def graph(R,base,V,o):
 N=len(V);bad=[0]*N
 for i,j in combinations(range(N),2):
  w,v=V[i],V[j]
  if (1<=info(w)[0]<=RS and info(w)[:2]==info(v)[:2]) or not phase_ok(base+[w,v],M,o):
   bad[i]|=1<<j;bad[j]|=1<<i
 # Every valid nonnegative row gives pair exclusions, including forbidden singles.
 for row,b in zip(R.rows,R.rhs):
  ii=[i for i,a in enumerate(row) if a>0]
  for i,j in combinations(ii,2):
   if row[i]+row[j]>b:bad[i]|=1<<j;bad[j]|=1<<i
 for i in range(N):
  for j in range(i+1,N):
   if (bad[i]>>j)&1:R.unit((i,j))
 return bad

def clique_cuts(R,bad,x):
 N=len(x);order=sorted(range(N),key=lambda i:(-x[i],-bad[i].bit_count(),i));num=0
 # Generate a maximal incompatible set from every positive seed, using only existing exact edges.
 for seed in order:
  if x[seed]<1e-9:continue
  G=[seed];pool=bad[seed]
  for i in order:
   if (pool>>i)&1:
    G.append(i);pool&=bad[i]
  if sum(x[i] for i in G)>1+1e-7:num+=R.unit(G)
 return num

def product_cuts(R,terms_bykey,x,bad):
 N=len(x);num=0
 for terms in terms_bykey.values():
  row=[0]*N;b=1-terms.get(0,0)
  for m,c in terms.items():
   if m.bit_count()==1:row[m.bit_length()-1]+=c
   elif m.bit_count()==2:
    i=(m&-m).bit_length()-1;j=(m^(1<<i)).bit_length()-1
    if (bad[i]>>j)&1:continue
    if x[i]+x[j]>1+1e-8:
     row[i]+=c;row[j]+=c;b+=c
  if sum(a*t for a,t in zip(row,x))>b+1e-7:num+=R.add(row,b)
 return num

def rectangle_cuts(R,terms_bykey,x,bad,V):
 N=len(x);num=0;groups=defaultdict(list)
 for i,w in enumerate(V):
  a,b,_,_=info(w)
  if a<=RS and x[i]>1e-8:groups[a,b].append(i)
 group=list(groups.values())
 for terms in terms_bykey.values():
  pairs={m for m,c in terms.items() if m.bit_count()==2 and c>=1}
  if not pairs:continue
  single=[0]*N;rhs=1-terms.get(0,0)
  for m,c in terms.items():
   if m.bit_count()==1:single[m.bit_length()-1]=c
  rem=rhs+1-sum(a*t for a,t in zip(single,x))
  for GG,HH in combinations(group,2):
   G,H=(GG,HH) if len(GG)<=len(HH) else (HH,GG)
   if len(G)>12:continue
   if sum(x[i] for i in G+H)<=rem+1e-7:continue
   nbr=[sum(1<<j for j in H if ((1<<i)|(1<<j)) in pairs) for i in G]
   best=None;bestval=rem+1e-7
   for mask in range(1,1<<len(G)):
    A=[G[k] for k in range(len(G)) if mask>>k&1];Bmask=(1<<N)-1
    for k,i in enumerate(G):
     if mask>>k&1:Bmask&=nbr[k]
    if not Bmask:continue
    B=[j for j in H if Bmask>>j&1]
    val=sum(x[i] for i in A+B)
    if val>bestval:bestval=val;best=(A,B)
   if best is not None:
    row=single.copy()
    for i in best[0]+best[1]:row[i]+=1
    num+=R.add(row,rhs+1)
 return num

def static_solve(R,base,V,B,o,bad,lam,stats,max_rounds=12):
 N=len(V);K=(N+63)//64
 assert len(lam)==len(R.rows)
 active={i for i,l in enumerate(lam) if l}
 extra=[];seen=set()
 for it in range(max_rounds):
  rows=[(lam[i],R.rhs[i],R.rows[i]) for i in sorted(active)]+[(0,b,row) for b,row in extra]
  # Prove the signed 128-bit and signed 64-bit arithmetic ranges conservatively.
  assert all(0<=b<2**62 and all(a>=0 for a in row) and sum(row)<2**62 for l,b,row in rows)
  assert D*sum(map(cost,V))+sum(l*(b+sum(row)) for l,b,row in rows)<2**125
  p=[f'{N} {len(rows)} {B} 300000 3 {M} {int(o=="column")} {len(base)}',' '.join(base),' '.join(V),' '.join(map(str,map(cost,V)))]
  p += [' '.join(map(str,[l,b,*row])) for l,b,row in rows]
  for i in range(N):
   z=((1<<N)-1) & ~(bad[i]|(1<<i))
   p.append(' '.join(str((z>>(64*k))&((1<<64)-1)) for k in range(K)))
  result=subprocess.run([str(Path(__file__).with_name('static5'))],input='\n'.join(p)+'\n',text=True,capture_output=True,check=True,timeout=20)
  status,n,checks,prunes,k,*W=map(int,result.stdout.split());assert len(W)==k
  stats['staticphasechecks']+=checks;stats['staticphaseprunes']+=prunes
  stats['staticnodes']+=n;stats['staticcalls']+=1
  if status==1:return True
  if status==0:stats['staticcap']+=1;return False
  assert status==-1 and sum(cost(V[i]) for i in W)>B
  assert all(not ((bad[i]>>j)&1) for i,j in combinations(W,2))
  violated=[i for i,(row,b) in enumerate(zip(R.rows,R.rhs)) if sum(row[j] for j in W)>b]
  if violated:
   assert not any(i in active for i in violated)
   active.update(violated);stats['staticrows']+=len(violated);continue
  WW=list(W)
  if sparse(base+[V[i] for i in WW]) and phase_ok(base+[V[i] for i in WW],M,o):
   raise RuntimeError(('COUNTEREXAMPLE',base+[V[i] for i in WW],B,o))
  for j in W:
   test=[i for i in WW if i!=j]
   if not phase_ok(base+[V[i] for i in test],M,o):WW=test
  if phase_ok(base+[V[i] for i in WW],M,o):
   # Sparse violations are already represented in graph. Fail rather than assert a cut.
   raise RuntimeError('invalid phase conflict')
  assert len(WW)>=3
  key=tuple(sorted(WW));assert key not in seen;seen.add(key)
  row=tuple(int(i in WW) for i in range(N));extra.append((len(WW)-1,row));stats['statichyperedges']+=1
 return False

def check(base,V,B,o,stats,depth=0,limit=1000):
 if not sparse(base) or not phase_ok(base,M,o):stats['base_phase_conflict']+=1;return True
 old=len(V);V=[w for w in V if phase_ok(base+[w],M,o)];stats['orientation_removed']+=old-len(V)
 if B<0:raise RuntimeError(('COUNTEREXAMPLE',base,B,o))
 if not V:stats['empty']+=1;return True
 if stats['nodes']>=limit:return False
 stats['nodes']+=1;N=len(V);R=Rows(N)
 try:
  for row,b in prices(base,V,XS):R.add(row,b)
  for a in range(1,RS+1):
   for b in range(1,S+1):R.unit([i for i,w in enumerate(V) if info(w)[:2]==(a,b)],1-sum(info(w)[:2]==(a,b) for w in base))
  terms=slot_rows(R,base,V,o,5,S,1)
  U,red,x,lam=R.dual(V)
  if U<D*(B+1):stats['easy']+=1;return True
  bad=graph(R,base,V,o)
  U,red,x,lam=R.dual(V)
  for _ in range(5):
   n=clique_cuts(R,bad,x);stats['cliquecuts']+=n
   if not n or U<D*(B+1):break
   U,red,x,lam=R.dual(V)
  if U<D*(B+1):stats['graph']+=1;return True
  # Pair-list occupancy: linearize every pair whose LP sum exceeds one.
  terms2=slot_rows(R,base,V,o,5,S,2)
  n=product_cuts(R,terms2,x,bad);stats['productcuts']+=n
  nr=rectangle_cuts(R,terms2,x,bad,V);stats['rectanglecuts']+=nr;n+=nr
  if n:U,red,x,lam=R.dual(V)
  if U<D*(B+1):stats['product']+=1;return True
  if not (any(t>U-D*(B+1) for t in red) or any(-t>U-D*(B+1) for t in red)):
   # Further bounded rank/degree slots and denser pressure grid only where needed.
   slot_rows(R,base,V,o,6,S+1,1)
   for row,b in prices(base,V,FINE):R.add(row,b)
   U,red,x,lam=R.dual(V)
   for _ in range(3):
    n=clique_cuts(R,bad,x)+product_cuts(R,terms2,x,bad)+rectangle_cuts(R,terms2,x,bad,V);stats['latecuts']+=n
    if not n or U<D*(B+1):break
    U,red,x,lam=R.dual(V)
 except ValueError as exc:
  if str(exc)!='impossible row':raise
  stats['fixed_phase_conflict']+=1;return True
 slack=U-D*(B+1)
 if slack<0:stats['dual']+=1;return True
 if depth<=1 and static_solve(R,base,V,B,o,bad,lam,stats):stats['staticclosed']+=1;return True
 yes=[w for w,t in zip(V,red) if t>slack];no=[w for w,t in zip(V,red) if -t>slack]
 if yes or no:
  stats['fixsteps']+=1;stats['yes']+=len(yes);stats['no']+=len(no)
  base=base+yes;B-=sum(cost(w) for w in yes);V=clean(base,[w for w in V if w not in yes and w not in no]);return check(base,V,B,o,stats,depth+1,limit)
 a=min(info(w)[0] for w in V)
 b0=min(info(w)[1] for w in V if info(w)[0]==a)
 G=sorted([w for w in V if info(w)[0]==a and (a>RS or info(w)[1]==b0)],key=lambda w:(-cost(w),-x[V.index(w)],w))
 if a>=3:G=G[:6]
 stats['splits']+=1
 if not check(base,[w for w in V if w not in G],B,o,stats,depth+1,limit):return False
 for i,v in enumerate(G):
  RR=clean(base+[v],[w for w in V if w not in G[:i+1]])
  if not check(base+[v],RR,B-cost(v),o,stats,depth+1,limit):return False
 return True

def run(k,limit):
 _sp.cache_clear();input_functional.cache_clear();base=list(map(decode,roots[k][0]));B=roots[k][1]
 assert B==g(J,S)-1-sum(map(cost,base)),(k,base,B)
 V=candidates(base);out=[]
 for o in ['row','column']:
  if o=='column' and sorted(base)==sorted(w[::-1] for w in base):
   out.append((o,out[0][1],{'reversal':1},0));continue
  stats=Counter();start=time();ok=check(base,V,B,o,stats,limit=limit)
  out.append((o,ok,dict(stats),round(time()-start,3)))
 return {'root':k,'base':roots[k][0],'budget':B,'pool':len(V),'orientations':out}
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--start',type=int,default=0);ap.add_argument('--end',type=int,default=len(roots));ap.add_argument('--limit',type=int,default=1000);ap.add_argument('--stride',type=int,default=1);ap.add_argument('--skip');args=ap.parse_args()
 skip=set(json.load(open(args.skip))) if args.skip else set()
 for k in range(args.start,args.end,args.stride):
  if k not in skip:print(json.dumps(run(k,args.limit)),flush=True)
