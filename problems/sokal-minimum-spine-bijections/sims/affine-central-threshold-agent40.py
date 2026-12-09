from math import comb
from functools import lru_cache
from itertools import combinations

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def b(N,J):
    if not N: return 1
    if any(n<j for n,j in zip(N,J)):return 0
    return sum((-1)**i*C(N[i],J[0])*b(N[:i]+N[i+1:],J[1:]) for i in range(len(N)))

def advance(N,J):
    return sum((j+2)*b(N,J[:i]+(j+1,)+J[i+1:]) for i,j in enumerate(J) if i+1==len(J) or J[i+1]>j+1)

def L(d,r,k):
    E=k*C(r+1,d+1)-(r+1)*C(k,d+1)
    D=C(r+1,d+1)-C(k-1,d+1)
    Z=C(r,d+1)-C(k,d+1)
    return (k+1)*D+(r+2)*Z-2*E

n1=n2=n3=0
for d in range(1,13):
  for k in range(d,max(2*d*(d+1),d+1)):
    assert L(d,k,k)*k*(d+1)==(k+1)*C(k,d)*(2*k-d*(d+1))
    for r in range(k,k+31):
      v=L(d,r+1,k)-L(d,r,k)
      assert v==(1-k)*C(r+1,d)+(r+3)*C(r,d)+C(r,d+1)+C(k,d+1)
      h=r-k
      P=(d+2)*h*h+(d+4*k+6)*h+2*k*k+(6-d*(d+1))*k+4-d*(d+1)
      assert v*(d+1)*(r+1-d)>=P*C(r,d)
      if 2*k>=d*(d+1):
        assert v>=0 and L(d,r,k)>=0
      if d==2 and k==2:
        assert 6*L(d,r,k)==(h+1)*(h+2)*(h*h+3*h-3)
      n1+=1
for r in range(2,8):
 for d in range(1,r):
  N=tuple(range(1,d+1))+tuple(range(d+2,r+2))
  N0=(0,)+N[1:]
  for k in range(d,r+1):
   J=tuple(j for j in range(r+1) if j!=k)
   E=k*C(r+1,d+1)-(r+1)*C(k,d+1)
   D=C(r+1,d+1)-C(k-1,d+1)
   Z=C(r,d+1)-C(k,d+1)
   assert b(N0,J)==E
   assert b(N,J[:k-1]+(k,)+J[k:])==D
   if k<r:assert b(N,J[:-1]+(r+1,))==Z
   assert advance(N,J)-2*E==L(d,r,k)
   n2+=1
for r in range(1,6):
 for I in combinations(range(8),r):
  if I[0]!=0:continue
  d=next((i for i in range(r) if I[i]!=i),r)
  N=tuple(i+1 for i in I);N0=(0,)+N[1:]
  for J in combinations(range(9),r):
   if J[0]!=0:continue
   k=next((i for i in range(r) if J[i]!=i),r)
   E=b(N0,J); B=b(N,J); Dsum=sum(N)-sum(J)
   D=b(N,J[:k-1]+(k,)+J[k:])
   assert E<=k*D and E<=k*B
   value=advance(N,J)-2*E
   if Dsum>=2*k or (d<r and 2*k>=d*(d+1)) or k==1 or (d==2 and (k>=3 or (k==2 and r>=3 and J[2]==3))):
    assert value>=0,(I,J,value)
   n3+=1
print('PASS',n1,'threshold/monotonicity cases;',n2,'exact complementary cases;',n3,'arbitrary-gap minors')
