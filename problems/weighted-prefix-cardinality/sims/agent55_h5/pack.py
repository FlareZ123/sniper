from pressure import *
from scipy.sparse import csr_matrix
import ctypes as C
from pathlib import Path
from random import Random
from functools import lru_cache
from collections import defaultdict,Counter
lib=C.CDLL(str(Path(__file__).with_name('libmasksp.so')))
P=C.POINTER(C.c_int);Qp=C.POINTER(C.c_ubyte)
lib.udmask.argtypes=[P,C.c_int,C.c_int];lib.udmask.restype=C.c_int
lib.graphmask.argtypes=[P,C.c_int,P,P,P,C.c_int,C.c_int,C.c_int,Qp,Qp];lib.graphmask.restype=C.c_int
def ints(v):return (C.c_int*len(v))(*v)
def udmask(F,mask):
 assert all(0<enc(w)<1<<16 for w in F)
 return bool(lib.udmask(ints(list(map(enc,F))),len(F),mask))
def graphmask(F,V,sparse,mask):
 n=len(V);assert all(0<enc(w)<1<<16 for w in F+V)
 F0=ints(list(map(enc,F)));V0=ints(list(map(enc,V)));aa=ints([w.count('a') for w in V]);bb=ints([w.count('b') for w in V]);valid=np.zeros(n,dtype=np.uint8);G=np.zeros((n,n),dtype=np.uint8)
 ok=lib.graphmask(F0,len(F),V0,aa,bb,n,sparse,mask,valid.ctypes.data_as(Qp),G.ctypes.data_as(Qp));return (valid,G) if ok else (None,None)
P0=[(l,r) for l in range(6) for r in range(6)];IX={p:i for i,p in enumerate(P0)}
def bit(mask,d):return d>0 and bool(mask&(1<<(d-1)))
def compat(mask,p,q):
 if p==q:return False
 a=abs(p[0]-q[0]);b=abs(p[1]-q[1]);return not (a==0 or bit(mask,a)) or bit(mask,b)
ADJ=[[sum(1<<j for j,q in enumerate(P0) if compat(mask,p,q)) for p in P0] for mask in range(32)]
def indices(S):
 while S:
  l=S&-S;S-=l;yield l.bit_length()-1
ALL=(1<<36)-1
def maximal_cliques(adj):
 out=[]
 def dfs(R,P,X):
  if not(P|X):out.append(R);return
  u=max(indices(P|X),key=lambda u:(P&adj[u]).bit_count());S=P&~adj[u]
  for v in indices(S):
   dfs(R|1<<v,P&adj[v],X&adj[v]);P^=1<<v;X|=1<<v
 dfs(0,(1<<len(adj))-1,0);return out
CL=[maximal_cliques([ALL&~(a|1<<i) for i,a in enumerate(ADJ[m])]) for m in range(32)]
INCL=[[tuple(k for k,c in enumerate(CL[m]) if c>>i&1) for i in range(36)] for m in range(32)]
@lru_cache(None)
def pos(w):return w.strip('a'),IX[typ(w)[2:]]
def generate(F,V,T):
 # Enumerate fixed concatenations once by b-count, then insert the optional
 # factor one or two times in every possible slot. All ordered lists retained.
 fb=[w.count('b') for w in F]
 seq=[['']]+[[] for _ in range(T)]
 for n in range(1,T+1):
  seq[n]=[u+w for w,b in zip(F,fb) if b<=n for u in seq[n-b]]
 fix=defaultdict(Counter)
 for st in seq[1:]:
  for w in st:c,p=pos(w);fix[c][p]+=1
 opt=defaultdict(dict)
 for i,v in enumerate(V):
  b=v.count('b');d=defaultdict(Counter)
  for a in range(T-b+1):
   for e in range(T-b-a+1):
    for u in seq[a]:
     for w in seq[e]:c,p=pos(u+v+w);d[c][p]+=1
  if 2*b<=T:
   assert 3*b>T
   for a in range(T-2*b+1):
    for e in range(T-2*b-a+1):
     for f in range(T-2*b-a-e+1):
      for u in seq[a]:
       for w in seq[e]:
        for z in seq[f]:c,p=pos(u+v+w+v+z);d[c][p]+=1
  for c,P in d.items():opt[c][i]=P
 return fix,opt

def row_system(mask,F,V,fix,opt,rs):
 bad=set();rows=set()
 for t in {(w.count('a'),w.count('b')) for w in V if w.count('a')<=rs}:
  rows.add((tuple(i for i,w in enumerate(V) if (w.count('a'),w.count('b'))==t),1))
 for c,P in fix.items():
  fc=[0]*len(CL[mask])
  for p,n in P.items():
   for k in INCL[mask][p]:fc[k]+=n
  if max(fc,default=0)>1:return None,None
 for c,D in opt.items():
  fc=[0]*len(CL[mask]);oc=[[] for _ in fc]
  for p,n in fix.get(c,{}).items():
   for k in INCL[mask][p]:fc[k]+=n
  for i,P in D.items():
   seen=Counter()
   for p,n in P.items():
    for k in INCL[mask][p]:seen[k]+=n
   for k,n in seen.items():
    if n+fc[k]>1:bad.add(i)
    else:oc[k].append(i)
  for r in oc:
   if len(r)>1:rows.add((tuple(sorted(r)),1))
 rr={tuple(i for i in row if i not in bad) for row,b in rows}
 return {r for r in rr if len(r)>1},bad

@lru_cache(32768)
def cert_cache(edges,x,L):return cert(edges,x,L)

def pressure_rows(F,V,edges,mask=None):
 # Exactly the same conservative floor/ceiling as Fraction row(), but use
 # a common positive integer denominator for all masses in each pressure row.
 ts=Counter(map(typ,V));fs=list(map(typ,F));vt=list(map(typ,V));p=[];scale=10**8
 B=max([1]+[t[1] for t in fs]+[t[1] for t in ts]);E=tuple(tuple(r) for r in edges)
 for L in (7,8,9,10):
  for x in [Q('0.64'),Q('0.65'),Q('0.67'),Q('0.675'),Q('0.70'),Q('0.75'),Q('0.84')]:
   y=cert_cache(E,x,L);a,b=x.numerator,x.denominator;c,d=y.numerator,y.denominator
   den=b**5*d**B;den2=den*den
   am=[a**i*b**(5-i) for i in range(6)];bm=[c**i*d**(B-i) for i in range(B+1)]
   fL=[0]*6;fR=[0]*6;uL=[0]*6;uR=[0]*6;fm=0
   for i,j,l,r in fs:
    w=am[i]*bm[j];fm+=w;fL[l]+=w;fR[r]+=w
   mass={t:am[t[0]]*bm[t[1]] for t in ts}
   for (i,j,l,r),n in ts.items():w=mass[i,j,l,r]*n;uL[l]+=w;uR[r]+=w
   tail=lambda v,k:sum(v[max(0,L-k+1):]);Dff=sum(fL[i]*tail(fR,i) for i in range(6))
   pp={t:scale*w*(2*den-2*tail(fR,t[2])-2*tail(fL,t[3])-tail(uR,t[2])-tail(uL,t[3]))//(2*den2) for t,w in mass.items()}
   rhs=-(-(scale*((den-fm)*den+Dff))//den2)
   p.append(({i:pp[t] for i,t in enumerate(vt)},rhs))
 return p
