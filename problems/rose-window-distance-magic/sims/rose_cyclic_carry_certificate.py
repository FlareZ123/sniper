# Exact linked carry rank test on the complete C++ PAIR/RAW census.
import sys,collections
from itertools import product
from math import gcd
import sympy as sp
H=[[[2*(i==j) for j in range(4)] for i in range(4)],[[-1,-1,1,-1],[1,-1,1,1],[-1,-1,-1,1],[1,-1,-1,-1]],[[-1,1,-1,1],[-1,-1,-1,-1],[1,1,-1,-1],[-1,1,1,-1]]]
labels=list(range(-47,48,2))
def rep(x):return (x+47)%96-47
def frames(v):return tuple(tuple(sum(x*y for x,y in zip(row,v))//2 for row in h) for h in H)
def tile(v,C):return tuple((C if i<2 else -C)+q*x for i,x in enumerate(v) for q in (-1,1))
raw=collections.defaultdict(list)
pairs=[]
for l in sys.stdin:
 tag,*fields=l.split();v=list(map(int,fields))
 if tag=='PAIR':pairs.append(v)
 elif tag=='RAW':
  s,i,*w=v;raw[s,i].append(tuple(w))
 else:raise ValueError(tag)
assert len(pairs)==4 and len(raw)==8 and all(len(a)==128 for a in raw.values())
for i,v in enumerate(pairs):
 F=tuple(tuple(v[2+4*j:6+4*j]) for j in range(6));c1,c2=v[-2:];C=tuple((c1>>(6*j)&63)*2+(j==0) for j in range(3))+tuple((c2>>(6*j)&63)*2+(j==0) for j in range(3))
 slots={}; masks=[]
 for t,(a,Ct) in enumerate(zip(F,C)):
  m=set()
  for j,d in enumerate(a):
   e=1 if j<2 else -1
   for q in (-1,1):
    z=rep(e*Ct+q*d);assert z not in slots;slots[z]=(t,e);m.add(z)
  masks.append(m)
 assert len(slots)==48
 Q=[]
 for l in labels:
  row=[0]*24
  for g,a in enumerate((l,-l,rep(l+48),rep(-l+48))):
   t,e=slots[a];row[g*6+t]=e
  Q.append(row)
 variants=[]
 for s in (0,1):
  D={}
  for w in raw[s,v[s]]:
   FF=frames(w);opts=[]
   for t,a in enumerate(FF):
    opts.append([(j,CC) for j in ([s*3] if t==0 else [s*3+1,s*3+2]) for CC in range(1-a[0]%2,96,2) if {rep(x) for x in tile(a,CC)}==masks[j]])
   count=0
   for config in product(*opts):
    if len(set(j for j,cc in config))!=3:continue
    count+=1;S={}
    for t,(j,cc) in enumerate(config):
     signs=set()
     for k,d in enumerate(FF[t]):
      for q in (-1,1):
       z=rep((cc if k<2 else -cc)+q*d);assert z not in S;S[z]=[q*x for x in H[t][k]]; signs.add((1 if k<2 else -1)*slots[z][1])
     assert len(signs)==1,(i,s,w,config,t,signs)
    B=tuple(tuple(S.get(l,(0,0,0,0))) for l in labels)
    key=tuple(tuple(r) for r in sp.Matrix(B).T.rref()[0].tolist())
    D.setdefault(key,(w,config,B))
   assert count>0,(i,s,w,opts)
  assert len(D)==1;variants.append(list(D.values()));print('case',i,'side',s,'variants',len(D),flush=True)
 freq=collections.Counter()
 for (v0,c0,A),(v1,c1,B) in product(*variants):
  for u in range(1,48,2):
   if gcd(u,96)!=1:continue
   target=[rep(u*l) for l in labels]
   M=[q+[1 if b>0 else -1]+list(a)+list(z) for q,a,z,b in zip(Q,A,B,target)]
   m=sp.Matrix(M);x=m.rank();y=m.row_join(sp.Matrix(target)).rank();freq[x,y]+=1;assert y==x+1
 assert freq==collections.Counter({(29,30) if i<2 else (31,32):16})
 print('case',i,'unit ranks',freq,'potential survivors',0,flush=True)
