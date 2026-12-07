from itertools import combinations, permutations, product
from collections import defaultdict
import sys,re
def rank(a):
 b={}
 for x in a:
  while x:
   i=x.bit_length()-1
   if i in b:x^=b[i]
   else:b[i]=x;break
 return len(b)
def crossreps(k):
 if k==2:return [(3,3)]
 n=1<<k;ev=[i for i in range(1,n) if i.bit_count()%2==0]
 candidates=set()
 for a in combinations(ev,k-1):
  x=0
  for y in a:x^=y
  if x>a[-1] and rank(a)==k-1:candidates.add(a+(x,))
 transforms=[[sum(((x>>i&1)<<j) for i,j in enumerate(p)) for x in range(n)] for p in permutations(range(k))]
 reps=[]
 while candidates:
  a=min(candidates);reps.append(a)
  candidates.difference_update(tuple(sorted(f[x] for x in a)) for f in transforms)
 return reps
def adjacency(w,n):
 p=[[] for _ in range(n)]
 for i,v in enumerate(w):p[v].append(i)
 assert all(len(q)==2 for q in p)
 A=[0]*n
 for i,(a,b) in enumerate(p):
  for j,(c,d) in enumerate(p[:i]):
   if (a<c<b)!=(a<d<b):A[i]^=1<<j;A[j]^=1<<i
 return A
def components(A,U):
 out=[]
 while U:
  W=U&-U; V=0
  while W:
   V|=W;Y=0
   for i in range(len(A)):
    if W>>i&1:Y|=A[i]
   W=Y&U&~V
  U^=V;out.append(V)
 return out
def arc_words(A,order,vertices):
 d=len(order);gap=[[] for _ in range(d+1)];free=[]
 for v in vertices:
  P=[i for i,u in enumerate(order) if A[v]>>u&1]
  if not P:free.append(v)
  elif P!=list(range(P[0],P[-1]+1)):return
  else:gap[P[0]].append(v);gap[P[-1]+1].append(v)
 for pos in product(range(d+1),repeat=len(free)):
  G=[a.copy() for a in gap]
  for v,p in zip(free,pos):G[p]+=[v,v]
  for choices in product(*(set(permutations(a)) for a in G)):
   word=[]
   for i,a in enumerate(choices):
    word.extend(a)
    if i<d:word.append(order[i])
   p={v:[i for i,x in enumerate(word) if x==v] for v in vertices}
   if all(((a<c<b)!=(a<e<b))==bool(A[v]>>u&1) for v,(a,b) in p.items() for u,(c,e) in p.items() if u<v):yield word
def circle(A):
 n=len(A);v=min(range(n),key=lambda i:A[i].bit_count());N=[i for i in range(n) if A[v]>>i&1];U=((1<<n)-1)^A[v]^(1<<v);cc=components(A,U)
 for order in permutations(N):
  before={u:0 for u in order}
  for i,u in enumerate(order):
   for w in order[i+1:]:before[w if A[u]>>w&1 else u]+=1
  if set(before.values())!=set(range(len(N))):continue
  second=tuple(sorted(N,key=before.get))
  assert all((second.index(u)<second.index(w))==bool(A[u]>>w&1) for i,u in enumerate(order) for w in order[i+1:])
  for mask in range(1<<len(cc)):
   if cc and mask&1:continue
   P=0
   for i,c in enumerate(cc):
    if mask>>i&1:P|=c
   L=[i for i in range(n) if P>>i&1];R=[i for i in range(n) if (U^P)>>i&1]
   for a in arc_words(A,order,L):
    for b in arc_words(A,second,R):
     w=[v]+a+[v]+b
     assert adjacency(w,n)==A
     return w
 return None
def parse(line):
 return list(map(int,re.search(r'A=([0-9,]+)',line)[1].strip(',').split(','))),int(re.search(r'p=(\d+)',line)[1]),int(re.search(r'q=(\d+)',line)[1])
def canonical(A,p,q):
 k=len(A)//2;n=2*k;C=[a&(((1<<n)-1)^((1<<k)-1)) if i<k else a&((1<<k)-1) for i,a in enumerate(A)]
 assert all(a.bit_count()==2 for a in C)
 best=None
 for i in range(n):
  for j in range(n):
   if not C[i]>>j&1:continue
   w=[i,j]
   while len(w)<n:
    w.append((C[w[-1]]^(1<<w[-2])).bit_length()-1)
   assert len(set(w))==n
   S=tuple(sum(((A[u]>>v&1)<<j) for j,v in enumerate(w)) for u in w)+tuple(sorted([w.index(p),w.index(q)]))
   if best is None or S<best:best=S
 return best
def lc(A,v):
 B=A.copy();N=A[v]
 for u in range(len(A)):
  if N>>u&1:B[u]^=N^(1<<u)
 return B
def lit(A,p,q):
 n=len(A);full=(1<<n)-1;O=[]
 for W in range(1<<n):
  z=0
  for i in range(n):
   if W>>i&1:z^=A[i]
  O.append(z&W)
 t=O[full]^(1<<p)^(1<<q)
 for W in range(1,1<<n,2):
  U=full^W
  if not U:continue
  v=U&-U;Y=U
  while Y:
   if Y&v and O[W]^O[Y]^O[U^Y]==t:return False
   Y=(Y-1)&U
 return True
if __name__=='__main__':
 if sys.argv[1]=='reps':
  for a in crossreps(int(sys.argv[2])):print(*a)
 elif sys.argv[1]=='audit':
  lines=open(sys.argv[2]).readlines()
  a=[parse(l) for l in lines if 'split=0' in l]
  assert len(a)==40
  groups=defaultdict(list)
  for A,p,q in a:
   assert lit(A,p,q)
   w=circle(A);assert w is not None
   groups[canonical(A,p,q)].append((A,p,q,w))
  assert sorted(map(len,groups.values()))==[10,10,20]
  print('all literal negative and circles',len(a),'classes',len(groups),'sizes',[len(v) for v in groups.values()])
  for key,g in groups.items():
   A,p,q,w=g[0];print('representative',A,p,q,w)
   print('LC classes',[list(groups).index(canonical(B,p,q)) for B in [A,lc(A,p),lc(A,q),lc(lc(A,p),q)]])
  print('full log final',lines[-1].strip())
