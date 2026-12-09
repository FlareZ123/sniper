import sys,numpy as np
from scipy.optimize import linprog
from scipy.sparse import csc_matrix
from collections import Counter
mode=sys.argv[3];assert mode in ('base','rect','rank')
if mode=='rank':
 import importlib.util
 spec=importlib.util.spec_from_file_location('rankcaps',__file__.replace('-lp.py','-rankcaps.py'))
 rcm=importlib.util.module_from_spec(spec);spec.loader.exec_module(rcm);caps,ws=rcm.caps,rcm.ws
reps=[list(map(int,l.split())) for l in open(sys.argv[1])]
C=[]
for m,*off in reps:
 c=[]
 for i,o in enumerate(off):
  for j in range(4):
   z=o|(j<<2) if m>>i&1 else j|(o<<2)
   c.append(2+i//2+8*(i%2)+(z<<4))
 C.append(c)
def read(f):
 while (l:=f.readline()):
  r,p,n=l.split();r=int(r);p=int(p,16);n=int(n)
  yield r,p,[list(map(int,f.readline().split())) for _ in range(n)]
def solve(r,p,ks):
 c=C[r-1];D={v+256*((p>>i^p>>j)&1) for i in range(48) for j in range(i+1,48) if (v:=c[i]^c[j])};Dp={d&255 for d in D}
 U=set(v for k in ks for v in k);assert not(U&D)
 safe=lambda w: w in Dp or w&15 or w in [16,32,48,64,128,192]
 layer=lambda w:(w&7)==0 and (w&8)
 cap={v:(2 if mode!='base' and layer(v) else 22 if safe(v&255) else 64) for v in U}
 rows=[(frozenset([v]),a) for v,a in sorted(cap.items())]
 for w in range(1,256):
  if w in U and w+256 in U:rows.append((frozenset([w,w+256]),4 if mode!='base' and layer(w) else 36 if safe(w) else 80))
 A=[x+256*(p>>i&1) for i,x in enumerate(c)]
 cliques=set()
 for x in range(512):
  q=frozenset(v^x for v in A if v^x in U)
  if len(q)>=2:cliques.add(q)
 for q in sorted(cliques,key=lambda a:(-len(a),tuple(sorted(a)))):
  b=sum(min(cap[v],14) for v in q)+max(max(cap[v]-14,0) for v in q)
  if b<120 and b<sum(cap[v] for v in q):rows.append((q,b))
 target=120
 if mode=='rank':
  target=240;rows=[(q,2*b) for q,b in rows]
  status=tuple((w in U)+(w+256 in U) for w in ws)
  rc=caps(status)
  if rc is None:return False,-1
  one,both,subsets,_=rc
  for i,w in enumerate(ws):
   q=frozenset(v for v in [w,w+256] if v in U)
   for v in q:rows.append((frozenset([v]),int(one[i])))
   if len(q)==2:rows.append((q,int(both[i])))
  for ids,b in subsets:rows.append((frozenset(v for i in ids for v in [ws[i],ws[i]+256] if v in U),b))
 ix={v:i for i,v in enumerate(sorted(U))};M=np.zeros((len(ix),len(ks)),dtype=np.int16)
 for j,k in enumerate(ks):
  for v in k:M[ix[v],j]=1
 mat=np.asarray([M[[ix[v] for v in q]].sum(axis=0) for q,b in rows]);bounds=np.array([b for q,b in rows],dtype=np.int64)
 res=linprog(-np.ones(len(ks)),A_ub=csc_matrix(mat),b_ub=bounds,bounds=(0,None),method='highs')
 if not res.success:raise RuntimeError(res.message)
 if -res.fun<target-1e-6:
  den=1000000;w=np.ceil(np.maximum(0,-res.ineqlin.marginals)*den-1e-8).astype(np.int64)
  if (mat.T@w).min()>=den and bounds@w<target*den:return False,-res.fun
 return True,-res.fun/(2 if mode=='rank' else 1)
whitelist=None;dual=None
if mode=='rank':
 whitelist={(int(a),int(b,16)) for l in open(sys.argv[4]) for a,b,*_ in [l.split()]}
 dual={(r,p):{tuple(sorted(k)) for k in ks} for r,p,ks in read(open(sys.argv[5]))};assert set(dual)==whitelist
n=0;ok=0;hist=Counter()
for r,p,ks in read(open(sys.argv[2])):
 if whitelist is not None and (r,p) not in whitelist:continue
 if dual is not None:assert dual[r,p]=={tuple(sorted(k)) for k in ks},(r,p)
 b,val=solve(r,p,ks);n+=1;ok+=b;hist[r,b]+=1
 if b:print(r,hex(p),len(ks),val,flush=True)
 if n%100==0:print('done',n,ok,file=sys.stderr,flush=True)
print(hist,file=sys.stderr)
assert (n,ok)=={'base':(15605,1052),'rect':(15605,1028),'rank':(1028,130)}[mode]
