#!/usr/bin/env python3
"""Independent exact finite transition certificate for shifted-power TP.
Use the literal generating numerator from integer samples, not the Newton
transform recurrence. Test its Bezoutian with its derivative, not Sturm.
"""
from math import comb
from fractions import Fraction

TRANSITIONS=[(2,11,50),(4,49,200),(6,259,1000),(8,133,500),
             (10,27,100),(12,137,500),(14,553,2000)]


def numerator(n,a,d):
    return [sum((-1)**(j-k)*comb(n+1,j-k)*(d*k-a)**n
                for k in range(j+1)) for j in range(n+1)]


def bezout(p):
    n=len(p)-1
    dp=[(i+1)*p[i+1] for i in range(n)]+[0]
    B=[[0]*n for _ in range(n)]
    for i in range(1,n+1):
        for j in range(i):
            c=p[i]*dp[j]-p[j]*dp[i]
            for k in range(i-j): B[i-1-k][j+k]+=c
    assert all(B[i][j]==B[j][i] for i in range(n) for j in range(n))
    return B


def principal_minors(B):
    """Independent exact rational LDL, each pivot is det_k/det_(k-1)."""
    A=[list(map(Fraction,r)) for r in B]
    n=len(A); prod=Fraction(1); ans=[]
    for k in range(n):
        pivot=A[k][k]; assert pivot
        prod*=pivot; assert prod.denominator==1
        ans.append(prod.numerator)
        for i in range(k+1,n):
            for j in range(k+1,n): A[i][j]-=A[i][k]*A[k][j]/pivot
    return ans


def signs(xs): return ''.join('+' if x>0 else '-' if x<0 else '0' for x in xs)


def check():
    for n,a,d in TRANSITIONS:
        p=numerator(n,a,d); q=numerator(n+2,a,d)
        assert p[0]==a**n and p[-1]==(d+a)**n
        assert q[0]==a**(n+2) and q[-1]==(d+a)**(n+2)
        old=principal_minors(bezout(p)); new=principal_minors(bezout(q))
        assert any(x<0 for x in old), (n,'old')
        assert all(x>0 for x in new), (n,'new')
        assert all(x>0 for x in q), (n,'coefficients')
        print(n, f'{a}/{d}', 'old',signs(old), 'new',signs(new),
              'new coefficients',signs(q),flush=True)
    print('PASS seven transitions via exact Bezout positive-definiteness')

if __name__=='__main__': check()
