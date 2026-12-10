"""Global r=12 concurrent obstruction. Feed normalized covered shapes from
Pencil12ConcurrentLocal31.cpp. Exact modular coefficient and interpolation tests.
"""
from collections import defaultdict, Counter
from itertools import combinations, product
from functools import reduce
import sys
p=17
def prod(a):
 r=1
 for z in a:r=r*z%p
 return r
def conv(f,g):return [sum(f[i]*g[(j-i)%16] for i in range(16))%p for j in range(16)]
def powers(f,n):
 a=[None,f]
 for j in range(2,n+1):a.append(conv(a[-1],f))
 return a
D=defaultdict(list)
for l in open(sys.argv[1]):
 v=list(map(int,l.split())); k=v[0]; a=[0]*16
 assert len(v)==k+1 and v[-1]==1 and 1<=k<=10
 for i,c in enumerate(v[1:],1):a[-i]=c
 D[k].append(a)
assert {k:len(v) for k,v in D.items()}=={3:9,5:24,7:13,8:65,9:268,10:2448}
assert all(len({tuple(f) for f in fs})==len(fs) for fs in D.values())
G=[];types=[];inds=defaultdict(list);zero=set();local=Counter()
reps={1:{1},2:{1,3},4:{1,2,3,6}}
for l,R in reps.items():
 assert len({a*pow(x,l,p)%p for a in R for x in range(1,17)})==16
 assert len(R)==l
for K,fs in D.items():
 for f in fs:
  ps=powers(f,5);l=next((j for j in range(1,6) if ps[j][6]),0);local[K,l]+=1
  if not l:zero.add(tuple(f));continue
  assert l in reps
  g=f.copy();g[0]=(-ps[l+1][6]*pow((l+1)*ps[l][6],-1,p))%p
  q=powers(g,l+1);assert q[l+1][6]==0
  g[1]=(-q[l+1][7]*pow((l+1)*q[l][6],-1,p))%p
  q=powers(g,9);assert q[l+1][6]==q[l+1][7]==0
  for C in range(1,17):
   idx=len(G);G.append([[c*pow(C,j,p)%p for c in q[j]] if j else None for j in range(10)]);types.append((K,l))
print('local first-nonzero e6 counts:',sorted(local.items()),flush=True)
# The all-zero e6 shapes equal two pure powers and the A48 middle family.
expected=set()
for e in (9,13):
 f=[0]*16;f[e]=1;expected.add(tuple(f))
Rstar=[1,1,8,9,10,3,4,1]
for a in range(p):
 for R in ([1,a]+[0]*6,[c*a**j%p for j,c in enumerate(Rstar)]):expected.add(tuple([0]*8+R))
assert zero==expected and len(zero)==35
for w in range(1,17):
 for i,q in enumerate(G):
  l=types[i][1];key=tuple(q[j][6]*pow(w,-1,p)%p for j in range(1,6))
  if key[l-1] not in reps[l]:continue
  inds[w,key].append(i)
keys={w:{k for a,k in inds if a==w} for w in range(1,17)}
assert all(len(v)==1010 for v in keys.values())
# Vector interpolation: coefficients at e require degree <=e-6 in slope.
# Group identical vectors; selecting one vector at each of k+1 slopes determines
# all other values and retains precisely compatible local profiles.
def stage(ts,ws,fits,e):
 k=e-6;order=sorted(range(12),key=lambda j:len(fits[j]));a=order[:k+1]
 maps=[]
 for w,opts in zip(ws,fits):
  m=defaultdict(list)
  for i in opts:
   v=tuple(G[i][j][e]*pow(w,-1,p)%p for j in range(1,e))
   m[v].append(i)
  maps.append(m)
 L={i:[prod((ts[i]-ts[h])*pow(ts[j]-ts[h],-1,p)%p for h in a if h!=j) for j in a] for i in order[k+1:]}
 for vs in product(*(maps[j] for j in a)):
  new=[None]*12
  for j,v in zip(a,vs):new[j]=maps[j][v]
  for i in order[k+1:]:
   z=tuple(sum(l*v for l,v in zip(L[i],vv))%p for vv in zip(*vs))
   if z not in maps[i]:break
   new[i]=maps[i][z]
  else:yield new
ct=Counter();res=[]
for ts in combinations(range(2,17),12):
 ws=[pow(prod((t-u)%p for u in ts if t!=u),-1,p) for t in ts]
 for key in set.intersection(*(keys[w] for w in set(ws))):
  l=next(j for j in range(1,6) if key[j-1]);ct[6,l]+=1
  for new in stage(ts,ws,[inds[w,key] for w in ws],7):
   ct[7,l]+=1
   for new2 in stage(ts,ws,new,8):
    ct[8,l]+=1;res.append((ts,ws,key,new2))
assert ct=={(6,1):54630,(6,2):16110,(6,4):10,(7,1):11410,(7,2):1150,(7,4):960,(8,2):60}
assert sum(__import__('math').prod(map(len,x[3])) for x in res)==245760
print('nonzero e6 global profile counts:',sorted(ct.items()),flush=True)
assert not any(True for ts,ws,key,fits in res for new in stage(ts,ws,fits,9))
print('nonzero e6: zero survivors at e9',flush=True)
# All-zero e6 cases: middle cubic identity or all inverse cubic.
def fit(x,y,k):
 a=x[:k+1];b=y[:k+1]
 for t,z in zip(x[k+1:],y[k+1:]):
  if sum(b[i]*prod((t-a[j])*pow(a[i]-a[j],-1,p)%p for j in range(len(a)) if j!=i) for i in range(len(a)))%p!=z:return False
 return True
mid=cub=0
for ts in combinations(range(2,17),12):
 ws=[pow(prod((t-u)%p for u in ts if t!=u),-1,p) for t in ts]
 for L in [(1,0,0)]+[(a,1,0) for a in range(p)]+[(a,b,1) for a,b in product(range(p),repeat=2)]:
  ls=[(L[0]+L[1]*t+L[2]*t*t)%p for t in ts];x=[t for t,l in zip(ts,ls) if l];y=[w*w*l**4%p for w,l in zip(ws,ls) if l]
  mid+=1;assert not fit(x,y,4),(ts,L)
 for Q in [(1,0)]+[(a,1) for a in range(p)]:
  qs=[(Q[0]+Q[1]*t)%p for t in ts]
  if 0 in qs:continue
  y=[w**5*q**6%p for w,q in zip(ws,qs)]
  cub+=1;assert not fit(ts,y,4),(ts,Q)
assert (mid,cub)==(139685,2730)
print('all-zero e6 middle',mid,'inverse cubic',cub,'survivors 0; ordinary split only')
