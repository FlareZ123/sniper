"""Exact certificates for three integral Fano matrix units, plus partition tests.
No external dependencies. Matrices use columns as images of basis vectors.
"""
from itertools import product
from math import gcd

U0=(-1,-1,-1,1,0,1,1)
V0=(-1,0,1,0,-1,0,1)
U1=(-1,-1,0,0,1,1,0)
V1=(-1,0,1,0,0,0,0)
TERMS=(
 ((1,(1,5,3)),(-1,(4,5,3)),(1,(2,5,1)),(-1,(7,5,1)),(1,(3,5,2)),(-1,(6,5,2))),
 ((1,(1,4,2)),(-1,(5,4,2)),(1,(2,4,5)),(-1,(6,4,5))),
 ((1,(1,4,3)),(-1,(5,4,3)),(1,(2,4,3)),(-1,(6,4,3))),
)

def dot(a,b):return sum(x*y for x,y in zip(a,b))
def matvec(A,v):return tuple(dot(row,v) for row in A)
def outer(u,v):return tuple(tuple(x*y for y in v) for x in u)
def mm(A,B):return tuple(tuple(dot(row,col) for col in zip(*B)) for row in A)
def transpose(A):return tuple(zip(*A))
def perm(cols):
 return tuple((cols[0] if x&1 else 0)^(cols[1] if x&2 else 0)^(cols[2] if x&4 else 0) for x in range(1,8))
def dual_perm(cols):
 pp=perm(cols)
 assert sorted(pp)==list(range(1,8))
 dd=tuple(next(y for y in range(1,8) if all((y&pp[x-1]).bit_count()%2==(v&x).bit_count()%2 for x in range(1,8))) for v in range(1,8))
 return dd
def matrix(terms,dual):
 ps=[(sgn,(dual_perm if dual else perm)(cols)) for sgn,cols in terms]
 return tuple(tuple(sum(sgn for sgn,P in ps if P[j]==i+1) for j in range(7)) for i in range(7))
def ident(n):return tuple(tuple(int(i==j) for j in range(n)) for i in range(n))
def scale(a,A):return tuple(tuple(a*x for x in row) for row in A)
def add(A,B):return tuple(tuple(x+y for x,y in zip(a,b)) for a,b in zip(A,B))
def kron(A,B):return tuple(tuple(x*y for x in ar for y in br) for ar in A for br in B)
def kronvec(a,b):return tuple(x*y for x in a for y in b)

def cert():
 C=tuple(tuple(int(((i+1)&(j+1)).bit_count()%2==0) for j in range(7)) for i in range(7))
 assert mm(C,C)==add(scale(2,ident(7)),tuple((1,)*7 for _ in range(7)))
 assert sum(U0)==sum(U1)==sum(V0)==sum(V1)==0
 assert [dot(v,u) for v in (V0,V1) for u in (U0,U1)]==[1,0,0,1]
 CU0=matvec(C,U0);CV1=matvec(C,V1);CU1=matvec(C,U1);CV0=matvec(C,V0)
 assert all(x%2==0 for x in CU1+CV0)
 U0D=CU0; U1D=tuple(x//2 for x in CU1); V0D=tuple(x//2 for x in CV0); V1D=CV1
 assert [dot(v,u) for v in (V0D,V1D) for u in (U0D,U1D)]==[1,0,0,1]
 for terms,expected,expected_dual in zip(TERMS,[outer(U0,V0),outer(U1,V1),outer(U1,V0)],[outer(U0D,V0D),outer(U1D,V1D),scale(2,outer(U1D,V0D))]):
  P=matrix(terms,False);D=matrix(terms,True)
  assert P==expected and D==expected_dual and mm(C,P)==mm(D,C)
 # test tensor-unit evaluations at two factors explicitly
 for x in product((False,True),repeat=2):
  M=[matrix(TERMS[2],bit) for bit in x]
  u= [U1D if bit else U1 for bit in x]
  v= [V0D if bit else V0 for bit in x]
  assert kron(*M)==scale(2**sum(x),outer(kronvec(*u),kronvec(*v)))
 print('PASS: exact three Fano group-ring units, both actions, biorthogonal vectors, all four tensor masks')

# Compute invariant factors of a lower bidiagonal presentation with diagonal p.
# For a k-minor, any nonzero term is the unique matching of a subgraph of
# the row/column path, so its valuation is the minimum weight size-k matching.
def smith_valuations(L,weights):
 # path edges alternate diag(1), subdiagonal(w_i), diag(1), ...
 inf=10**9; dp=[0]+[inf]*L; prev=dp[:]
 for w in [a for i in range(L) for a in ((1,weights[i]) if i<L-1 else (1,))]:
  nxt=[min(dp[k],prev[k-1]+w) if k else 0 for k in range(L+1)]
  prev,dp=dp,nxt
 return [dp[k]-dp[k-1] for k in range(1,L+1)]

def partition(cuts):
 out=[]; n=1
 for c in cuts:
  if c:out.append(n);n=1
  else:n+=1
 return sorted(out+[n])

def test():
 cases=0
 for L in range(1,15):
  for cuts in product((0,1),repeat=L-1):
   desired=partition(cuts)
   # m=max part already suffices, not total L.
   w=[max(desired)*c for c in cuts]
   actual=[a for a in smith_valuations(L,w) if a]
   assert actual==desired,(L,cuts,desired,actual)
   cases+=1
 print('PASS:',cases,'exact partition Smith-valuation cases (all compositions through L=14)')

if __name__=='__main__':cert();test()
