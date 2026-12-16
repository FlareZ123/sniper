# Exact replay: leading outer subdivision coefficient = integrated parking determinant.
from fractions import Fraction as Q
from math import comb,factorial,prod
from itertools import product

def add(a,b,scale=1):
 c=[Q(0)]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]+=scale*x
 return c

def mul(a,b):
 c=[Q(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def integ(a):return [Q(0)]+[v/(i+1) for i,v in enumerate(a)]
def val(a,x):return sum(v*x**i for i,v in enumerate(a))
def power_shift(k,c):return [Q(comb(k,i)*(-c)**(k-i),factorial(k)) for i in range(k+1)]
def tree(p,r):return Q((p+1)*r**(r-p-1),r*factorial(r-p-1)) if r>=p+1 else Q(0)

def density(p,q,k):
 n=q-p-1;A=power_shift(n,0)
 for j in range(1,n+1):
  if p+j<=k:A=add(A,power_shift(n-j+1,p+j),-tree(p,p+j))
 return A

def pf(A):
 if not A:return Q(1)
 return sum((-1)**(j+1)*A[0][j]*pf([[A[a][b] for b in range(1,len(A)) if b!=j] for a in range(1,len(A)) if a!=j]) for j in range(1,len(A)))

def volume(m,q):
 d=m-1;P=list(range(d-1,-1,-1));I=[Q(0)]*d;A=[[Q(0)]*d for _ in P]
 for k in range(q):
  F=[density(p,q,k) for p in P];G=[]
  for i,f in enumerate(F):
   g=integ(f);g[0]=I[i]-val(g,k);G.append(g)
  for i in range(d):
   for j in range(i+1,d):
    g=integ(add(mul(G[i],F[j]),mul(G[j],F[i]),-1));A[i][j]+=val(g,k+1)-val(g,k);A[j][i]=-A[i][j]
  I=[val(g,k+1) for g in G]
 if d%2:
  for i in range(d):A[i].append(I[i])
  A.append([-x for x in I]+[Q(0)])
 return pf(A)

def suffix(m):
 lam=list(range(m,0,-1));x=Q(factorial(sum(lam)),prod(factorial(i) for i in lam))
 for i,a in enumerate(lam):
  for b in lam[i+1:]:x*=Q(a-b,a+b)
 assert x.denominator==1
 return x

def lead(m,R):
 d=m-1;D={(1,)*d:1};fac=[factorial(i) for i in range((R+1)*d+1)];out=[]
 for r in range(1,R+1):
  E={}
  for a,f in D.items():
   lost=r*d-sum(a)
   for l in product(*(range(x+1) for x in a)):
    b=tuple(1+a[i]-l[i]+(l[i+1] if i+1<d else 0) for i in range(d));E[b]=E.get(b,0)+f*comb(lost+l[0],l[0])
  D=E;minimum=min(map(sum,D));out.append(Q(sum(f for a,f in D.items() if sum(a)==minimum),fac[(r+1)*d-minimum]))
 return out

if __name__=='__main__':
 for m,R in [(2,8),(3,7),(4,5),(5,4)]:
  A=lead(m,R)
  for q in range(m-1,R+1):
   z=suffix(m)*volume(m,q);print(m,q,z,flush=True);assert z==A[q-1],(m,q,z,A[q-1])
