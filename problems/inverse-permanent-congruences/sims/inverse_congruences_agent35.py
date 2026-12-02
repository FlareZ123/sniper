"""Exact modular replay for MO 513259; standard library only."""
import random
from itertools import product

def inv(A,m):
 n=len(A);B=[[a%m for a in row]+[int(i==j) for j in range(n)] for i,row in enumerate(A)]
 for j in range(n):
  k=next((k for k in range(j,n) if B[k][j]%(2 if m==8 else 3)),None)
  if k is None:return None
  B[k],B[j]=B[j],B[k];u=pow(B[j][j],-1,m);B[j]=[u*x%m for x in B[j]]
  for i in range(n):
   if i!=j:
    x=B[i][j];B[i]=[(a-x*b)%m for a,b in zip(B[i],B[j])]
 return [row[n:] for row in B]

def per(A,m):
 n=len(A);D=[0]*(1<<n);D[0]=1
 for S in range(1,1<<n):
  i=S.bit_count()-1;x=S;v=0
  while x:
   b=x&-x;v+=D[S^b]*A[i][b.bit_length()-1];x^=b
  D[S]=v%m
 return D[-1]

def symmetric(n,diag,edges):
 A=[[0]*n for _ in range(n)]; E=iter(edges)
 for i,d in enumerate(diag):
  A[i][i]=d
  for j in range(i): A[i][j]=A[j][i]=next(E)
 return A

def slide(A,i,j):
 assert i!=j and A[i][j]%2==0
 for k in range(len(A)):A[k][i]=(A[k][i]+A[k][j])%8
 for k in range(len(A)):A[i][k]=(A[i][k]+A[j][k])%8

def reduce_cliques(A,test=False):
 A=[r[:] for r in A];n=len(A);left=set(range(n));moves=0;sizes=[]
 def go(i,j):
  nonlocal moves
  slide(A,i,j);moves+=1
  if test:
   assert all(A[k][k]%4==0 for k in range(n))
   assert per(inv(A,8),8)==1
 while left:
  v=min(left)
  while True:
   N={i for i in left if A[v][i]%2};assert N
   pair=next(((a,b) for a in sorted(N) for b in sorted(N) if a<b and not A[a][b]%2),None)
   if pair:go(*pair);continue
   W=left-N-{v}
   mixed=next(((w,a,b) for w in sorted(W) for a in sorted(N) for b in sorted(N) if not A[w][a]%2 and A[w][b]%2),None)
   if mixed:
    w,a,b=mixed;go(a,w);go(a,b);continue
   for w in sorted(W):
    if A[w][min(N)]%2:go(w,v)
   C=N|{v};assert len(C)%2==0
   assert all(A[i][j]%2==int(i!=j) for i in C for j in C)
   assert not any(A[i][j]%2 for i in C for j in W)
   left-=C;sizes.append(len(C));break
 return moves,sizes

def check_formula(A):
 B=inv(A,8)
 if B is None:return False
 n=len(A);t=[(A[i][i]//2)%2 for i in range(n)]
 x=[sum(B[i][j]*t[j] for j in range(n))%2 for i in range(n)]
 q=sum(A[i][j]*x[i]*x[j] for i in range(n) for j in range(i))%2
 assert per(B,8)==1+4*q
 assert per(A,8)%4==1
 C=inv(A,3)
 if C is not None:
  assert per(C,3)==per(A,3)
  assert (2*per(A,8)+per(B,8)-3)%8==4*q
 return True

if __name__=='__main__':
 for n in (2,4,6):
  count=moves=0
  for E in product(range(2),repeat=n*(n-1)//2):
   A=symmetric(n,[0]*n,E)
   if not check_formula(A):continue
   count+=1;k,_=reduce_cliques(A);moves+=k
  print('exhaustive adjacency',n,count,'invertible;',moves,'slides',flush=True)
 rng=random.Random(3513259);count=moves=even_diag=0
 for n in (2,4,6,8,10,12):
  for _ in range(120):
   E=[rng.randrange(8) for _ in range(n*(n-1)//2)]
   A=symmetric(n,[4*rng.randrange(2) for _ in range(n)],E)
   if check_formula(A):
    count+=1;k,_=reduce_cliques(A,test=True);moves+=k
   A=symmetric(n,[2*rng.randrange(4) for _ in range(n)],E)
   even_diag+=check_formula(A)
 print('random 4-divisible diagonal',count,'invertible;',moves,'individually checked slides;',even_diag,'general even diagonal',flush=True)
 for n in (1,2,3):
  count=0
  for a in product(range(3),repeat=n*n):
   A=[a[i*n:(i+1)*n] for i in range(n)];B=inv(A,3)
   if B is not None:
    assert per(A,3)==per(B,3);count+=1
  print('GL over F3',n,count,flush=True)
 A=[[2,3],[3,2]]
 assert per(A,8)==5 and per(inv(A,8),8)==5
 assert per(inv(A,3),3)==per(A,3)
 print('both proposed even-diagonal generalizations fail; all checks PASS',flush=True)
