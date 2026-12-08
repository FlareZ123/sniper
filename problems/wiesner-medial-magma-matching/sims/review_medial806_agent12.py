# Independent reconstruction of frozen q=5 assignment and overlap using integer indices.
from itertools import product
from collections import Counter
q=5
A=list(product(range(5),repeat=4))
def canonical(v):
 return tuple(x*pow(next(t for t in v if t),3,5)%5 for x in v)
P=sorted({canonical(v) for v in A if any(v)})
U=sorted({canonical(v) for v in product(range(5),repeat=2) if any(v)})
D=[u+tuple(t*x%5 for x in u) for t in range(5) for u in U]+[(0,0)+u for u in U]
def annih(v,l):return sum(x*y for x,y in zip(v,l))%5==0
adj=[[5*j+k for j,l in enumerate(D) if annih(v,l) for k in range(5)] for v in P]
# Recursive search of alternating paths via matched right slots; explicit capacities.
owner=[-1]*180
def insert(i,visited):
 for s in adj[i]:
  if s in visited:continue
  visited.add(s)
  if owner[s]==-1 or insert(owner[s],visited):owner[s]=i;return True
 return False
assert all(insert(i,set()) for i in range(len(P)))
assign={P[i]:s//5 for s,i in enumerate(owner) if i>=0};assert len(assign)==156
load=Counter(assign.values());assert max(load.values())<=5
for v,j in assign.items():assert annih(v,D[j])
# Full exact finite operation independent of derived projective overlap formula.
N=806;M=625;B=N-M
T=[[0]*N for _ in range(N)]
for i,j in product(range(N),repeat=2):
 if i>=M and j>=M:z=0
 elif i>=M:z=i-M
 elif j>=M:z=j-M
 elif i==j:z=0
 else:
  v=canonical(tuple((x-y)%5 for x,y in zip(A[i],A[j])))
  f=assign[v];z=1+5*f+sum(x*y for x,y in zip(A[i],D[f]))%5
 T[i][j]=z
assert all(0<=z<B for row in T for z in row)
assert all(T[i][j]==T[j][i] for i,j in product(range(N),repeat=2))
assert all(T[i][j]==0 for i,j in product(range(M,N),repeat=2))
H=[[row.count(z) for z in range(B)] for row in T]
mx=[(-1,None)]*3
for i in range(N):
 for j in range(i+1,N):
  z=T[i][j];a=H[i];b=H[j]
  # The removed operands are in exactly the same fiber. Direct subtraction at that coordinate.
  r=sum(min(a[k]-(k==z),b[k]-(k==z)) for k in range(B))
  t=(i>=M)+(j>=M)
  if r>mx[t][0]:mx[t]=(r,(i,j))
assert max(x[0] for x in mx)==389
print('PASS',len(P),len(D),max(load.values()),mx, 'row pairs',N*(N-1)//2)
