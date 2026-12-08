"""Exact rational dual verification; scipy used solely to suggest multipliers."""
from rank5_t1_agent26 import *
from rank5_t2_agent26 import env as _env

def env(j,s,base,opts,x,y):return _env(j,s,base,[(p,1) for p in opts],x,y)
from itertools import combinations
from collections import defaultdict
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import numpy as np
import builtins

class Relaxation:
 def __init__(self,words,score,B):
  self.words=words;self.n=len(words);self.score=score;self.B=B;self.types=[(w.count('a'),w.count('b')) for w in words];self.rows=[];self.rhs=[];self.scales=[];self.tag=[];self.seen=set()
 def add(self,row,rhs,tag):
  row=tuple(row);rhs=int(rhs);assert rhs>=0 and all(a>=0 for a in row)
  if sum(max(0,a) for a in row)<=rhs:return
  if (row,rhs) in self.seen:return
  self.seen.add((row,rhs));self.rows.append(row);self.rhs.append(rhs);self.scales.append(max(max(row),abs(rhs),1));self.tag.append(tag)
 def setbound(self,ids,rhs=1,tag='clique'):
  if len(ids)<=rhs:return
  row=[0]*self.n
  for v in ids:row[v]=1
  self.add(row,rhs,tag)
 def lp(self):
  if not self.rows:
   r=linprog(-np.array(self.score,float),bounds=(0,1),method='highs');return r,F(sum(self.score)),[]
  scale=np.array(self.scales,float);A=csr_matrix(np.array(self.rows,float)/scale[:,None]);b=np.array(self.rhs,float)/scale
  r=linprog(-np.array(self.score,float),A_ub=A,b_ub=b,bounds=(0,1),method='highs')
  if not r.success:return r,None,None
  D=10**18;L=[max(0,int(builtins.round(-v*D/s))) for v,s in zip(r.ineqlin.marginals,self.scales)]
  num=sum(l*b for l,b in zip(L,self.rhs));red=[c*D for c in self.score]
  for l,row in zip(L,self.rows):
   if l:
    for i,c in enumerate(row):red[i]-=l*c
  num+=sum(max(0,t) for t in red)
  return r,F(num,D),L

SPARSE=False
def getgraph(case,pro,excluded=()):
 ids,j,s,B=case;base=list(map(decode,ids));m=-1 if SPARSE else 1
 pro.stdin.write(f'{j} {s} {m} {len(ids)} '+' '.join(map(str,ids))+' '+str(len(excluded))+' '+' '.join(map(str,excluded))+'\n');pro.stdin.flush()
 N,modes=map(int,pro.stdout.readline().split());ws=list(map(decode,map(int,pro.stdout.readline().split())));assert len(ws)==N
 E=[]
 for i in range(N):
  z=sum(int(w)<<(64*k) for k,w in enumerate(pro.stdout.readline().split()));E.append(z)
 partitions=[]
 for _ in range(modes):
  n=int(pro.stdout.readline());partitions.append([tuple(map(int,pro.stdout.readline().split())) for _ in range(n)])
 assert all(sorted(v for c in p for v in c)==list(range(N)) for p in partitions)
 return base,ws,E,partitions

@lru_cache(None)
def pressures(F1):
 rows=automaton(F1);return [(x,certify(rows,x)) for x in [F(2,3)]+[F(i,100) for i in range(34,91,2)]]

def addconstraints(R,base,j,s,E,colors):
 n=R.n;types=R.types
 for color in colors:
  assert all(not(E[u]>>v&1) for u,v in combinations(color,2))
  R.setbound(color)
 cores=defaultdict(list)
 for i,w in enumerate(R.words):cores[w.strip('b')].append(i)
 for core,ids in cores.items():R.setbound(ids,tag='core')
 if SPARSE:
  by=defaultdict(list)
  for v,it in enumerate(types):
   if it[0] in (2,3):by[it].append(v)
  for ids in by.values():R.setbound(ids,tag='sparse_type')
 # exact pressure supersolutions, safely rounded integer masses
 F1=tuple(w for w in base if w.count('b')==1);scale=10**9
 for x,y in pressures(F1):
  budget=1-sum(x**w.count('a')*y**w.count('b') for w in base)
  R.add([int(scale*x**i*y**t) for i,t in types],int(scale*budget),f'p {x} {y}')
 # multi-translation class inequalities (including fixed base).
 fixed=Counter((w.count('a'),w.count('b')) for w in base);ts=sorted(set(types)|set(fixed))
 for a,t in ts:
  for b,u in ts:
   if b<a or u<t or (a,t)==(b,u):continue
   M=(comb(b-a+u-t,b-a)+1)//2
   cap=comb(b+u,b)-M*fixed[a,t]-fixed[b,u]
   R.add([M if it==(a,t) else int(it==(b,u)) for it in types],cap,'translate')
 # exact linear normalized core list constraints
 I=15;T=9;G=[[0]*(T+1) for _ in range(I+1)];G[0][0]=1
 basepos=[(w.count('a'),w.count('b')) for w in base if 'a' in w]
 for i in range(1,I+1):
  for t in range(T+1):G[i][t]=sum(sum(G[i-k][:t-u+1]) for k,u in basepos if k<=i and u<=t)
 W=[[0]*(T+1) for _ in range(I+1)]
 for i in range(I+1):
  for t in range(T+1):W[i][t]=sum(G[k][v]*sum(G[i-k][:t-v+1]) for k in range(i+1) for v in range(t+1))
 for i in range(1,I+1):
  for t in range(2,T+1):
   cap=comb(t+i-1,i-1)-G[i][t];assert cap>=0
   R.add([W[i-k][t-u] if i>=k and t>=u else 0 for k,u in types],cap,f'corelist {i} {t}')

 # Stronger exact normalized trimmed-core linearization.
 trimmed_rows(R,base)

def cut(R,E,frac):
 N=R.n;V=[i for i in range(N) if frac[i]>1e-7];full=sum(1<<i for i in V)
 # weighted greedy independent sets, starting with each likely vertex.
 order=sorted(V,key=lambda v:-frac[v]);before=len(R.rows)
 for mode in range(4):
  if mode==1:order=sorted(V,key=lambda v:-frac[v]/max(1,(E[v]&full).bit_count()))
  if mode==2:order=sorted(V,key=lambda v:-frac[v]*(N-(E[v]&full).bit_count()))
  if mode==3:order=sorted(V,key=lambda v:((E[v]&full).bit_count(),-frac[v]))
  for start in [-1]+order[:min(len(order),70)]:
   sel=[];allow=full
   if start>=0:sel=[start];allow&=~(E[start]|(1<<start))
   for v in order:
    if allow>>v&1:sel.append(v);allow&=~(E[v]|(1<<v))
   if sum(frac[v] for v in sel)>1.00001:
    assert all(not(E[u]>>v&1) for u,v in combinations(sel,2));R.setbound(sel,tag='cut')
 return len(R.rows)-before

def solve(case,pro,rounds=10,detail=False,excluded=()):
 ids,j,s,B=case;base,ws,E,partitions=getgraph(case,pro,excluded);score=[cost(w.count('a'),j,s-w.count('b')) for w in ws];R=Relaxation(ws,score,B)
 if not ws:return True,F(0),0,0,None
 ranked=[]
 for partition in partitions:
  assert all(not(E[u]>>v&1) for color in partition for u,v in combinations(color,2))
  ub=sum(max(score[v] for v in color) for color in partition)
  if ub<=B:return True,F(ub),-1,0,None
  ranked.append((ub,partition))
 ranked.sort(key=lambda t:t[0]);F1=tuple(w for w in base if w.count('b')==1)
 ps=pressures(F1)
 for _,partition in ranked[:3]:
  opts=[list(set(R.types[v] for v in color)) for color in partition]
  for x,y in ps[::4]:
   ub=env(j,s,base,opts,x,y)
   if ub<B+1:return True,ub,-2,0,None
 colors=[c for p in partitions for c in p]
 addconstraints(R,base,j,s,E,colors)
 for round in range(rounds+1):
  r,bound,L=R.lp()
  if bound is not None and bound<B+1:return True,bound,round,len(R.rows),None
  if detail:print(' round',round,'rows',len(R.rows),'lp',r.message if not r.success else -r.fun,'bound',float(bound) if bound is not None else None,flush=True)
  if not r.success:break
  if round==rounds or not cut(R,E,r.x):break
 return False,bound,round,len(R.rows),(R,E,r,L)

def trimmed_rows(R,base,I=15,T=9):
 def zero():return [[0]*(T+1) for _ in range(I+1)]
 def shift(poly,a,b):
  out=zero()
  for i in range(a,I+1):
   for t in range(b,T+1):out[i][t]=poly[i-a][t-b]
  return out
 def add(A,B):return [[a+b for a,b in zip(u,v)] for u,v in zip(A,B)]
 def multiply(A,B):
  C=zero()
  for i in range(I+1):
   for t in range(T+1):
    if A[i][t]:
     for j in range(I-i+1):
      for u in range(T-t+1):
       if B[j][u]:C[i+j][t+u]+=A[i][t]*B[j][u]
  return C
 def info(w):
  a=w.count('a');b=w.count('b');l=len(w)-len(w.lstrip('b'));r=len(w)-len(w.rstrip('b'));return a,b,l,r
 pos=[info(w) for w in base if 'a' in w];types=[info(w) for w in R.words]
 G=zero();G[0][0]=1
 for i in range(I+1):
  for t in range(T+1):
   if i==t==0:continue
   G[i][t]=(G[i][t-1] if t else 0)+sum(G[i-a][t-b] for a,b,l,r in pos if a<=i and b<=t)
 L=zero();RR=zero();FT=zero()
 for a,b,l,r in pos:
  L=add(L,shift(G,a,b-l));RR=add(RR,shift(G,a,b-r))
  if a<=I and b-l-r<=T:FT[a][b-l-r]+=1
 LR=multiply(L,RR);occ=FT
 for a,b,l,r in pos:occ=add(occ,shift(RR,a,b-l))
 # occ is F_T0 + F_L0 F_R0 G. Linear contribution of a candidate is
 # its own trimmed core, F_Lh*F_R0*G, F_L0*G*F_Rh, and F_L0*F_R0*G^2*F_h.
 def at(A,i,t):return A[i][t] if i>=0 and t>=0 else 0
 for i in range(1,I+1):
  for t in range(T+1):
   cap=(comb(t+i-2,i-2) if i>=2 else int(t==0))-occ[i][t];assert cap>=0,(base,i,t,cap)
   row=[int(i==a and t==b-l-r)+at(RR,i-a,t-b+l)+at(L,i-a,t-b+r)+at(LR,i-a,t-b) for a,b,l,r in types]
   R.add(row,cap,f'trim {i} {t}')

def cmp(x,y):
    if len(x)>len(y):x,y=y,x
    return y[len(x):] if y.startswith(x) else None

def sp_add(C,R,w):
    S=set(R);q=[]
    def push(x):
        if x=='':return False
        if x is not None and x not in S:S.add(x);q.append(x)
        return True
    for v in C:
        if not push(cmp(v,w)):return None
    for r in R:
        if not push(cmp(r,w)):return None
    for r in q:
        if not push(cmp(r,w)):return None
        for v in C:
            if not push(cmp(r,v)):return None
    return S


def enc(w):return int('1'+w.translate(str.maketrans('ab','01')),2)

def branch(case,pro,excluded=(),depth=0,stats=None,maxdepth=10,maxnodes=300,detail=False):
 if stats is None:stats=Counter()
 stats['nodes']+=1;stats['maxdepth']=max(stats['maxdepth'],depth)
 if stats['nodes']>maxnodes:return False
 ids,j,s,B=case
 if SPARSE:
  ct=Counter((decode(w).count('a'),decode(w).count('b')) for w in ids if decode(w).count('a') in (2,3))
  if any(n>1 for n in ct.values()):stats['sparse_collision']+=1;return True
 if B<0:
  print('WITNESS',list(map(decode,ids)),j,s,B,flush=True);stats['witness']+=1;return False
 ok,bound,round,num,info=solve(case,pro,rounds=5,detail=False,excluded=excluded)
 if ok:stats['pass']+=1;return True
 if depth>=maxdepth:return False
 R,E,r,L=info
 if not r.success:
  print('LP STATUS',r.status,r.message,flush=True);return False
 # Exact reduced-cost fixing and tight independent-class branching.
 D=10**18;slack=int(bound*D)-(B+1)*D;assert slack>=0
 red=[c*D for c in R.score]
 for l,row in zip(L,R.rows):
  if l:
   for i,c in enumerate(row):red[i]-=l*c
 fin=[i for i,v in enumerate(red) if v>slack]
 fout=[i for i,v in enumerate(red) if v< -slack]
 if fin or fout:
  C=[];RR=set()
  for w in list(map(decode,ids))+[R.words[i] for i in fin]:
   RR=sp_add(C,RR,w)
   if RR is None:stats['fixed_collision']+=1;return True
   C.append(w)
  ex=tuple(sorted(set(excluded)|{enc(R.words[i]) for i in fin+fout}))
  newids=list(ids)+[enc(R.words[i]) for i in fin];nb=B-sum(R.score[i] for i in fin)
  stats['fixed']+=len(fin)+len(fout)
  if detail:print(' '*depth,'fixed',len(fin),len(fout),'slack',slack/D,flush=True)
  return branch((newids,j,s,nb),pro,ex,depth+1,stats,maxdepth,maxnodes,detail)
 # If the dual slack is smaller than the multiplier of a unit-capacity row,
 # the row must be tight in every integer solution with score >= B+1.
 mandatory=[];optional=[]
 for l,row,rhs in zip(L,R.rows,R.rhs):
  if rhs!=1 or any(c not in (0,1) for c in row):continue
  g=[i for i,c in enumerate(row) if c]
  if len(g)<2:continue
  # Only branch on pairwise incompatible rows, not arbitrary 0/1 constraints.
  if any(E[u]>>v&1 for u,v in combinations(g,2)):continue
  p=sum(r.x[i] for i in g)
  if l>slack:mandatory.append((len(g),-l,g))
  elif p>1e-8:
   conflict=sum((R.n-E[i].bit_count())*r.x[i] for i in g)/max(p,1e-10)
   w=sum(R.score[i]*r.x[i] for i in g)
   a=min(R.types[i][0] for i in g)
   priority=(6-a)**1.5*w*(1+conflict/max(1,R.n))/(1+len(g)*0.45)
   optional.append((priority,g))
 if mandatory:
  _,_,g=min(mandatory);must=True;stats['mandatory']+=1
 else:
  # Include literal trimmed core groups as choices (also unit capacity).
  groups=defaultdict(list)
  for i,w in enumerate(R.words):groups[w.strip('b')].append(i)
  for core,g in groups.items():
   p=sum(r.x[i] for i in g)
   if p<1e-8:continue
   conflict=sum((R.n-E[i].bit_count())*r.x[i] for i in g)/max(p,1e-10)
   w=sum(R.score[i]*r.x[i] for i in g);a=core.count('a')
   priority=(6-a)**1.5*w*(1+conflict/max(1,R.n))/(1+len(g)*0.25)
   optional.append((priority,g))
  if not optional:return False
  _,g=max(optional,key=lambda x:x[0]);must=False
 ws=[R.words[i] for i in g];newex=tuple(sorted(set(excluded)|{enc(w) for w in ws}))
 if detail:print(' '*depth,'split',len(g),'mandatory',must,'bound',float(bound),'B',B,flush=True)
 if not must and not branch(case,pro,newex,depth+1,stats,maxdepth,maxnodes,detail):return False
 for i in sorted(g,key=lambda i:-r.x[i]):
  w=R.words[i];newid=list(ids)+[enc(w)];c=R.score[i]
  if not branch((newid,j,s,B-c),pro,newex,depth+1,stats,maxdepth,maxnodes,detail):return False
 return True
