from random_subdivision import *
import ctypes as C,sys
from pathlib import Path
D=Path(__file__).parent
lib=C.CDLL(str(D/'evaluate.so'));fun=lib.curvature_zero
fun.argtypes=[C.c_int,C.POINTER(C.c_int),C.c_int,C.POINTER(C.c_int),C.c_longdouble,C.POINTER(C.c_longdouble)];fun.restype=C.c_longdouble

def compile_graph(G):
 E=edges(G);lookup={e:i+3 for i,e in enumerate(E)};width,tree=prep(G);gates=[];memo={}
 def op(kind,a,b):
  if a==0 and kind==1:return b
  if b==0 and kind==1:return a
  if b<a:a,b=b,a
  key=(kind,a,b)
  if key not in memo:memo[key]=len(E)+3+len(gates);gates.append(key)
  return memo[key]
 def go(tree):
  B,sep,E0,children=tree;k=len(B);idx={v:i for i,v in enumerate(B)};dp={tuple(range(k)):0}
  for u,v in E0:
   w=lookup[(u,v)];new={a:op(1,c,w) for a,c in dp.items()}
   for a,c in dp.items():
    z=edgejoin(a,idx[u],idx[v]);val=op(1,c,2)
    new[z]=op(0,new[z],val) if z in new else val
   dp=new
  for child in children:
   cB,csep,_,_=child;cdp=go(child);emb=[]
   for a,c in cdp.items():
    x=list(range(k)); reps={}
    for i,v in enumerate(csep):
     if a[i] not in reps:reps[a[i]]=idx[v]
     x[idx[v]]=reps[a[i]]
    emb.append((canonical(x),c))
   new={}
   for a,ca in dp.items():
    for b,cb in emb:
     c=join(a,b);val=op(1,ca,cb);new[c]=op(0,new[c],val) if c in new else val
   dp=new
  keep=[idx[v] for v in sep];new={}
  for a,c in dp.items():
   labels={a[i] for i in keep};gone=len(set(a)-labels);s=canonical([a[i] for i in keep])
   for _ in range(gone):c=op(1,c,1)
   new[s]=op(0,new[s],c) if s in new else c
  return new
 root=go(tree)[()]
 if root!=len(E)+2+len(gates):gates.append((1,root,0))
 arr=(C.c_int*(3*len(gates)))(*(a for g in gates for a in g));diag=(C.c_longdouble*3)()
 def calc(lengths,y):
  ls=(C.c_int*len(E))(*lengths)
  return float(fun(len(E),ls,len(gates),arr,y,diag))
 calc.circuit=gates;calc.edge_order=E
 return calc,E,width,len(gates)

def gp(m,k):
 G=[set() for _ in range(2*m)]
 for i in range(m):
  for u,v in [(i,(i+1)%m),(i,m+i),(m+i,m+(i+k)%m)]:G[u].add(v);G[v].add(u)
 return G

def valid(E,ls,n):
 p=list(range(n))
 def find(x):
  while x!=p[x]:x=p[x]
  return x
 for (u,v),ell in zip(E,ls):
  if ell:continue
  u,v=find(u),find(v)
  if u==v:return False
  p[u]=v
 for (u,v),ell in zip(E,ls):
  if ell==1 and find(u)==find(v):return False
 return True

def run(n,seed,steps=2500,order=50):
 rng=random.Random((n+17)*81729+seed);G=random_regular(n,seed)
 calc,E,width,ngate=compile_graph(G)
 if width>7:return None
 M=order+len(E)-n
 ls=[M//len(E)]*len(E)
 for i in rng.sample(range(len(E)),M%len(E)):ls[i]+=1
 y=.05+(n/40)*.7
 def score(ls,y):return calc(ls,y)
 cur=score(ls,y);best=cur;bls=ls[:];by=y;accepted=0
 for t in range(steps):
  frac=t/steps;temperature=.5*(1-frac)**2+.004
  oldls=ls[:];oldy=y
  if rng.random()<.30:y=max(.05,min(1.0,y+rng.gauss(0,.04*(1-frac)+.004)))
  else:
   i,j=rng.sample(range(len(E)),2)
   if ls[i]==0:continue
   ls[i]-=1;ls[j]+=1
   if not valid(E,ls,n):ls=oldls;continue
  val=score(ls,y)
  if val>cur or rng.random()<math.exp(max(-500,(val-cur)/temperature)):
   cur=val;accepted+=1
  else:ls=oldls;y=oldy
  if val>best:
   best=val;bls=ls[:];by=y
   if val>0:
    data={'nbase':n,'seed':seed,'order':order,'width':width,'ngate':ngate,'edges':E,'lengths':ls,'y':y,'curvature':val}
    print('HIT',json.dumps(data),flush=True);(D/'zero-hit.json').write_text(json.dumps(data));return data
 return {'n':n,'seed':seed,'best':best,'lengths':bls,'y':by,'width':width,'ngate':ngate,'accepted':accepted,'edges':E}

if __name__=='__main__':
 best=-1e9
 for epoch in range(100):
  for n in [14,16,18,20,22,24,26,28,30]:
   r=run(n,epoch,steps=5000)
   if r is None:continue
   if 'curvature' in r:raise SystemExit
   if r['best']>best:
    best=r['best'];(D/'zero-best.json').write_text(json.dumps(r));print('BEST',json.dumps(r),flush=True)
   print('DONE',n,epoch,'best',r['best'],'global',best,'width',r['width'],'ngates',r['ngate'],flush=True)
