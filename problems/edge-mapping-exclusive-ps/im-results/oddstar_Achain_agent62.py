#!/usr/bin/env python3
"""Necessary paired models for a k1 recipient with two tight type-A ends.
Hub h is k1, P_h=2, unique unsaturated residual z good at h.
Source b is k1, P_b=2, h is its unique unsaturated residual, b good at h.
The inbound D_h=3 gives two distinct good source endpoints, no external
unmatched tag, and exactly two bad hub leaves b,w (both in K5 groups).
"""
from itertools import combinations
from collections import Counter
from oddstar_tight3_agent62 import CNF
from pathlib import Path
import concurrent.futures,subprocess,time,sys

def label(i):return -1 if i<4 else (i-4)//5

def endpoints(g,same):
 n=4+5*g;b=4;w=5 if same else 9;z=0
 def ty(i):
  if i<4:return 'R'
  if label(i)==0:return 'B'
  if not same and label(i)==1:return 'W'
  return 'G'
 seen=set()
 for a,c in combinations([i for i in range(n) if i not in (b,w,z)],2):
  if label(a)==label(c)==0:continue # b's two incoming sources cannot both be in B
  if label(a)>=0 and label(c)>=0 and label(a)!=label(c):continue # endpoints conflict
  key=tuple(sorted((ty(a),ty(c))))+(label(a)==label(c),)
  if key not in seen:seen.add(key);yield a,c

def patterns(g,same,a,c):
 n=4+5*g;b=4;w=5 if same else 9;labs=tuple(range(-1,g));cap={j:sum(label(i)==j and i not in (b,w) for i in range(n)) for j in labs};A,C=label(a),label(c)
 def finish(p,rem):
  if any(0<rem[j]<3 for j in labs):return
  if sum(v==0 for v in rem.values())%2!=1:return
  used=set(p)|{label(b),label(w),-1}
  def cyc(groups,acc):
   if not groups:yield tuple(acc);return
   j=groups[0];r=rem[j];rest=groups[1:]
   for k in rest:
    if rem[k]!=r or (j not in used and k not in used):continue
    yield from cyc([x for x in rest if x!=k],acc+[((j,k)*r)])
  for cs in cyc([j for j in labs if rem[j]],[]):yield tuple(p),cs
 def dfs(p,cnt,gs,zero):
  if len(p)>=2 and p[-1]==C and not(A==C and tuple(p)>tuple(reversed(p))):
   yield from finish(p,{j:cap[j]-cnt[j] for j in labs})
  for j in labs:
   if cnt[j]>=cap[j] or p[-1]==j or (j>=0 and j not in gs and len(gs)>=2):continue
   zz=zero
   if len(p)>=2:
    k=p[-2]
    if j>=0 and k>=0 and j!=k:continue
    if k==-1 and j>=0 and zero:continue
    if k>=0 and j==-1:zz=True
   cnt[j]+=1;p.append(j);yield from dfs(p,cnt,gs|({j} if j>=0 else set()),zz);p.pop();cnt[j]-=1
 cnt=Counter({j:0 for j in labs});cnt[A]=1
 yield from dfs([A],cnt,{A} if A>=0 else set(),False)

def instantiate(g,same,a,c,pat):
 n=4+5*g;b=4;w=5 if same else 9;path,cycles=pat
 # z=0 is distinguished. Enumerate each position of z within R, because
 # the endpoints are fixed saturated vertices and all other R are sat.
 for zpos in range(4-(a<4)-(c<4)):
  pool={j:[i for i in range(n) if label(i)==j and i not in (b,w,a,c)] for j in range(-1,g)}
  pool[-1].remove(0);pool[-1].insert(zpos,0)
  pp=[a]+[pool[j].pop(0) for j in path[1:-1]]+[c];cc=[[pool[j].pop(0) for j in cy] for cy in cycles];assert not any(pool.values())
  yield pp,cc

def make(g,same,a,c,pat):
 n=4+5*g;h=n;b=4;w=5 if same else 9;z=0;L=range(n);V=range(n+1);Good=[i for i in L if i not in (b,w)];p,cs=pat;C=CNF()
 U=lambda i:C.v('unsat',i);N=lambda i,j:C.v('edge',*sorted((i,j)));F=lambda i,j,k:C.v('hit',*sorted((i,j)),k);R=lambda i,j:C.v('res',i,j);G=lambda i,j,k:C.v('group',i,*sorted((j,k)))
 E={tuple(sorted((i,j))) for i,j in zip(p,p[1:])}
 for cy in cs:E.update(tuple(sorted((i,j))) for i,j in zip(cy,cy[1:]+cy[:1]))
 C.add(U(h));C.add(U(b));C.add(U(w));C.add(R(b,h));C.add(R(w,h));C.add(-U(a));C.add(-U(c))
 C.add(R(b,a));C.add(R(b,c));C.add(F(b,a,h));C.add(F(b,c,h))
 for i in L:
  C.add(N(h,i));C.add(R(h,i) if i<4 else -R(h,i))
  if i in Good:C.add(-R(i,h))
  if i<4:C.add(U(i) if i==z else -U(i))
  if i!=b:C.add(-R(b,i),-U(i)) # b's other residual leaves saturated
 for i,j in combinations(L,2):
  samegrp=i>=4 and j>=4 and label(i)==label(j)
  C.add(G(h,i,j) if samegrp else -G(h,i,j));f=F(h,i,j);r=F(h,j,i)
  if samegrp:C.add(f,r);C.add(-f,-r)
  elif i<4 and j<4:C.add(f,r)
  else:
   if i>=4:C.add(-f)
   if j>=4:C.add(-r)
 # Hub unique unsaturated residual target z has exact internal indegree two.
 ins=[F(h,i,z) for i in range(4) if i!=z]
 C.atmost(ins,2,key=('zmax',));C.atmost([-i for i in ins],1,key=('zmin',))
 for i in range(4):
  for j in L:
   if j in (i,z):continue
   C.add(-F(h,i,j),-U(j))
 # Paired edges, local good-leaf memberships, exact unmatched extras.
 for i,j in E:C.add(N(i,j));C.add(F(i,j,h));C.add(-F(h,i,j));C.add(-F(h,j,i))
 for i in Good:
  for j in L:
   if j==i:continue
   paired=tuple(sorted((i,j))) in E;extra=paired or (i in (a,c) and j==b)
   f=F(h,i,j);gg=G(i,h,j)
   if extra:C.add(gg);C.add(-f)
   else:C.add(-gg,f);C.add(gg,-f)
 for seq,cyc in [(p,False)]+[(s,True) for s in cs]:
  ss=seq+seq[:2] if cyc else seq
  for i,j,k in zip(ss,ss[1:],ss[2:]):
   f,r=F(h,i,k),F(h,k,i);C.add(f,r);C.add(-f,-r);C.add(-f,F(i,j,k));C.add(-r,F(k,j,i))
 # Exactly two internal incoming residual slots to h at b, <=1 at w,
 # and none at any other known center. Other external slots relaxed.
 for i in Good:
  for j in L:
   if j!=i:C.add(-R(i,j),-F(i,j,h))
 for j in L:
  if j not in (b,a,c):C.add(-R(b,j),-F(b,j,h))
 wIn=[]
 for j in L:
  if j==w:continue
  x=C.v('win',j);C.iffand(x,[R(w,j),F(w,j,h)]);wIn.append(x)
 C.atmost(wIn,1,key=('win',))
 # Fourth residual y at b, hit by h and therefore in known B.
 fourth=[]
 for y in range(4,9):
  if y in (b,w,a,c):continue
  x=C.v('fourth',y);C.iffand(x,[R(b,y),F(h,b,y)]);fourth.append(x)
 C.add(*fourth)
 # General local necessary constraints; only b is forced k1 besides hub.
 for i,j in combinations(V,2):
  xs=[F(i,j,k) for k in V if k not in (i,j)];C.atmost(xs,2,key=('image',i,j))
  for x in xs:C.add(-x,N(i,j))
 for i in L:
  O=[j for j in V if j!=i]
  for j in O:C.add(-R(i,j),N(i,j));C.add(-R(i,j),U(i))
  if i==b:C.atmost([R(i,j) for j in O],4,key=('q',i))
  for j,k in combinations(O,2):
   gvar=G(i,j,k);f=F(i,j,k);r=F(i,k,j)
   C.add(-gvar,N(i,j));C.add(-gvar,N(i,k));C.add(-gvar,-R(i,j));C.add(-gvar,-R(i,k));C.add(-gvar,f,r);C.add(-gvar,-f,-r);C.add(-f,R(i,j),gvar);C.add(-r,R(i,k),gvar)
   if i==b:C.add(-R(i,j),-R(i,k),f,r)
  for j,k,l in combinations(O,3):
   x,y,t=G(i,j,k),G(i,j,l),G(i,k,l);C.add(-x,-y,t);C.add(-x,-t,y);C.add(-y,-t,x)
  for j in O:C.atmost([G(i,j,k) for k in O if k!=j],4,key=('groupsize',i,j))
  if i==b:
   cross=[]
   for k in O:
    for j in O:
     if j==k:continue
     x=C.v('cross',i,k,j);C.iffand(x,[R(i,k),F(i,k,j),-R(i,j)]);cross.append(x)
     if j!=h:C.add(-R(i,k),-F(i,k,j),-U(j))
   C.atmost(cross,2,key=('crosscap',i))
 return C

def tasks():
 for g in (2,4):
  for same in (True,False):
   for a,c in endpoints(g,same):
    for i,pat in enumerate(patterns(g,same,a,c)):
     for j,pp in enumerate(instantiate(g,same,a,c,pat)):yield (g,same,a,c,i,j,pp)

P=Path('/tmp/Achain62');P.mkdir(exist_ok=True)
CAD='/tmp/lean/lean-4.36.0-rc2-linux/bin/cadical'
def run(task):
 g,same,a,c,i,j,pat=task;name=f'{g}_{int(same)}_{a}_{c}_{i}_{j}';C=make(g,same,a,c,pat);f=P/(name+'.cnf');C.write(f);out=P/(name+'.out');start=time.time()
 with out.open('w') as w:
  try:p=subprocess.run([CAD,'--quiet',str(f)],stdout=w,stderr=subprocess.STDOUT,timeout=60);s=p.returncode
  except subprocess.TimeoutExpired:s='TIMEOUT'
 print(name,s,round(time.time()-start,2),len(C.names),len(C.cl),pat,flush=True)
 if s==20:f.unlink();out.unlink()
 return s
if __name__=='__main__':
 ts=list(tasks());print('TASKS',len(ts),flush=True)
 if len(sys.argv)>1 and sys.argv[1]=='count':
  print(Counter((g,same,a,c) for g,same,a,c,*_ in ts));sys.exit()
 with concurrent.futures.ProcessPoolExecutor(max_workers=4) as E:r=list(E.map(run,ts))
 print('SUMMARY',len(r),Counter(r),flush=True)
