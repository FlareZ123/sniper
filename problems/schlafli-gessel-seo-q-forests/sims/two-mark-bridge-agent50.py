from fractions import Fraction as F
from math import prod

def det(A):
    if not A:return 1
    z=[list(map(F,row)) for row in A];ans=1;n=len(z)
    for i in range(n):
        if not z[i][i]:
            p=next((k for k in range(i+1,n) if z[k][i]),None)
            if p is None:return 0
            z[i],z[p]=z[p],z[i];ans=-ans
        v=z[i][i];ans*=v
        for k in range(i+1,n):
            t=z[k][i]/v
            for j in range(i+1,n):z[k][j]-=t*z[i][j]
    return ans

def qi(a,q):return (q**a-1)//(q-1)
def qb(n,k,q):return prod(q**i-1 for i in range(n-k+1,n+1))//prod(q**i-1 for i in range(1,k+1)) if 0<=k<=n else 0
def g(t,q):return q**(t*(t-1))*prod(q**(2*i)-1 for i in range(1,t+1))
def a(n,j,q):return F((q-1)*q**(n+j-1)*prod(qi(2*i-1,q) for i in range(1,j+2))*prod(qi(2*i-1,q) for i in range(1,n-j+1)),prod(qi(2*i,q) for i in range(1,j+1))*prod(qi(2*i,q) for i in range(1,n-j)))
def h(u,k,x,y,q):
 p=lambda j:max(0,q**(2*j)-x) if j>=0 else 0
 z=lambda j:max(0,q**(2*j)-y) if j>=0 else 0
 return 1 if u==k else p(k)+z(k-1) if u==k+1 else p(k)*z(k) if u==k+2 else 0
def U(u,k,deleted,q):return 1 if u==k+1 else max(0,q**(2*k)-deleted) if u==k+2 else 0

def main():
 bc=pc=0
 for q in (2,3,5):
  for n in range(1,8):
   for m in range(n+1,10):
    N=n-1;M=m-1;d=m-n
    rows=range(n+1,m+3)
    for j in range(n):
     for k in range(j+1,m):
      x=q**(2*j+1);y=q**(2*k+1)
      A=det([[U(u,n,y,q)]+[h(u,z,x,y,q) for z in range(n+1,m+1)]+[U(u,m,x,q)] for u in rows])
      P=prod(q**(2*z)-x for z in range(n+1,m+1))
      assert A==(y-x)*P;bc+=1
      if k>=n:continue
      B=det([[U(u,n,x,q)]+[h(u,z,x,y,q) for z in range(n+1,m+1)]+[U(u,m,y,q)] for u in rows])
      Q=prod(q**(2*z)-y for z in range(n+1,m+1))
      assert B==-(y-x)*Q;bc+=1
      lhs=g(N,q)*g(M,q)*(a(n,j,q)*a(m,k,q)*A+a(n,k,q)*a(m,j,q)*B)
      O=lambda z:prod(qi(2*i-1,q) for i in range(1,z+1))
      coef=(y-x)*q**(N*(N-1)+M*(M-1)+n+j-1+m+k-1+(2*j+1)*d)*(q-1)**(N+M+2+d)*O(j+1)*O(k+1)*O(m-j)*O(m-k)
      rhs=coef*(qb(N,j,q*q)*qb(M,k,q*q)-q**(2*(k-j)*d)*qb(N,k,q*q)*qb(M,j,q*q))
      assert lhs==rhs and rhs>=0;pc+=1
 print('Exact bridge determinants and weighted compensations:',bc,pc)
if __name__=='__main__':main()
