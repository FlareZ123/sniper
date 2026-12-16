from itertools import product,combinations
from pathlib import Path
p=17;D=Path(__file__).parent
G=[]
for j in range(4):
 for lo in product(range(p),repeat=3-j):
  a,b,c,d=(*([0]*j),1,*lo)
  if (a*d-b*c)%p==0:continue
  # matrix on (x,y) is [d,c;b,a]
  g=tuple(p if (c*t+d)%p==0 else (a*t+b)*pow((c*t+d)%p,-1,p)%p for t in range(p))+(p if c==0 else a*pow(c,-1,p)%p,)
  G.append((g,(d,c,b,a)))
assert len(G)==4896

def canon(P):
 out=[]
 for x,y in set(P):
  Q=[((u-x)%p,(v-y)%p) for u,v in P]
  for u,v in set(Q)-{(0,0)}:
   s=pow(u if u else v,-1,p)
   out.append(tuple(sorted((s*x%p,s*y%p) for x,y in Q)))
 return min(out) if out else ((0,0),)*3

def mapP(P,M):
 a,b,c,d=M
 return canon(tuple(((a*x+b*y)%p,(c*x+d*y)%p) for x,y in P))
base={canon(((0,0),(1,d) if d<p else (0,1),(u,v))) for d in range(p+1) for u,v in product(range(p),repeat=2)}|{((0,0),)*3}
print('base',len(base))
seen=set();masks=[]
for x in combinations(range(2,p),4):
 I=(0,1,*x,p)
 if I in seen:continue
 masks.append(I);seen.update(tuple(sorted(g[i] for i in I)) for g,M in G)
print('masks',masks)
for I in masks:
 stab=[M for g,M in G if tuple(sorted(g[i] for i in I))==I]
 U=set(base);R=[]
 while U:
  P=min(U);R.append(P);U.difference_update(mapP(P,M) for M in stab)
 path=D/('neg3_'+'-'.join(map(str,I[2:-1]))+'.in');path.write_text(''.join(' '.join(str(v) for pt in P for v in pt)+'\n' for P in R))
 print(I,'stab',len(stab),'reps',len(R),flush=True)
