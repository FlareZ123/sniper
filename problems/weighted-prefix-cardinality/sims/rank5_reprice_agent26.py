"""Exact closure of the four remaining m=3, j=3, S=4 rank-five roots.
Python 3, numpy, scipy. Floats propose potentials and duals ONLY.
Run OPENBLAS_NUM_THREADS=1 python rank5_reprice_agent26.py.
A failed solver, failed assertion, or search limit is NOT a certificate.
"""
from itertools import product,combinations
from functools import lru_cache
from collections import defaultdict, Counter
from math import comb
from time import time
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix

roots=[[15,65,66,68,72,80,96],[15,18,65,66,68,80,96],[15,65,66,68,80,96],[15,33,65,68,72,80,96]]
budgets=[182,167,194,176]
def decode(n):return bin(n)[3:].translate(str.maketrans('01','ab'))
def enc(s):return int('1'+s.translate(str.maketrans('ab','01')),2)
def info(w):return w.count('a'),w.count('b'),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b'))
def g(j,s):return 0 if s<0 else (3**s if not j else sum(comb(k+j-1,j-1)*3**(s-k) for k in range(s+1)))
def cost(w,j=3,S=4):
 a,b,_,_=info(w); k=S-b
 return g(j-a,k) if a<j else 2**(a-j)*g(0,k-a+j)
@lru_cache(None)
def sp(C):
 C=tuple(C); seen=set(); todo=[]
 for w,v in combinations(C,2):
  if w.startswith(v):todo.append(w[len(v):])
  if v.startswith(w):todo.append(v[len(w):])
 while todo:
  w=todo.pop()
  if w in seen:continue
  if not w:return False
  seen.add(w)
  for v in C:
   if w.startswith(v):todo.append(w[len(v):])
   if v.startswith(w):todo.append(v[len(w):])
 return True

def candidates(base,j=3,S=4,rs=1):
 return [w for l in range(3,6+S) for seq in product('ab',repeat=l) if (w:=''.join(seq)) not in base and 1<=w.count('a')<=5 and 2<=w.count('b')<=S and cost(w,j,S)>0 and (w.count('a')>rs or not any(info(v)[:2]==info(w)[:2] for v in base)) and sp(tuple(base+[w]))]

def prep(k,j=3,S=4,rs=1):
 base=list(map(decode,roots[k])); V=candidates(base,j,S,rs); N=len(V)
 E=[0]*N
 for i,jj in combinations(range(N),2):
  v,w=V[i],V[jj]
  if (v.count('a')>rs or info(v)[:2]!=info(w)[:2]) and sp(tuple(base+[v,w])):
   E[i]|=1<<jj;E[jj]|=1<<i
 return base,V,E


def trimmed_lists(base,V,I,T,orientation='row',kmax=4):
 # normalize marker gaps, list all realizations of bounded core; keep distinct
 # lists with up to kmax distinct nonbase words; use exact phase (first left exterior)
 if orientation=='column':base=[w[::-1] for w in base];V=[w[::-1] for w in V]
 # enumerate complete positive words with their marker exteriors and variable ID
 words=[(w,*info(w),0) for w in base if 'a' in w]+[(w,*info(w),1<<k) for k,w in enumerate(V)]
 bykey=defaultdict(Counter)
 def visit(v,a,b,l,r,mask,seq):
  # v has no leading or trailing b; first phase known. Last run reserved r.
  key=(v,l)
  bykey[key][mask]+=1
  if a>=I:return
  for w,aa,bb,ll,rr,vm in words:
   if a+aa>I:continue
   nmask=mask|vm
   if nmask.bit_count()>kmax:continue
   bb0=bb-ll-rr
   ng=r+ll
   if b+bb0+ng>T:continue
   for t in range(ng,T-b-bb0+1,3):
    visit(v+'b'*t+w.strip('b'),a+aa,b+t+bb0,l,rr,nmask,None)
 for w,a,b,l,r,vm in words:
  if a<=I and b-l-r<=T:
   visit(w.strip('b'),a,b-l-r,l%3,r,vm,None)
 return bykey


from fractions import Fraction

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

def prices(base,V,xs=None,scale=10**8):
 if xs is None:xs=[Fraction(i,20) for i in range(3,19)]+[Fraction(2,3)]
 edges=automaton(base+V);n=len(edges)
 rr=[];cc=[];kk=[]
 for i,ed in enumerate(edges):
  for k,j in ed:rr.append(i);cc.append(j);kk.append(k)
 kk=np.array(kk)
 out=[]
 for x in xs:
  M=csr_matrix((float(x)**kk,(rr,cc)),shape=(n,n));q=np.ones(n)
  for t in range(120):
   r=M@q;q=np.maximum(r/max(r),1e-10)
  q=[max(1,round(z*10**10)) for z in q]
  assert all(k<=10 for ed in edges for k,j in ed)
  a,b=x.numerator,x.denominator
  r=[sum(a**k*b**(10-k)*q[j] for k,j in ed) for ed in edges]
  yi=min((scale*b**10*q[i]//v for i,v in enumerate(r) if v),default=scale)
  yi=min(yi,scale);assert yi>0
  y=Fraction(yi,scale)
  coeff=lambda w:x**info(w)[0]*y**info(w)[1]
  rhs=int(scale*(1-sum(coeff(w) for w in base)))
  row=[int(scale*coeff(w)) for w in V]
  assert all(yi*v<=scale*b**10*q[i] for i,v in enumerate(r))
  out.append((row,rhs,x,y))
 return n,out


SCALE=10**8
D=10**18
XS=[Fraction(i,1000) for i in range(500,801,5)]+[Fraction(2,3)]+[Fraction(2,5),Fraction(9,10)]

def constraints(base,V,orientation,rs=1,I=5,T=4):
 N=len(V); rows=[]; rhs=[]; tags=[]; keys=set()
 def add(row,b,tag):
  row=tuple(row);b=int(b)
  if b<0:raise ValueError(('impossible row',tag,b))
  if sum(row)<=b:return
  key=(row,b)
  if key not in keys:keys.add(key);rows.append(row);rhs.append(b);tags.append(tag)
 def unit(ii,b,tag):
  row=[0]*N
  for i in ii:row[i]=1
  add(row,b,tag)
 _,pp=prices(base,V,XS,SCALE)
 for row,b,x,y in pp:add(row,b,('pressure',x,y))
 for b in range(1,T+1):
  n=sum(info(w)[:2]==(1,b) for w in base)
  unit([i for i,w in enumerate(V) if info(w)[:2]==(1,b)],1-n,('sparse',b))
 # fixed and one-variable normalized lists: exact coefficient counts (including repeats)
 bykey=trimmed_lists(base,V,I,T,orientation,1)
 for key,terms in bykey.items():
  row=[0]*N
  for m,c in terms.items():
   if m:row[m.bit_length()-1]=c
  add(row,1-terms.get(0,0),('slot',key))
 # exact pairwise SP and sparse rank condition; combine to disjoint cliques? pair rows suffice.
 for i,j in combinations(range(N),2):
  w,v=V[i],V[j]
  if (info(w)[0]==1 and info(w)[:2]==info(v)[:2]) or not sp(tuple(base+[w,v])):
   unit((i,j),1,('pair',w,v))
 return rows,rhs,tags

def dual(V,rows,rhs,tags):
 N=len(V);c=[cost(w) for w in V]
 # scale each row for stability; dual rounded to exact nonnegative integers
 scales=[max(1,max(row),b) for row,b in zip(rows,rhs)]
 A=np.array(rows,dtype=float)/np.array(scales)[:,None]
 b=np.array(rhs,dtype=float)/np.array(scales)
 lp=linprog(-np.array(c,dtype=float),A_ub=A,b_ub=b,bounds=(0,1),method='highs')
 if not lp.success:raise RuntimeError(lp.message)
 lam=[max(0,round(-v*D/s)) for v,s in zip(lp.ineqlin.marginals,scales)]
 red=[D*x for x in c];u=0
 for row,b,l in zip(rows,rhs,lam):
  if not l:continue
  u+=b*l
  for i,a in enumerate(row):red[i]-=l*a
 U=u+sum(max(0,x) for x in red)
 return U,red,lam,lp



def clean(base,V):
 return [w for w in V if w not in base and sp(tuple(base+[w])) and (info(w)[0]!=1 or not any(info(v)[:2]==info(w)[:2] for v in base))]

def check(base,V,B,o,stats,depth=0,limit=200):
 if not sp(tuple(base)) or any(n>1 for n in Counter(info(w)[:2] for w in base if info(w)[0]==1).values()):
  stats['base_conflict']+=1;return True
 if not V:
  if B>=0:stats['empty']+=1;return True
  raise RuntimeError(('possible counterexample',base,B,o))
 if stats['nodes']>=limit:return False
 stats['nodes']+=1
 try:rows,rhs,tags=constraints(base,V,o)
 except ValueError as exc:
  if 'impossible row' not in str(exc):raise
  stats['fixed_phase_conflict']+=1;return True
 U,red,lam,lp=dual(V,rows,rhs,tags)
 slack=U-D*(B+1)
 if slack<0:
  stats['dual']+=1
  return True
 yes=[w for w,x in zip(V,red) if x>slack];no=[w for w,x in zip(V,red) if -x>slack]
 if yes or no:
  stats['fixsteps']+=1;stats['yes']+=len(yes);stats['no']+=len(no)
  base=base+yes;B-=sum(cost(w) for w in yes);V=clean(base,[w for w in V if w not in yes and w not in no]);return check(base,V,B,o,stats,depth+1,limit)
 # Branch on lowest rank group, case no element or first selected. If only highs, choose group with larger score/reduced values.
 a=min(info(w)[0] for w in V);G=sorted([w for w in V if info(w)[0]==a],key=lambda w:(-cost(w),w))
 # If all same rank or too large, choose first six candidates in that rank (safe group split).
 if a>=3:G=G[:6]
 stats['splits']+=1
 if depth<=3: print('split',depth,'B',B,'N',len(V),'ub',U/D,'rank',a,'branches',len(G)+1,flush=True)
 if not check(base,[w for w in V if w not in G],B,o,stats,depth+1,limit):return False
 for i,v in enumerate(G):
  R=clean(base+[v],[w for w in V if w not in G[:i+1]])
  if not check(base+[v],R,B-cost(v),o,stats,depth+1,limit):
   print('UNRESOLVED branch',v,base,B,o,flush=True);return False
 return True


if __name__ == "__main__":
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--root',type=int,choices=range(4));ap.add_argument('--orientation',choices=['row','column']);ap.add_argument('--limit',type=int,default=5000)
 args=ap.parse_args()
 for k in range(4) if args.root is None else [args.root]:
  for o in ['row','column'] if args.orientation is None else [args.orientation]:
   base,V,E=prep(k);B=budgets[k];assert B==g(3,4)-1-sum(map(cost,base))
   stats=Counter();start=time();ok=check(base,V,B,o,stats,limit=args.limit)
   print('RESULT',k,o,ok,dict(stats),'secs',time()-start,flush=True)
   assert ok,('UNCLOSED',k,o)
 print('PASS: all requested roots and orientations')
