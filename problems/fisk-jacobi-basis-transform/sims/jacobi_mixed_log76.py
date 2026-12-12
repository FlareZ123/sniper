"""Exact mixed log and Hankel certificates for the factorial Jacobi symbol."""
from fractions import Fraction as F
from math import factorial

def logneg(a,b,J,K,N=None):
    """Coefficients of -log G(-U,-V), or scaled finite H_N."""
    fac=[factorial(n) for n in range(J+K+1)]
    af,bf=[F(1)],[F(1)]
    for n in range(1,J+K+1):
        af.append(af[-1]*(a+n-1))
        bf.append(bf[-1]*(b+n-1))
    d=[F(1)]*(J+K+1)
    if N is not None:
        assert N>0
        for n in range(1,J+K+1):
            d[n]=d[n-1]*F(N-n+1,N)
    g=[[(-1)**(j+k)*d[j+k]*af[j+k]*bf[j+k]/
         (af[j]*bf[k]*fac[j+k]**2*fac[j]*fac[k])
         for k in range(K+1)] for j in range(J+1)]
    L=[[F(0)]*(K+1) for _ in range(J+1)]
    for k in range(1,K+1):
        L[0][k]=-g[0][k]-sum(
            (g[0][q]*(k-q)*L[0][k-q] for q in range(1,k)),F(0))/k
    for j in range(1,J+1):
        for k in range(K+1):
            L[j][k]=-g[j][k]-sum(
                (g[p][q]*(j-p)*L[j-p][k-q] for p in range(j)
                 for q in range(k+1) if p+q),F(0))/j
    assert all(isinstance(v,F) for row in L for v in row)
    return L

def det(mat):
    a=[list(row) for row in mat]
    d=F(1)
    for i in range(len(a)):
        k=next((k for k in range(i,len(a)) if a[k][i]),None)
        if k is None:
            return F(0)
        if k!=i:
            a[i],a[k]=a[k],a[i]
            d=-d
        p=a[i][i];d*=p
        for k in range(i+1,len(a)):
            t=a[k][i]/p
            for j in range(i+1,len(a)):
                a[k][j]-=t*a[i][j]
            a[k][i]=F(0)
    return d

def hankel(mu,n,shift=0):
    return det([[mu[i+j+shift] for j in range(n)] for i in range(n)])

def second_moments(a,b,nmax,N=None):
    L=logneg(a,b,nmax,2,N)
    return [2*L[n][2]/(n+1) for n in range(nmax+1)]

def verify():
    a,b=F(21,25),F(61,50)
    assert a>F(5,6) and b>F(5,6) and a+b>2 and a*b>1
    assert (3*b*b-b)/4 > 1/(a*a*(a+1))
    assert (3*a*a-a)/4 > 1/(b*b*(b+1))
    L=logneg(a,b,4,5)
    exact=F(-3574079510207477689,5358150000000000000000000)
    assert L[4][5]==exact<0
    finite=logneg(a,b,4,5,50000)[4][5]
    assert finite==F(-300212851885237564575175228159635060915377499099511,
                      11535644531250000000000000000000000000000000000000000000000)<0
    print("ell_4,5 =",exact)
    print("finite N=50000 ell_4,5 =",finite)
    for aa,bb in [(a,b),(b,a)]:
        M=logneg(aa,bb,1,7)
        mu=[bb-1/aa]+[M[1][k] for k in range(1,8)]
        for n in range(1,5):
            for shift in (0,1):
                assert hankel(mu,n,shift)>0
        print("strict single-transverse Hankel tests sizes 1..4:",aa,bb,"PASS")
    # Smaller-degree elementary obstruction with the same prior tests.
    a,b=F(22,25),F(1149,1000)
    assert a>F(5,6) and b>F(5,6) and a+b>2 and a*b>1
    assert (3*b*b-b)/4 > 1/(a*a*(a+1))
    assert (3*a*a-a)/4 > 1/(b*b*(b+1))
    assert logneg(a,b,3,2)[3][2]==F(-1112263526413,6000000000000000)<0
    assert logneg(a,b,3,2,2000)[3][2]==F(-331563413988881865369363,4000000000000000000000000000)<0
    for aa,bb in [(a,b),(b,a)]:
        M=logneg(aa,bb,1,7)
        mu=[bb-1/aa]+[M[1][k] for k in range(1,8)]
        for n in range(1,5):
            for shift in (0,1):
                assert hankel(mu,n,shift)>0
    print("second pair, ell_3,2 and prior tests: PASS")
    print("All exact assertions passed.")

if __name__=="__main__":
    verify()
