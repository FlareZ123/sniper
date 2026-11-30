from itertools import product
from collections import Counter,defaultdict
q=5
M=[(a,b,c,(-a)%q) for a,b,c in product(range(q),repeat=3)]
idx={m:i for i,m in enumerate(M)}
N=len(M)
def mul(A,B):
 a,b,c,d=A;e,f,g,h=B
 return ((a*e+b*g)%q,(a*f+b*h)%q,(c*e+d*g)%q,(c*f+d*h)%q)
def tr(A):return (A[0]+A[3])%q
G=[]
for g in product(range(q),repeat=4):
 a,b,c,d=g;det=(a*d-b*c)%q
 if det==0 or next(x for x in g if x)!=1:continue
 inv=pow(det,-1,q);gi=tuple(inv*x%q for x in (d,-b,-c,a))
 G.append(tuple(idx[mul(mul(g,A),gi)] for A in M))
assert len(G)==120 and len(set(G))==120
B=[[tr(mul(A,B)) for B in M] for A in M]
C=[[mul(A,B) for B in M] for A in M]
seen=bytearray(N**3);fib=Counter();classes=defaultdict(list);total=0;hist=Counter()
for i in range(N):
 for j in range(N):
  for k in range(N):
   t=(i*N+j)*N+k
   if seen[t]:continue
   orbit={(g[i]*N+g[j])*N+g[k] for g in G}
   for z in orbit:assert not seen[z];seen[z]=1
   total+=1;hist[len(orbit)]+=1
   p=(B[i][i],B[j][j],B[k][k],B[i][j],B[i][k],B[j][k],tr(mul(C[i][j],M[k])))
   fib[p]+=1
   classes[p].append((i,j,k))
assert all(seen)
print('orbits',total,'profiles',len(fib),'fiber_hist',sorted(Counter(fib.values()).items()),'orbit_hist',sorted(hist.items()))
maxv=max(fib.values());maxkeys=[p for p,v in fib.items() if v==maxv]
assert maxv==32 and maxkeys==[(0,)*7]
print('max',maxv,'unique profile',maxkeys)
N0=(0,1,0,0)
reps=[(0,0,0)]+[v for v in product(range(q),repeat=3) if any(v) and next(x for x in v if x)==1]
assert len(reps)==32
print('canonical zero profile reps',reps)
canonical=[]
for v in reps:
 i,j,k=[idx[tuple(x*y%q for y in N0)] for x in v]
 canonical.append(min((g[i]*N+g[j])*N+g[k] for g in G))
assert len(set(canonical))==32 and set(canonical)=={(i*N+j)*N+k for i,j,k in classes[(0,)*7]}
