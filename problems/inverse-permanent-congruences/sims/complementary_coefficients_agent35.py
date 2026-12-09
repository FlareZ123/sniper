import random,itertools
r=random.Random(350513259)
def det(A,p):
 n=len(A);z=0
 for P in itertools.permutations(range(n)):
  x=1
  for i,j in enumerate(P):x=x*A[i][j]%p
  z+=x*(-1)**sum(P[i]>P[j] for i in range(n) for j in range(i+1,n))
 return z%p
def adj(A,p):
 n=len(A);return [[(-1)**(i+j)*det([[A[a][b] for b in range(n) if b!=i] for a in range(n) if a!=j],p)%p for j in range(n)] for i in range(n)]
def cf(A,alpha,beta,p):
 n=len(A);D={(0,)*n:1}
 for i in range(n):
  for _ in range(alpha[i]):
   E={}
   for e,v in D.items():
    for j in range(n):
     if e[j]>=beta[j]:continue
     t=list(e);t[j]+=1;t=tuple(t);E[t]=(E.get(t,0)+v*A[i][j])%p
   D=E
 return D.get(beta,0)
ct=0
for p in (2,3,5,7):
 for n in (2,3,4):
  for _ in range(100):
   A=[[r.randrange(p) for j in range(n)] for i in range(n)];a=tuple(r.randrange(p) for i in range(n));b=list(a);r.shuffle(b);b=tuple(b);aa=tuple(p-1-x for x in a);bb=tuple(p-1-x for x in b);e=sum(aa)-(p-1)
   x=cf(A,a,b,p);y=cf(adj(A,p),bb,aa,p);d=det(A,p)
   if e>=0:assert y==pow(d,e,p)*x%p
   else:assert x==pow(d,-e,p)*y%p
   ct+=1
print(ct,'universal complementary coefficient identities PASS')
