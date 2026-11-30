import itertools,collections,functools
X=range(27);F=(1<<27)-1
B=[sum(1<<j for j in X if sum(i//3**k%3!=j//3**k%3 for k in range(3))<=1) for i in X]
P=[]
for q in itertools.permutations(range(3)):
 for s in itertools.product(list(itertools.permutations(range(3))),repeat=3):
  P.append(tuple(sum(s[i][x//3**q[i]%3]*3**i for i in range(3)) for x in X))
assert len(set(P))==1296

def transform(a,p):return sum(1<<p[x] for x in X if a>>x&1)
def masks(k):
 for A in itertools.combinations(X,k):yield sum(1<<x for x in A),functools.reduce(int.__or__,(B[x] for x in A),0)

def reps(k):
 d=dict(masks(k));out=[]
 while d:
  a,b=d.popitem();out.append((a,b))
  for p in P:d.pop(transform(a,p),None)
 return out
D={k:list(masks(k)) for k in range(6)};R={k:reps(k) for k in range(5)}
print('reps',[(k,len(v)) for k,v in R.items()],flush=True)
# Verify the Hamming-ball volume bounds and all twin intersection tables.
assert [max(b.bit_count() for a,b in D[k]) for k in range(5)]==[0,7,14,21,23]
M={(2,2):[10,10,14],(2,3):[12,12,14],(3,3):[18,17,17,21],(3,4):[19,19,19,21],(4,4):[22,22,21,23,23]}
for (i,j),expected in M.items():
 h=[0]*(i+1)
 for a,u in R[i]:
  for b,v in D[j]:
   t=(a&b).bit_count();h[t]=max(h[t],(u&v).bit_count())
 assert h==expected,((i,j),h,expected)
P0=[tuple(map(int,l.split())) for l in open('rotation0_profiles.txt')]
assert len(P0)==642
A={(a,b):i+3 for i,(a,b) in enumerate((a,b) for a in range(3) for b in range(3) if a!=b)}
H=lambda k:7*k if k<=3 else 23 if k==4 else 27
cache={}
def pair(p,q):
 if p>q:return {(v,u,w) for u,v,w in pair(q,p)}
 if (p,q) not in cache:
  assert p<4
  T=set()
  for a,I in R[p]:
   for b,J in D[q]:
    U=F^(I|b);V=F^(J|a);T.add((U.bit_count(),V.bit_count(),(U&V).bit_count()))
  cache[p,q]=T
 return cache[p,q]

def feasible(p,q,r,t,s):
 for u,v,w in pair(p,q):
  a=max(0,u-r);b=max(0,v-t)
  if max(a,b,a+b-w)<=s:return True
 return False
I=[];stats=collections.Counter();ovstats=collections.Counter()
for i,p in enumerate(P0):
 a=sum(p[3:9]);d=sum(p[9:]);d1,d2=p[9:];tab=M.get((d1,d2));ov=0
 if tab:
  ov=next((k for k,h in enumerate(tab) if h>=27-a),None)
  if ov is None:stats['D impossible']+=1;continue
 ovstats[ov]+=1
 if any(H(p[z])+p[i0]+p[A[(i0,3-i0-j0)]]+p[A[(j0,i0)]]+d-ov<27 for (i0,j0),z in A.items()):stats['D union']+=1;continue
 ok=True
 for x in range(3):
  y,z=[i for i in range(3) if i!=x];p1,p2=p[A[x,y]],p[A[x,z]];r,t=p[A[y,x]],p[A[z,x]];s=p[x]+d-ov
  if not feasible(p1,p2,r,t,s):ok=False;break
 if not ok:stats['pair']+=1;continue
 I.append(i)
print('surviving',len(I),'excluded',stats,'min D overlaps',ovstats,flush=True)
assert len(I)==57
print('surviving D/A',collections.Counter((P0[i][9:],sum(P0[i][3:9])) for i in I),flush=True)
open('rotation0_survivors2.txt','w').write('\n'.join(map(str,I))+'\n')
print('pair tables',[(k,len(v)) for k,v in sorted(cache.items())],flush=True)
