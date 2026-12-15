#!/usr/bin/env python3
"""Exact local scalar/graph checks for the deletion and Gram-slack theorem."""
from fractions import Fraction as F
from itertools import combinations

def H(n):return (n//2)*((n-1)//2)*((n-2)//2)*((n-3)//2)//4

def check_constants():
    C=F(1077,500);u=1-F(3,4)/C
    b=F(9,4)-F(3,8)*u*u/(1+u)
    assert b==F(1833849,851548) and b<C and F(48,23)<C
    def P(x):return 256*x**3-624*x**2+144*x+27
    assert P(F(21535,10000))<0<P(C)
    for N in range(3,1000):
        d=H(N+1)-H(N)
        k=N//2
        assert 2*d== (k*(k-1)**2 if N%2==0 else k*k*(k-1))
        assert 16*d<=N**3
    print('rational deletion and fixed-point constants:',C,b)

def check_graphs():
    count=0
    for n in range(2,7):
        E=list(combinations(range(n),2))
        for bits in range(1<<len(E)):
            A=[[0]*n for _ in range(n)]
            for i,(a,b) in enumerate(E):A[a][b]=A[b][a]=(bits>>i)&1
            deg=[sum(row) for row in A]
            if max(deg)>(n-1)//2:continue
            S=[[1-2*a for a in row] for row in A];U=[sum(row) for row in S]
            G=[[sum(x*y for x,y in zip(S[a],S[b])) for b in range(n)] for a in range(n)]
            Zn=sum((1-A[a][b])*(U[a]-G[a][b])**2 for a in range(n) for b in range(n))
            Zm=sum(A[a][b]*U[b]**2 for a in range(n) for b in range(n))
            Zc=sum(A[a][b]*G[a][b]**2 for a in range(n) for b in range(n))
            zn,zm,zc=(F(z,n**4) for z in (Zn,Zm,Zc));z=zn+zm+zc
            q=F(sum(deg),n*n);mu=F(sum(U),n*n);v=F(sum(u*u for u in U),n**3)-mu**2
            assert v<=2*zn+zm
            assert zm>=q*mu**2-mu*v
            assert (1+mu)*z>=q*mu**2
            count+=1
    print('degree-bounded signed-Gram refined inequalities:',count)

if __name__=='__main__':check_constants();check_graphs()
