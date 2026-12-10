#!/usr/bin/env python3
"""Independent exact replay for weighted packing certificates.
No optimization oracle and no import of the proposing program.
"""
import numpy as np, itertools, math, json, sys, hashlib
from domain54 import domain, histograms

def require(x,msg):
 if not x:raise ValueError(msg)

def coeff(label,g,H):
 a=12;m=7;t=label[0];b=0
 if t=='mix':
  _,U,k=label;require(type(U) is int and 0<U<128 and type(k) is int and 1<=k<=7,'mix');idx=[z for z in range(m) if U>>z&1];row=-np.minimum(H[:,idx].sum(1),k);b=-sum(sorted(map(int,g[:,idx].sum(1)),reverse=True)[:k])
 elif t=='positive':
  _,z=label;require(type(z) is int and 0<=z<m,'color');row=-(H[:,z]>0).astype(np.int64);b=-int(g[:,z].max())
 elif t in ('lower','upper'):
  w=label[1:];require(len(w)==m and all(type(x) is int and 0<=x<=19 for x in w),'orthant');require(sum(w)>=10 if t=='lower' else sum(w)<=28,'orthant mass');row=(H>=w).all(1) if t=='lower' else (H<=w).all(1);b=1
 elif t=='union':
  _,raw=label;A=json.loads(raw);require(len(A)>0 and all(len(w)==m and all(type(x) is int and 0<=x<=19 for x in w) for w in A),'union');require(all(sum(min(x,y) for x,y in zip(u,v))>=10 for u in A for v in A),'non-anticode');row=np.zeros(len(H),dtype=bool)
  for w in A:row|=(H>=w).all(1)
  b=1
 elif t=='rankcap':
  _,z,l=label;require(type(z) is int and 0<=z<m and type(l) is int and 1<=l<=19,'rankcap');caps=[int(H[:,z].max())]
  for k in range(2,a+1):
   den=math.comb(k,2);c=sum(math.comb(max(0,int(g[u,v])-a+k),2) for u in range(m) for v in range(m) if v!=z);caps.append(min(caps[-1],9-(c+den-1)//den))
  row=H[:,z]>=l;b=sum(c>=l for c in caps)
 elif t=='regret':
  _,raw=label;K=json.loads(raw);require(len(K)==m and all(len(k)==20 and k[0]==0 and all(type(v) is int and 0<=v<a for v in k) for k in K),'regret');S=347-sum(math.comb(int(x),2) for x in g.flat);c=0;row=np.zeros(len(H),dtype=np.int64)
  for z in range(m):
   W=[]
   for r in range(a):
    w=sorted([2*(r-int(g[b,z])) for b in range(m) if g[b,z]]+[2*(r-1)]+[r+s-6 for s in range(a) if s!=r]);c-=sum(min(0,x) for x in w);W.append([0]+w+[0]*(19-len(w)))
   W=np.array(W,dtype=np.int64);require(np.all(W[1:]>=W[:-1]),'nonconvex rank weights')
   for l in range(1,20):
    k=K[z][l];v=int(W[k,l]);c+=int(W[:k,l].sum())-k*v;row+=v*(H[:,z]>=l)
  b=2*S-c
 elif t=='moment':
  _,j,data=label;require(type(j) is int and j in (1,2),'moment order');single,pair=json.loads(data);require(len(single)==m and len(pair)==(21 if j==2 else 0),'moment shape');row=np.zeros(len(H),dtype=np.int64);b=math.comb(9,j)*66
  for z,k in enumerate(single):
   require(len(k)==20 and k[0]==0 and all(type(v) is int and 0<=v<=12 for v in k),'single slopes')
   for l,v in enumerate(k[1:],1):
    u=1 if j==1 else l-1;row+=u*v*(H[:,z]>=l);b+=u*v*(v+1)//2
  for (z,w),K in zip(itertools.combinations(range(m),2),pair):
   require(len(K)==20 and all(len(x)==20 for x in K) and all(v==0 for v in K[0]) and all(x[0]==0 for x in K) and all(type(v) is int and 0<=v<=12 for x in K for v in x),'joint slopes')
   W=np.zeros((20,20),dtype=np.int64)
   for l in range(1,20):
    for q in range(1,20):
     v=K[l][q];W[l,q]=v;b+=v*(v+1)//2
   row+=W.cumsum(0).cumsum(1)[H[:,z],H[:,w]]
 else:raise ValueError('unknown cut '+str(t))
 return row.astype(np.int64),int(b)

def combination(cert,g,H,cache):
 require(isinstance(cert,list) and cert,'empty certificate');c=np.zeros(len(H),dtype=np.int64);b=0;bound=0;seen=set()
 for label,w in cert:
  require(type(w) is int and w>0,'nonpositive multiplier');key=json.dumps(label,separators=(',',':'));require(key not in seen,'duplicate constraint');seen.add(key)
  if key not in cache:cache[key]=coeff(label,g,H)
  row,rhs=cache[key];bound+=w*max(abs(rhs),12*int(np.max(np.abs(row))));require(bound<2**60,'overflow risk');c+=w*row;b+=w*rhs
 return c,b

def replay_stage(H,c,b,allowed):
 # Independently reproduce a simultaneous elimination. Sort with the
 # original indices as tie-breaker, then for each surviving row find the
 # eleven cheapest distinct compatible partners in the pre-stage domain.
 ids=np.flatnonzero(allowed);order=ids[np.lexsort((ids,c[ids]))];remove=np.zeros(len(H),dtype=bool)
 if len(ids)<12:remove[ids]=True;return remove
 floor=int(sum(map(int,c[order[:11]])));low=order[c[order]+floor<=b];remove[order[c[order]+floor>b]]=True
 if len(low)>10000:return remove
 # Different traversal from the search: one row at a time, progressively
 # growing the sorted candidate prefix. Never trust a proposed neighbor set.
 for i in low:
  acc=[];p=0;step=64
  while p<len(order) and len(acc)<11:
   q=order[p:p+step];overlap=np.minimum(H[q],H[i]).sum(1);good=q[(overlap>=1)&(overlap<=9)];acc.extend(map(int,c[good]));p+=step;step=min(4096,2*step)
  if len(acc)<11 or int(c[i])+sum(acc[:11])>b:remove[i]=True
 return remove

def verify(g,H,rec):
 require(len(H)==rec['N'],'domain mismatch');allowed=np.ones(len(H),dtype=bool);cache={}
 if rec.get('empty'):
  require(not len(H),'false empty');return True,0,[]
 sizes=[]
 for st in rec.get('stages',[]):
  require(st['rule']=='neighbors-v1','unknown stage');c,b=combination(st['cert'],g,H,cache);remove=replay_stage(H,c,b,allowed);n=int(remove.sum());require(n==st['removed'] and n>0,'stage count differs');allowed[remove]=False;sizes.append(n)
 if rec.get('emptyAfter'):
  require(not allowed.any(),'nonempty final domain');return True,1,sizes
 if 'cert' in rec:
  require(allowed.any(),'unexpected empty domain');c,b=combination(rec['cert'],g,H,cache);gap=12*int(c[allowed].min())-b;require(gap==rec['margin'] and gap>0,'bad final margin');return True,gap,sizes
 return False,int(allowed.sum()),sizes

if __name__=='__main__':
 P=np.loadtxt('profiles7.txt',dtype=np.int16).reshape(-1,7,7);allH=histograms(7);require(len(P)==1063 and len(allH)==math.comb(25,6),'census');done=set()
 for path in sys.argv[1:]:
  for line in open(path):
   rec=json.loads(line);i=rec['i'];require(type(i) is int and 1<=i<=len(P),'index');require(i not in done,'duplicate index');g=P[i-1];H=domain(g,allH);ok,gap,sizes=verify(g,H,rec);done.add(i);print(i,'EXCLUDED' if ok else 'RESIDUAL',gap,'stages',sizes,flush=True)
