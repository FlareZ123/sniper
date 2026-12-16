# Canonicalize marked pencils of the residual normalized 12-point geometries.
from itertools import combinations
from collections import Counter
import sys
q=17
PG=[(1,x,y) for x in range(q) for y in range(q)]+[(0,1,y) for y in range(q)]+[(0,0,1)]
def norm(x):
 c=next((v for v in x if v),None)
 return tuple(v*pow(c,-1,q)%q for v in x) if c else None
def cross(a,b):return tuple((a[(i+1)%3]*b[(i+2)%3]-a[(i+2)%3]*b[(i+1)%3])%q for i in range(3))
def dot(a,b):return sum(x*y for x,y in zip(a,b))%q
def pencil(B,P,G,H):
 # choose G,H as the zero and infinity rays, so their images are marked 0,17.
 A=cross(P,G); C=cross(P,H)
 e=[0]*18
 for R in B:
  if R==P:continue
  a,b=dot(A,R),dot(C,R)
  assert a and b
  e[a*pow(b,-1,q)%q]+=1
 out=[]
 for k in range(1,q):
  for rev in [False,True]:
   f=[0]*18
   for t in range(1,q):f[k*(pow(t,-1,q) if rev else t)%q]=e[t]
   out.append(tuple(f))
 return min(out)
def get_cases(path):
 sets=set()
 for l in open(path):
  k,K,hi,ha,*a=map(int,l.split()); B=[(1,x%q,x//q) for x in a]+[(0,1,d) for d in range(q) if K>>d&1]+([(0,0,1)] if K>>17&1 else [])
  sets.add(tuple(sorted(B)))
 cases=set();config=[]
 for B in sorted(sets):
  lines={norm(cross(x,y)) for x,y in combinations(B,2)}
  free=[x for x in PG if all(dot(x,y) for y in lines)]
  stars={P:len({norm(cross(P,R)) for R in B if R!=P}) for P in B}
  for G,H in combinations(free,2):
   L=cross(G,H);high=[P for P,c in stars.items() if c>5]
   if any(dot(P,L) for P in high):continue
   local=set()
   for P in B:
    if dot(P,L)==0:continue
    E=pencil(B,P,G,H);local.add(E);cases.add(E)
   config.append(local)
 return sorted(cases),config,sets
if __name__=='__main__':
 cases,config,sets=get_cases(sys.argv[1]); print('sets',len(sets),'good pairs',len(config),'marked profiles',len(cases),file=sys.stderr)
 for e in cases:print(*e,0,17)
 if len(sys.argv)>2:
  res=[bool(int(l.split()[1])) for l in open(sys.argv[2])];assert len(res)==len(cases)
  yes={e for e,a in zip(cases,res) if a};surv=[x for x in config if x<=yes];print('survivors',len(surv),'profiles feasible',len(yes),file=sys.stderr)
