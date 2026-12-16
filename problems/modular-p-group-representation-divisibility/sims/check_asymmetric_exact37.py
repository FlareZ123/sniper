"""Independent exact Gaussian count and finite q-Fibonacci identities."""
from fractions import Fraction
from functools import lru_cache

def run(q, N=50):
    @lru_cache(None)
    def G(n,r):
        if r<0 or r>n:return 0
        if r==0 or r==n:return 1
        return G(n-1,r-1)+q**r*G(n-1,r)
    @lru_cache(None)
    def gl(r):
        z=1
        for i in range(r):z*=q**r-q**i
        return z
    def H(n,j):
        return sum((-1)**r*Fraction(q)**(r*(r-1)//2-j*r)*G(n-r,r) for r in range(n//2+1))
    def pent(n):
        h,s=divmod(n,3)
        return 0 if s==2 else (-1)**h*q**(n*(n-1)//6)
    k=0
    for n in range(N+1):
        h,s=divmod(n,5)
        E=(3*n*(n-1)+9)//10+(h+1 if s==3 else 0)
        sign=(-1)**(h+(s in (2,3)))
        total=sum(G(n,r)*G(n-r,t)*G(n-t,t)*G(n-r,r)*gl(r)*gl(t) for r in range(n//2+1) for t in range(n//2+1))
        assert total%q**E==0 and (total//q**E-sign)%q==0,(q,n,E)
        assert H(n,0)==pent(n)
        for j in range(n//2+1):
            v=sum((-1)**r*Fraction(q)**(-j*r+r*(r-1)//2)*G(j,r)*pent(n-j-r) for r in range(j+1))
            assert H(n,j)==v,(q,n,j)
            k+=1
    return N+1,k

if __name__=='__main__':
    vals=[run(q) for q in (2,3,4,5,7,8,9)]
    print('PASS',sum(a for a,b in vals),'exact valuation/residue cases;',sum(b for a,b in vals),'finite q-Fibonacci evaluations')
