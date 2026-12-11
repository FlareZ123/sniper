"""Finite phase mask test + normalized-core phase occupancy rows."""
from pack import *
from itertools import product
ph=C.CDLL(str(Path(__file__).with_name('libphase.so')))
ph.udphase.argtypes=[P,C.c_int,C.c_int,C.c_int];ph.udphase.restype=C.c_int
ph.graphphase.argtypes=[P,C.c_int,P,P,P,C.c_int,C.c_int,C.c_int,C.c_int,Qp,Qp];ph.graphphase.restype=C.c_int
def masks(m):
 return [d for d in range(1<<m) if not d&1 and all((d>>k&1)==(d>>(m-k)&1) for k in range(1,m))]
def udphase(F,m,D):
 F=[w for w in F if w.count('a')];assert all(1<=w.count('a')<=5 and w.count('b')<=5 for w in F)
 return bool(ph.udphase(ints(list(map(enc,F))),len(F),m,D))
def graphphase(F,V,sparse,m,D):
 F=[w for w in F if w.count('a')];n=len(V);assert all(1<=w.count('a')<=5 and w.count('b')<=5 for w in F+V)
 F0=ints(list(map(enc,F)));V0=ints(list(map(enc,V)));aa=ints([w.count('a') for w in V]);bb=ints([w.count('b') for w in V]);valid=np.zeros(n,dtype=np.uint8);G=np.zeros((n,n),dtype=np.uint8)
 ok=ph.graphphase(F0,len(F),V0,aa,bb,n,sparse,m,D,valid.ctypes.data_as(Qp),G.ctypes.data_as(Qp));return (valid,G) if ok else (None,None)

def pcompat(m,D,p,q):
 if p==q:return False
 a=(p[0]-q[0])%m;b=(p[1]-q[1])%m
 return not(a==0 or D>>a&1) or bool(D>>b&1)
@lru_cache(None)
def phasecl(m,D):
 P0=list(product(range(m),repeat=2));G=[sum(1<<j for j,q in enumerate(P0) if pcompat(m,D,p,q)) for p in P0];A=(1<<len(P0))-1
 C=maximal_cliques([A&~(a|1<<i) for i,a in enumerate(G)]);INC=[tuple(k for k,c in enumerate(C) if c>>i&1) for i in range(len(P0))]
 return G,C,INC
@lru_cache(200000)
def phasepos(w,m):
 c=w.strip('b');assert c
 l=(len(w)-len(w.lstrip('b')))%m;r=(len(w)-len(w.rstrip('b')))%m
 return c,l*m+r

def phase_generate(F,V,m,T):
 marker='b'*m;fb=[w.count('b') for w in F]
 seq=[[('',False,False)]]+[[] for _ in range(T)]
 for n in range(1,T+1):
  seq[n]=[(u+w,first if u else w==marker,w==marker) for w,b in zip(F,fb) if b<=n for u,first,last in seq[n-b]]
 fix=defaultdict(Counter)
 for st in seq[1:]:
  for w,first,last in st:
   if not first and not last:c,p=phasepos(w,m);fix[c][p]+=1
 opt=defaultdict(dict)
 for i,v in enumerate(V):
  b=v.count('b');d=defaultdict(Counter)
  for a in range(T-b+1):
   for e in range(T-b-a+1):
    for u,uf,ul in seq[a]:
     if uf:continue
     for w,wf,wl in seq[e]:
      if not wl:c,p=phasepos(u+v+w,m);d[c][p]+=1
  if 2*b<=T:
   assert 3*b>T
   for a in range(T-2*b+1):
    for e in range(T-2*b-a+1):
     for f in range(T-2*b-a-e+1):
      for u,uf,ul in seq[a]:
       if uf:continue
       for w,_,_ in seq[e]:
        for z,zf,zl in seq[f]:
         if not zl:c,p=phasepos(u+v+w+v+z,m);d[c][p]+=1
  for c,P in d.items():opt[c][i]=P
 return fix,opt

def phase_rows(m,D,fix,opt,initialbad):
 G,C,INC=phasecl(m,D);bad=set(initialbad);rows=set();fixed={}
 def valid(P):
  S=0
  for p,n in P.items():
   if n!=1 or S&~G[p]:return None
   S|=1<<p
  return S
 for c,P in fix.items():
  S=valid(P)
  if S is None:return None,None
  fixed[c]=S
 for c,DD in opt.items():
  fp=fixed.get(c,0)
  for i,P in DD.items():
   if i in bad:continue
   S=valid(P)
   if S is None or any(fp&~G[p] for p in indices(S)):bad.add(i)
 for c,DD in opt.items():
  d={i:P for i,P in DD.items() if i not in bad}
  if len(d)<2:continue
  oc=defaultdict(list);rr=[]
  for i,P in d.items():
   seen=set()
   for p in P:seen.update(INC[p])
   for k in seen:oc[k].append(i)
   rr.extend([i]*len(P))
  for v in oc.values():
   if len(v)>1:rows.add((tuple(sorted(v)),1))
  cap=m-fixed.get(c,0).bit_count()
  if len(rr)>cap:rows.add((tuple(sorted(rr)),cap))
 return rows,bad
