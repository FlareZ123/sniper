"""Exact certificates for weighted Pascal-tail obstructions (Agent 4)."""
from fractions import Fraction as F
from math import comb, prod

def b(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def det(A):
    """Fraction-free Bareiss elimination, including row interchanges."""
    A = [list(row) for row in A]
    n = len(A)
    sign, prev = 1, 1
    for k in range(n-1):
        if not A[k][k]:
            h = next((h for h in range(k+1,n) if A[h][k]), None)
            if h is None:
                return 0
            A[k],A[h] = A[h],A[k]
            sign = -sign
        p = A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                A[i][j], rem = divmod(p*A[i][j]-A[i][k]*A[k][j],prev)
                assert rem == 0
            A[i][k] = 0
        prev = p
    return sign*A[-1][-1]

def prefix(r,i,A,h,j=0):
    V = [[b(r,a-d) for a in A] for d in range(len(A))]
    D = det(V)
    assert D > 0 and 0 <= j <= h < len(A)
    ans = F(0)
    for d in range(h-j+1):
        M = V.copy()
        M[d] = [b(i,a-d) for a in A]
        T = 1-F(det(M),D)
        ans += b(h-d,j)*F(prod(range(i,i+d)),prod(range(r,r+d)))*T
    return ans

def clustered_limit(w,t,H,j,p):
    """[u^(t-1)] F_{H,j}(1-u) for all nodes tending to p/(1-p)."""
    q = t-1
    c = w-H-1
    ans = F(0)
    for m in range(c+j+1,w+1):
        power = w-1-m
        inner = sum((1 if power == -1 else (-1)**l*b(power,l))
                    *b(w+q-l-1,q-l)*(1-p)**(q-l)
                    for l in range(q+1))
        ans += b(m-c,j+1)*b(w,m)*p**m*(1-p)**(w-m)*inner
    return ans

if __name__ == '__main__':
    z = prefix(10000,7500,(1,)+tuple(range(30,47)),7)
    assert -F(14,100) < z < -F(13,100)
    print('weighted prefix:',float(z))
    z = prefix(54,41,(1,)+tuple(range(17,43)),13)
    assert z == -F(4783334423320805754257044350811451,53410029321936806795327785994937600)
    print('finite high group:',z)
    z = clustered_limit(29,15,15,0,F(3,10))
    assert z == -F(27472381512977884469015931399333448108227,12500000000000000000000000000000000000000)
    print('asymptotic high group:',z)
