from itertools import product,combinations
from random import Random
V=list(product(range(3),repeat=5)); ids={v:i for i,v in enumerate(V)}
D=[(1,0,0,0,0),(1,1,0,0,2),(2,2,1,0,1),(1,0,2,1,0),(0,0,2,1,2),(0,1,2,0,0),(0,0,1,0,1),(2,0,0,2,1),(2,2,1,2,0),(0,1,0,1,2),(0,2,0,2,0)];D=D+[tuple(-x%3 for x in d) for d in D]
N=[sum(1<<ids[tuple((x+y)%3 for x,y in zip(v,d))] for d in D) for v in V];n=len(V); ALL=(1<<n)-1

def vs(S):
 while S:
  v=(S&-S).bit_length()-1; S&=S-1; yield v

assert len(set(D)) == 22
for u,v in combinations(range(243),2):
 assert (N[u]&N[v]).bit_count()==1+(not (N[u]>>v&1))
for k in range(1,5):
 for ds in combinations(D[:11],k):
  for cs in product((1,2),repeat=k):
   assert any(sum(c*v[i] for c,v in zip(cs,ds))%3 for i in range(5))
print('SRG and short-relation checks passed',flush=True)

def add(a,b):return tuple((x+y)%3 for x,y in zip(a,b))
def sub(a,b):return tuple((x-y)%3 for x,y in zip(a,b))
def dotlin(c,B):return tuple(sum(ci*v[i] for ci,v in zip(c,B))%3 for i in range(5))
def basis_coords(B):
 return {dotlin(c,B):c for c in product(range(3),repeat=5)}
cycs={}
for a in vs(N[0]):
 for b in vs(N[a]&~(N[0]|1)):
  for c in vs(N[b]&~(N[a]|N[0]|(1<<a)|1)):
   for d in vs(N[c]&N[0]&~(N[a]|N[b]|(1<<a)|(1<<b))):
    cycs[tuple(sorted((0,a,b,c,d)))]=(0,a,b,c,d)
base=tuple([0,10,3,33,110]);A=[sub(V[y],V[x]) for x,y in zip(base,base[1:]+base[:1])];assert A[-1]==dotlin([2]*4,A[:4]);Dset=set(D)
for q in D:
 C=basis_coords(A[:4]+[q])
 if len(C)==243:break
else:raise AssertionError
Dcoords=[C[d] for d in D];nfail=0;ok=0;reps=[];maps=[]
def translate(c,t):return tuple(sorted(ids[sub(V[v],V[t])] for v in c))
for cyc in cycs:
 if cyc!=min(translate(cyc,t) for t in cyc):continue
 reps.append(cyc)
for cyc in reps:
 order=cycs[cyc];B=[sub(V[y],V[x]) for x,y in zip(order,order[1:]+order[:1])]
 hit=False
 for orient in (B,list(map(lambda v:tuple(-x%3 for x in v),reversed(B)))):
  for i in range(5):
   R=orient[i:]+orient[:i]
   assert R[-1]==dotlin([2]*4,R[:4])
   for q in D:
    T=R[:4]+[q]
    if {dotlin(c,T) for c in Dcoords}==Dset:
     hit=True;break
   if hit:break
  if hit:break
 if not hit:nfail+=1;print('not mapped',cyc,flush=True)
 else:
  ok+=1
  maps.append(tuple(ids[dotlin(C[v],T)] for v in V))
print('cycles with 0',len(cycs),'translation representatives',len(reps),'mapped',ok,'failed',nfail,flush=True)
assert nfail==0 and len(cycs)==7920 and len(maps)==1584
pairs=[(a,b) for a,b in combinations(range(1,243),2) if not N[a]>>b&1]
idx={p:i for i,p in enumerate(pairs)};pa=list(range(len(pairs)));size=[1]*len(pairs)
def find(a):
 while a!=pa[a]:pa[a]=pa[pa[a]];a=pa[a]
 return a
def merge(a,b):
 a,b=find(a),find(b)
 if a==b:return
 if size[a]<size[b]:a,b=b,a
 pa[b]=a;size[a]+=size[b]
rng=Random(81);rng.shuffle(maps)
for m in maps[:20]:
 for i,(a,b) in enumerate(pairs):merge(i,idx[tuple(sorted((m[a],m[b])))])
reps={}
for i,p in enumerate(pairs):
 root=find(i)
 if root not in reps:reps[root]=p
print('nonedge orbit reps',[(p,size[root]) for root,p in reps.items()])

# Exact constraint search, with a missing vertex prescribed.
common=[[N[u]&N[v] for v in range(243)] for u in range(243)]
nodes=0; maxdepth=0
def solve(S,F,depth=0):
 global nodes,maxdepth
 nodes+=1; maxdepth=max(maxdepth,depth)
 while True:
  ns,nf=S,F
  for u in vs(S):
   for v in vs(ALL&~(F|(1<<u))):
    z=common[u][v]
    if z&S: continue
    rem=z&~F
    if not rem:
     if S>>v&1:return False
     nf|=1<<v
    elif S>>v&1 and rem.bit_count()==1:ns|=rem
  if ns&nf:return False
  if ns==S and nf==F:break
  S,F=ns,nf
 scores=[0]*243;todo=[]
 for u,v in combinations(vs(S),2):
  z=common[u][v]
  if z&S:continue
  rem=z&~F
  assert rem.bit_count()==2
  a,b=vs(rem);todo.append((a,b));scores[a]+=1;scores[b]+=1
 if not todo:return True
 a,b=max(todo,key=lambda ab:scores[ab[0]]+scores[ab[1]])
 if scores[a]<scores[b]:a,b=b,a
 return solve(S|(1<<a),F,depth+1) or solve(S|(1<<b),F|(1<<a),depth+1)
S=sum(1<<v for v in base)
for v in vs(ALL&~S):assert not solve(S,1<<v)
print('238 excluded-vertex cases UNSAT; nodes',nodes,'maxdepth',maxdepth,flush=True)

# Explicit postorder losing-strategy certificates for the nine added-edge orbits.
CERT={
 (1, 2): "1,48,66,2;1,3,32,2;1,32,38,2;1,3,38,32;1,30,38,2;1,3,30,38;1,30,41,2;1,3,41,30;1,41,66,2;1,3,66,41;1,30,48,2;1,3,48,30;3,48,66,1;",
 (1, 3): "1,34,54,84;1,5,89,3;1,16,89,3;1,5,16,89;1,16,54,163;1,5,54,16;1,33,34,84;1,5,165,3;1,20,165,3;1,5,20,165;1,20,33,84;1,5,33,20;1,5,34,33;5,34,54,1;",
 (1, 9): "1,93,111,178;1,39,156,19;1,39,86,178;1,86,156,39;1,86,111,178;1,111,156,86;1,84,93,119;1,39,47,84;1,47,156,39;1,47,72,84;1,72,156,47;1,59,72,178;1,59,156,72;1,59,84,5;1,84,156,59;1,93,156,84;93,111,156,1;",
 (1, 10): "1,52,73,227;1,22,236,10;1,23,236,10;1,22,23,236;1,23,73,108;1,22,73,23;1,28,52,227;1,29,236,10;1,22,29,236;1,28,29,40;1,22,28,29;1,22,52,28;22,52,73,1;",
 (1, 12): "1,36,172,64;1,44,146,12;1,15,44,12;1,15,146,44;1,15,122,63;1,122,146,15;1,29,122,64;1,29,146,122;1,29,172,64;1,146,172,29;1,36,98,64;1,75,146,12;1,9,75,12;1,9,146,75;1,9,98,42;1,98,146,9;1,36,146,98;36,146,172,1;",
 (1, 13): "1,39,175,64;1,43,149,13;1,10,43,13;1,10,149,43;1,10,120,65;1,120,149,10;1,32,120,31;1,32,149,120;1,32,175,31;1,149,175,32;1,39,94,64;1,76,149,13;1,16,76,13;1,16,149,76;1,16,94,42;1,94,149,16;1,39,149,94;39,149,175,1;",
 (1, 14): "1,32,113,18;1,7,194,14;1,7,29,14;1,29,194,7;1,21,29,18;1,21,194,29;1,21,113,18;1,113,194,21;1,32,83,21;1,4,194,14;1,4,83,14;1,83,194,4;1,32,194,83;32,113,194,1;",
 (1, 32): "1,13,173,61;1,2,96,32;1,2,6,32;1,6,96,2;1,6,173,52;1,96,173,6;1,13,161,61;1,12,39,62;1,12,96,39;1,12,161,62;1,96,161,12;1,13,96,161;13,96,173,1;",
 (10, 16): "10,68,225,26;6,10,151,16;6,10,220,16;10,151,220,6;10,36,220,26;10,36,151,220;10,36,225,26;10,151,225,36;10,68,132,26;10,67,151,79;10,67,132,26;10,132,151,67;10,68,151,132;68,151,225,10;",
}
assert set(reps.values())==set(CERT)
for (a,b),data in CERT.items():
 H=[x&~1 for x in N];H[a]|=1<<b;H[b]|=1<<a
 lost=set()
 for row in data.strip(';').split(';'):
  *tr,r=map(int,row.split(','));tr=tuple(sorted(tr))
  assert all(1<=x<243 for x in (*tr,r)) and len(set((*tr,r)))==4
  for v in tr:
   if H[r]>>v&1:continue
   T=tuple(sorted((set(tr)-{v})|{r}));x,y,z=T
   assert H[x]&H[y]&H[z] or T in lost,(a,b,tr,r,T)
  lost.add(tr)
 assert all(H[x]>>y&1 for x,y in combinations(tr,2))
 print('edge',a,b,'losing triangle',tr,'certificate nodes',len(lost))
print('all nine edge-orbit certificates passed')
