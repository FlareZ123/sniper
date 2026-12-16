from math import gcd
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

def prediction(L,d,s):
 e=gcd(d,2);k=d//e;h=(2//e)*s-k;g=gcd(h,L);J=L//g
 if L%2:
  if k%2:
   return 1, [2]*(e*(g-1)+d-e)+[4]*(e-1)
  return e*g+1,[2]*(d-e-1)
 base=e*g+d-e
 if k%2==0:
  return (base+1,[J]*e) if h%2==0 else (base+1+e,[])
 if h%2:
  R=J//2
  return base+1,[R]+([2*R] if e==2 else [])
 if J%2==0:
  return base+e+1,[]
 return d+1,[2]*(e*g-e-1)

def check(L,d,s):
 N=L*d
 A=Matrix.zeros(N,N)
 def vertex(t,j):
  q,r=divmod(j,d)
  return r*L+(t+q*s)%L
 for j in range(d):
  for t in range(L):
   for T,K in [(t+1,j-1),(t-1,j+1),(t,j+1),(t,j-1)]:
    A[j*L+t,vertex(T,K)]+=1
 D=A[1:,:]-Matrix.ones(N-1,1)*A[0,:]
 S=smith_normal_form(D,domain=ZZ)
 vals=[abs(int(S[i,i])) for i in range(N-1)]
 rank=sum(x!=0 for x in vals);tors=[x for x in vals if x>1]
 f,z=prediction(L,d,s);z=[x for x in z if x>1]
 if (N-rank,tors)!=(f,z):
  print('FAIL',L,d,s,(N-rank,tors),(f,z),flush=True);raise AssertionError
 return (f,z)
if __name__=='__main__':
 c=0
 for L in range(1,13):
  for d in range(1,9):
   for s in range(L):
    check(L,d,s);c+=1
  print('L',L,'passed',c,flush=True)
 print('PASS',c)
