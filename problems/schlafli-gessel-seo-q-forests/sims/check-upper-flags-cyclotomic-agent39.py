from fractions import Fraction as F
from math import gcd
import sympy as sp
from itertools import combinations

def U_table(d,q,N):
    U=[[q**0]]
    for n in range(N):
        a=U[-1][:]
        for _ in range(d):
            b=[0]*(len(a)+1)
            for k,x in enumerate(a):
                b[k]+=x*q**k;b[k+1]+=x
            a=b
        for k,x in enumerate(U[-1]):a[k]-=x*q**(d*n)
        U.append(a)
    return U

def at(U,n,k):return U[n][k] if 0<=k<len(U[n]) else 0
def prod(a):
    x=1
    for y in a:x*=y
    return x
def qint(n,q):return sum(q**i for i in range(n))

def check_production():
    count=0
    for d in range(2,7):
      for q in map(F,(2,3,F(3,2))):
        Q=q**d;N=8;U=U_table(d,q,N)
        H=sp.Matrix(N+1,N+1,lambda n,k:at(U,n,k)*q**(k*(k-1)//2-d*n*(n-1)//2))
        V=H.inv();S=sp.Matrix(N+1,N+1,lambda k,n:(-1)**(k+n)*V[k,n])
        A=[qint(d,q)**n*prod(qint(i,Q) for i in range(1,n+1))*Q**(-n*(n-1)//2) for n in range(N+1)]
        C=[q**(k*(k-1)//2)/prod(qint(i,q) for i in range(1,k+1)) for k in range(N+1)]
        E=sp.Matrix(N+1,N+1,lambda n,k:A[n]*C[k]*S[k,n])
        B=sp.Matrix(N+1,N+1,lambda i,j:q**(-j) if j>=i else 0)**(d-1)
        P=sp.Matrix(N+1,N+1,lambda j,k:C[k-1]/C[j]*B[k-1,j] if k else 0)
        assert E[0,:]==sp.Matrix([[1]+[0]*N])
        for n in range(N):assert E[n,:]*P==E[n+1,:];count+=1
    print('inverse production rows',count,flush=True)

def check_cyclo():
    q=sp.symbols('q');z=sp.symbols('z');count=0
    for d in range(2,6):
      N=5;U=U_table(d,sp.Poly(q,q),N)
      for ell in range(1,10):
        mod=sp.Poly(sp.cyclotomic_poly(ell,q),q);g=gcd(d,ell);L=ell//g;D=d//g
        for n in range(N+1):
          a,b=divmod(n,L);co=sp.Poly(((1+z)**D-1)**a,z)
          for k in range(d*n+1):
            c,e=divmod(k,ell);s=sp.Poly(0,q)
            for t in range(c+1):
              if t*ell+e<len(U[b]):s+=co.nth(c-t)*at(U,b,t*ell+e)
            assert (at(U,n,k)-s).rem(mod).is_zero,(d,ell,n,k);count+=1
    print('cyclotomic entry identities',count,flush=True)

def check_flags():
    q=sp.symbols('q');count=0
    for d in range(2,6):
      N=5;U=U_table(d,sp.Poly(q,q),N)
      def det(rows,cols):
        dp={0:sp.Poly(1,q)}
        for i,n in enumerate(rows):
          for mask in tuple(dp):
            if mask.bit_count()!=i:continue
            for j,k in enumerate(cols):
              if mask>>j&1 or k>=len(U[n]):continue
              z=mask|1<<j
              dp[z]=dp.get(z,sp.Poly(0,q))+(-1)**((mask>>(j+1)).bit_count())*dp[mask]*U[n][k]
        return dp.get((1<<len(rows))-1,sp.Poly(0,q))
      for s in range(3):
        for m in range(1,4):
          rows=list(range(s,s+m))
          for cols in combinations(range(s,d*rows[-1]+1),m):
            if not all(n<=k<=d*n for n,k in zip(rows,cols)):continue
            a=det(rows,cols);assert min(a.all_coeffs())>=0,(d,rows,cols);count+=1
    print('shifted flag minors',count,flush=True)

if __name__=='__main__':
    check_production();check_cyclo();check_flags()
