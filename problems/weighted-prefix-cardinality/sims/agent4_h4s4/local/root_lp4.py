import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
from fractions import Fraction as F
from itertools import combinations,product
from collections import defaultdict,Counter
from functools import lru_cache
from math import comb
from pathlib import Path
import json,sys,time
from global_tail import data,universe,score
from fastphase4 import phase
from gap_kraft import exact_rows
D=10**18;SCALE=10**9;S=4;M=2;J=4
W=universe(J,S)
ROOTS=json.load(open(Path(__file__).with_name('roots_s4.json')))['roots']
def decode(n):return bin(n)[3:].translate(str.maketrans('01','ab'))
def typ(w):return w.count('a'),w.count('b')
def cost(w):return score(w,J,S)
class Rows:
 def __init__(self,N):self.N=N;self.rows=[];self.rhs=[];self.keys=set();self.tags=[]
 def add(self,r,b,tag=''):
  r=tuple(int(a) for a in r);b=int(b)
  assert all(a>=0 for a in r) and b>=0
  if sum(r)<=b or (r,b) in self.keys:return False
  self.keys.add((r,b));self.rows.append(r);self.rhs.append(b);self.tags.append(tag);return True
 def unit(self,L,b=1,tag=''):
  r=[0]*self.N
  for i in L:r[i]=1
  return self.add(r,b,tag)
 def dual(self,V):
  scales=[max(1,max(row),b) for row,b in zip(self.rows,self.rhs)]
  A=csr_matrix(np.array(self.rows,dtype=float)/np.array(scales)[:,None]);b=np.array(self.rhs)/scales
  c=[cost(w) for w in V];lp=linprog(-np.array(c,dtype=float),A_ub=A,b_ub=b,bounds=(0,1),method='highs')
  if not lp.success:raise RuntimeError(lp.message)
  lam=[max(0,round(-v*D/s)) for v,s in zip(lp.ineqlin.marginals,scales)]
  red=[D*x for x in c];u=0
  for row,b,l in zip(self.rows,self.rhs,lam):
   if not l:continue
   u+=b*l
   for i,a in enumerate(row):red[i]-=l*a
  return u+sum(max(0,x) for x in red),red,lp.x,lam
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
 edges=automaton(base+V);n=len(edges);rr=[];cc=[];kk=[]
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
  y=F(yi,SCALE);coeff=lambda w:x**typ(w)[0]*y**typ(w)[1]
  rhs=int(SCALE*(1-sum(coeff(w) for w in base)))
  row=[int(SCALE*coeff(w)) for w in V]
  assert all(yi*v<=SCALE*b**10*q[i] for i,v in enumerate(r))
  out.append((row,rhs,('pressure',str(x),str(y),q)))
 return out
def occupancy(base,V,I=5,T=4,kmax=1):
 W=[(w,*data(w),0) for w in base if 'a' in w]+[(w,*data(w),1<<k) for k,w in enumerate(V)]
 bykey=defaultdict(Counter)
 def visit(g,a,b,l,r,mask):
  key=(g,l);bykey[key][mask]+=1
  if a>=I:return
  for w,ll,h,rr,vm in W:
   aa=len(h)+1
   if a+aa>I:continue
   nmask=mask|vm
   if nmask.bit_count()>kmax:continue
   ng=r+ll;bb0=sum(h)
   if b+bb0+ng>T:continue
   for t in range(ng,T-b-bb0+1,M):visit(g+(t,)+h,a+aa,b+t+bb0,l,rr,nmask)
 for w,l,g,r,vm in W:
  if len(g)+1<=I and sum(g)<=T:visit(g,len(g)+1,sum(g),l%M,r,vm)
 return bykey
def cuts(R,V,bad,x,terms=None):
 n=len(V);order=sorted(range(n),key=lambda i:(-x[i],-bad[i].bit_count(),i));num=0
 for seed in order:
  if x[seed]<1e-9:continue
  G=[seed];pool=bad[seed]
  for i in order:
   if pool>>i&1:G.append(i);pool&=bad[i]
  if sum(x[i] for i in G)>1+1e-7:num+=R.unit(G,tag=('clique',G))
 if terms is not None:
  for key,term in terms.items():
   r=[0]*n;b=1-term.get(0,0);chosen=[]
   for m,c in term.items():
    if m.bit_count()==1:r[m.bit_length()-1]+=c
    elif m.bit_count()==2:
     i=(m&-m).bit_length()-1;j=(m^(1<<i)).bit_length()-1
     if bad[i]>>j&1:continue
     if x[i]+x[j]>1+1e-8:r[i]+=c;r[j]+=c;b+=c;chosen.append(hex(m))
   if np.dot(r,x)>b+1e-7:num+=R.add(r,b,('prod',key,chosen))
 return num
def build(root,o,with_gap=True):
 ids,B,_=ROOTS[root];base=list(map(decode,ids));base=[w[::-1] for w in base] if o else base
 if not phase(base):return None
 base_types={typ(w) for w in base if 1<=typ(w)[0]<=2}
 V=[w for w in W if typ(w)[1]>=2 and typ(w) not in base_types and phase(base+[w])];n=len(V)
 R=Rows(n);bad=[0]*n
 for a in (1,2):
  for b in range(2,5):R.unit([i for i,w in enumerate(V) if typ(w)==(a,b)],1,('type',a,b))
 for r,b,tag in prices(base,V,[F(i,1000) for i in range(450,851,20)]+[F(2,3),F(2,5),F(9,10)]):R.add(r,b,tag)
 for k,t in occupancy(base,V).items():
  r=[0]*n
  for m,c in t.items():
   if m.bit_count()==1:r[m.bit_length()-1]=c
  R.add(r,1-t.get(0,0),('slot',k))
 for i,j in combinations(range(n),2):
  if (typ(V[i])[0]<=2 and typ(V[i])==typ(V[j])) or not phase(base+[V[i],V[j]]):bad[i]|=1<<j;bad[j]|=1<<i;R.unit([i,j],tag=('pair',i,j))
 for r,b in zip(R.rows,R.rhs):
  ii=[i for i,a in enumerate(r) if a>0]
  for i,j in combinations(ii,2):
   if r[i]+r[j]>b:bad[i]|=1<<j;bad[j]|=1<<i
 if with_gap:
  F0=[w for w in base if 'a' in w]
  for t in (0,1,3,6,9):
   for e in range(2,19,2):
    for r,b in exact_rows(V,F(e,20),F(t,20),F0,scale=SCALE):R.add(r,b,('b-gap',e,t))
 U,red,x,lam=R.dual(V);terms=None
 for k in range(5):
  if U<D*(B+1):break
  if k==2:terms=occupancy(base,V,kmax=2)
  nc=cuts(R,V,bad,x,terms)
  if not nc and k>=2:break
  U,red,x,lam=R.dual(V)
 return base,V,R,bad,B,U,red,x,lam
