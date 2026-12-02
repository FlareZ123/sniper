from itertools import combinations
import random
from inverse_congruences_agent35 import per,symmetric
def rowbits(A):return [sum((v&1)<<j for j,v in enumerate(r)) for r in A]
def kernel(rows,n):
 R=rows[:];piv=[];k=0
 for j in range(n):
  i=next((i for i in range(k,len(R)) if R[i]>>j&1),None)
  if i is None:continue
  R[i],R[k]=R[k],R[i]
  for i in range(len(R)):
   if i!=k and R[i]>>j&1:R[i]^=R[k]
  piv.append(j);k+=1
 return k,[(1<<j)|sum(((R[i]>>j)&1)<<p for i,p in enumerate(piv)) for j in range(n) if j not in piv]
def det2(A):return int(kernel(rowbits(A),len(A))[0]==len(A))
def inv2(A):
 n=len(A);R=[x|(1<<(n+i)) for i,x in enumerate(rowbits(A))]
 for j in range(n):
  i=next(i for i in range(j,n) if R[i]>>j&1);R[i],R[j]=R[j],R[i]
  for i in range(n):
   if i!=j and R[i]>>j&1:R[i]^=R[j]
 return [x>>n for x in R]
def wedge_eval(u,x,y):return (((u&x).bit_count()*(u&y).bit_count())+(u&x&y).bit_count())&1
def update_bit(A,i,j):
 n=len(A);u=rowbits(A)[j];keep=[v for v in range(n) if v not in (i,j)]
 rank,K=kernel([rowbits(A)[v] for v in keep],n);D=wedge_eval(u,*K) if rank==n-2 else 0;E=0
 if n>=4 and n%2==0:
  C=[[A[x][y]&1 for y in keep] for x in keep];m=n-2
  z=sum((A[j][x]&1)<<v for v,x in enumerate(keep));r,K=kernel(rowbits(C),m)
  if r==m:
   inv=inv2(C);E=sum(((z>>a)&1)*((z>>b)&1)*((inv[a]>>b)&1) for a in range(m) for b in range(a+1,m))&1
  elif r==m-2:E=wedge_eval(z,*K)
 return D^E
def slide(A,i,j):
 for k in range(len(A)):A[k][i]=(A[k][i]+A[k][j])%8
 for k in range(len(A)):A[i][k]=(A[i][k]+A[j][k])%8
def terminal(A):
 n=len(A);B=[[v&1 for v in r] for r in A];C=[[(A[i][j]-B[i][j])//2 for j in range(n)] for i in range(n)]
 forced=[next((j for j,x in enumerate(r) if x),None) for r in B];ans=0
 for k in range(min(n,2)+1):
  for S in combinations(range(n),k):
   used=[forced[i] for i in range(n) if i not in S]
   if None in used:continue
   assert len(set(used))==len(used)
   left=[i for i in range(n) if i not in used]
   ans+=(1<<k)*per([[C[i][j] for j in left] for i in S],8)
 return ans%8
def fast_per(A):
 A=[[v%8 for v in r] for r in A];n=len(A);left=set(range(n));correction=0
 def go(i,j):
  nonlocal correction
  correction^=update_bit(A,i,j);slide(A,i,j)
 while left:
  pair=next(((i,j) for i in sorted(left) for j in sorted(left) if i<j and A[i][j]&1),None)
  if pair is None:break
  i,j=pair;left-={i,j}
  for v in sorted(left):
   if A[v][i]&1:go(v,j)
   if A[v][j]&1:go(v,i)
 assert all(sum(x&1 for x in r)<=1 for r in A)
 return (terminal(A)+4*correction)%8
def lift_formula(A):
 n=len(A);B=[[v&1 for v in r] for r in A];d=[A[i][i]//2 for i in range(n)]
 def minor(R,C):return [[B[i][j] for j in range(n) if j not in C] for i in range(n) if i not in R]
 v=per(B,8)+2*sum(d[i]*per(minor({i},{i}),8) for i in range(n))
 for i in range(n):
  for j in range(i):
   s=(A[i][j]-B[i][j])//2;h=det2(minor({i,j},{i,j}))
   v+=4*(s*(det2(minor({i},{j}))+h)+d[i]*d[j]*h)
 return v%8
if __name__=='__main__':
 rng=random.Random(350513259);count=slides=lifts=odd_null=even_null=0
 for n in range(1,13):
  for _ in range(100):
   A=symmetric(n,[2*rng.randrange(4) for _ in range(n)],[rng.randrange(8) for _ in range(n*(n-1)//2)])
   v=per(A,8);assert fast_per(A)==v;count+=1
   assert lift_formula(A)==v;lifts+=1
   if n>=2:
    i,j=rng.sample(range(n),2);delta=update_bit(A,i,j);B=[r[:] for r in A];slide(B,i,j)
    assert per(B,8)==(v+4*delta)%8;slides+=1
   rank,_=kernel(rowbits(A),n);d=n-rank
   if n%2 and d>=3:assert v==0;odd_null+=1
   if n%2==0 and d>=4:assert v==per([[x&1 for x in r] for r in A],8);even_null+=1
   if n%2==0 and d>=6:assert v==0
 print('algorithm',count,'lift',lifts,'slide',slides,'odd nullity >=3',odd_null,'even nullity >=4',even_null,'PASS')
 L=[0,1,1,2,2,2];A=[[int(x!=y) for y in L] for x in L]
 assert kernel(rowbits(A),6)[0]==2 and per(A,1000)==36
 print('sharp even nullity 4: K_1,2,3 permanent 36, PASS')
