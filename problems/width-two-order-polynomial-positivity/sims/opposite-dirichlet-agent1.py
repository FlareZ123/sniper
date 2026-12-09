#!/usr/bin/env python3
"""Exact opposite-generator Dirichlet formula, independent checks and all-h certificate."""
from math import comb, prod
from functools import lru_cache
from fractions import Fraction as Q
from random import Random

@lru_cache(None)
def weights(A,C,k):
    return [(i+r,k-i+s,comb(i+C-1,C-1)*comb(k-i+A-1,A-1)*(-1)**(r+s)
             *comb(C,r)*comb(A,s)*comb(k+r+s,i+r),A+C-r-s)
            for i in range(k+1) for r in range(C+1) for s in range(A+1)]

def rising(x,k):
    return prod(range(x,x+k))

def numerator(A,B,C,p,q,k):
    M=A+C+k; L=B+p+q+2
    P=[rising(p+1,i) for i in range(M+1)]
    Qs=[rising(q+1,i) for i in range(M+1)]
    R=[rising(L+M-i,i) for i in range(A+C+1)]
    return sum(f*Qs[i]*P[j]*R[ell] for i,j,f,ell in weights(A,C,k))

def coeff(A,B,C,p,q,k):
    L=B+p+q+2; M=A+C+k
    return Q(numerator(A,B,C,p,q,k),(L-1)*rising(L,M))

def parameters(A,B,C,p,q,k):
    return p+B+q+1,A+k+C,p+1,A,p+B+1,A+k+1

def rook(m,n,a,b,c,d):
    K=min(m,n);dp=[[1]+[0]*K for _ in range(n+1)]
    for i in range(1,m+1):
        nd=[[1]+[0]*K for _ in range(n+1)]
        for j in range(1,n+1):
            ok=not (i>=a and j<=b) and not (i<=c and j>=d)
            for s in range(1,min(i,j)+1):
                nd[j][s]=dp[j][s]+nd[j-1][s]-dp[j-1][s]+ok*dp[j-1][s-1]
        dp=nd
    N=m+n
    return sum(Q((-1)**s*dp[n][s],N*comb(N-1,s)) for s in range(K+1))

def zeta_log(m,n,a,b,c,d):
    valid={(i,j) for i in range(m+1) for j in range(n+1)
           if not (i>=a and j<b) and not (j>=d and i<c)}
    dp=[[0]*(n+1) for _ in range(m+1)];dp[0][0]=1
    result=Q()
    for k in range(1,m+n+1):
        pre=[[0]*(n+2) for _ in range(m+2)]
        for i in range(m+1):
            for j in range(n+1):
                pre[i+1][j+1]=pre[i][j+1]+pre[i+1][j]-pre[i][j]+dp[i][j]
        dp=[[pre[i+1][j+1]-dp[i][j] if (i,j) in valid else 0
             for j in range(n+1)] for i in range(m+1)]
        result+=Q((-1)**(k-1)*dp[m][n],k)
    return result

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

def factors(slope,base,n):
    arr=[[1]]
    for i in range(n):arr.append(mul(arr[-1],[base+i,slope]))
    return arr

def polynomial(A,C,k,H,S,T,shift):
    M=A+C+k;L=H+S+T
    P=factors(T,T*shift,M);Qs=factors(S,S*shift,M)
    R=[[1]]
    for ell in range(1,A+C+1):
        R.append(mul(R[-1],[L*shift+M-ell,L]))
    res=[0]*(M+1)
    for i,j,f,ell in weights(A,C,k):
        for d,t in enumerate(mul(mul(Qs[i],P[j]),R[ell])):
            res[d]+=f*t
    return res

def main():
    rng=Random(842)
    for _ in range(500):
        A,B,C=[rng.randrange(1,6) for i in range(3)]
        p,q,k=[rng.randrange(7) for i in range(3)]
        x=A,B,C,p,q,k
        assert rook(*parameters(*x))==coeff(*x),x
    print('500 exact unpadded coefficient/rook identities passed')
    x=1,1,14,25,10,29
    v=coeff(*x)
    assert v==Q(-24180542703701,404478494625303917775)
    assert rook(*parameters(*x))==zeta_log(*parameters(*x))==v
    print('81-element witness, three methods:',v)
    x=1,14,14,63,42,29
    v=coeff(*x)
    assert v==Q(-427503335592921782653976952886013,4216558011984554344633302256754280898200)
    print('164-element family base:',v)
    c=polynomial(1,14,29,14,43,64,1)
    assert len(c)==45 and max(c)<0 and c[0]==numerator(*x)
    assert c[-1]==-14895287404713897514090120181690353776290247607577760105238083989785336134816599068901376
    print('All 45 shifted polynomial coefficients strictly negative; all positive integer scales certified.')

if __name__=='__main__':main()
