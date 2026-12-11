"""Exact counts for fair q-colored series-parallel posets and minimal convex obstructions.
Labels, when counted, distinguish elements; colors are independent cover decorations.
No reliance on a finite search or source-restricted numeric labeling convention.
"""
from math import comb, factorial

def unlabeled(N,q=2):
    assert q>=1
    # C = z + F - S. F = S/(1-qS), and 1+F = multiset(C).
    F=[0]*(N+1); C=[0]*(N+1); S=[0]*(N+1)
    for n in range(1,N+1):
        # [z^n] (F-S) = [z^n] q*S*F, only lower indices.
        C[n]=int(n==1)+q*sum(S[j]*F[n-j] for j in range(1,n))
        m=[1]+[0]*n
        for k in range(1,n+1):
            c=C[k]
            if c:
                coeff=[comb(c+j-1,j) for j in range(n//k+1)]
                m=[sum(m[i-j*k]*coeff[j] for j in range(i//k+1)) for i in range(n+1)]
        F[n]=m[n]
        S[n]=F[n]-C[n]+int(n==1)
    G=[(q*(q-1) if n==3 else q if n==4 else q*q*F[n-4] if n>=5 else 0) for n in range(N+1)]
    return F,G

def labeled(N,q=2):
    assert q>=1
    # Exponential coefficients multiplied by n!: SET(C) = exp(C).
    F=[0]*(N+1); C=[0]*(N+1); S=[0]*(N+1); M=[1]+[0]*N
    for n in range(1,N+1):
        C[n]=int(n==1)+q*sum(comb(n,j)*S[j]*F[n-j] for j in range(1,n))
        M[n]=sum(comb(n-1,j-1)*C[j]*M[n-j] for j in range(1,n+1))
        F[n]=M[n]
        S[n]=F[n]-C[n]+int(n==1)
    G=[(6*q*(q-1) if n==3 else 24*q if n==4 else q*q*factorial(n)//factorial(n-4)*F[n-4] if n>=5 else 0) for n in range(N+1)]
    return F,G

if __name__=='__main__':
    f,g=unlabeled(15); fl,gl=labeled(15)
    assert f[:4]==[0,1,3,11] and fl[:4]==[0,1,5,49]
    for n in range(1,16): print(n,f[n],g[n],fl[n],gl[n])
