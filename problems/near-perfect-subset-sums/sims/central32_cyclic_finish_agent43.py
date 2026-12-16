# Terminal exact incidence certificates for Central32Cyclic43.cpp.
from math import comb,prod
N=comb(64,32); C=N//42
P=[3,7,11,17,19,37,41,43,47,53,59,61]
assert N==2*9*49*prod(P[2:])
def incidence(n):
 d=len(n);f=[[0]*d for _ in range(33)];f[0][0]=1
 for i,c in enumerate(n):
  for _ in range(c):
   for k in range(32,0,-1):f[k]=[x+f[k-1][(j-i)%d] for j,x in enumerate(f[k])]
 assert set(f[32])=={N//d}
 I=[i for i,x in enumerate(n) if x];D=[]
 for i in I:
  e=f[0][:]
  for k in range(1,32):e=[x-e[(j-i)%d] for j,x in enumerate(f[k])]
  D.append([e[(y-i)%d] for y in range(d)])
 return I,list(map(list,zip(*D)))
def solve(D,p,h):
 a=[[x%p for x in row]+[b%p] for row,b in zip(D,h)];r=0;m=len(a[0])-1;piv=[]
 for j in range(m):
  k=next((k for k in range(r,len(a)) if a[k][j]),None)
  if k is None:continue
  a[r],a[k]=a[k],a[r];u=pow(a[r][j],-1,p);a[r]=[x*u%p for x in a[r]]
  for i in range(len(a)):
   if i!=r and a[i][j]:c=a[i][j];a[i]=[(x-c*y)%p for x,y in zip(a[i],a[r])]
  piv.append(j);r+=1
 if any(row[-1] for row in a[r:]):return None
 part=[0]*m
 for i,j in enumerate(piv):part[j]=a[i][-1]
 assert all(sum(x*y for x,y in zip(row,part))%p==b%p for row,b in zip(D,h))
 return part
def profile(b):
 u=[3]*21;u[0]=7
 for i in [3,6,12]:u[i]=2
 return [b[i%21] if i%2 else u[i%21]-b[i%21] for i in range(42)]
def rhs(n,I,D,p):
 h=[(C*(y%p)-sum(x*n[i]*(i%p) for x,i in zip(row,I)))%(p*p) for y,row in enumerate(D)]
 assert all(x%p==0 for x in h)
 return h
# Derive the C9 escape identity by checking exact incidence differences.
I,D=incidence([8]+[7]*8);assert I==list(range(9))
for x,z in [(1,4),(4,7),(7,1)]:
 w=[int(i==z)-int(i==(-z)%9)-int(i==x)+int(i==(-x)%9)-int(i==3)+int(i==6) for i in I]
 v=[D[5*z%9][i]-D[5*x%9][i]-D[15%9][i]+D[0][i] for i in I]
 assert v==[20*t for t in w],(x,z,v,w)
print('all three exact C9 incidence rows PASS')
import sys
brows=[list(map(int,l.split())) for l in open(sys.argv[1])]
assert len(brows)==17
passed=[]
for j,b in enumerate(brows):
 n=profile(b);I,D=incidence(n)
 h=rhs(n,I,D,7);part=solve(D,7,[x//7 for x in h])
 if part is None:
  # Direct inconsistency witness in the left kernel.
  w=solve([*list(zip(*D)),[x//7 for x in h]],7,[0]*len(I)+[1]);assert w is not None
  assert sum(x*y for x,y in zip(w,h))%49==7
  print('C49 inconsistency',j,flush=True)
  continue
 passed.append(j)
 A,Z=[8,16],[2,22];k=sum(n[i] for i in A)
 assert 0<k==sum(n[i] for i in Z)<=32
 assert sum(n[i]*i for i in A)%42==sum(n[i]*i for i in Z)%42
 w0=[int(i in A)-int(i in Z) for i in I]
 for p in P:
  w=solve(list(zip(*D)),p,w0);assert w is not None
  if p in [3,7]:
   h=rhs(n,I,D,p)
   assert (sum(x*n[i]*(i%p) for i,x in zip(I,w0))+sum(x*y for x,y in zip(w,h)))%(p*p)==0
 print('actual collision',j,A,Z,'size',k,flush=True)
print('C49 compatible',passed);assert passed==[1,2]
