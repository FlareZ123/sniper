from math import comb, factorial
from fractions import Fraction
from itertools import permutations
from collections import defaultdict

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def B(n):
    if n==0:return 1
    num=sum(C(n+1,k-1)*C(n+1,k)*C(n+1,k+1) for k in range(1,n+1))
    den=n*(n+1)**2//2
    assert num%den==0
    return num//den
def sign(p):return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
def det3(a):return sum(sign(p)*a[0][p[0]]*a[1][p[1]]*a[2][p[2]] for p in permutations(range(3)))
def mul(A,B):
    R=defaultdict(int)
    for (a,b),u in A.items():
        for (c,d),v in B.items():R[a+c,b+d]+=u*v
    return {k:v for k,v in R.items() if v}
def det_bareiss(A):
    A=[list(row) for row in A]; n=len(A);den=1;s=1
    for k in range(n-1):
        if A[k][k]==0:
            j=next((j for j in range(k+1,n) if A[j][k]),None)
            if j is None:return 0
            A[k],A[j]=A[j],A[k];s=-s
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=A[i][j]*p-A[i][k]*A[k][j]; assert num%den==0;A[i][j]=num//den
        for i in range(k+1,n):A[i][k]=0
        den=p
    return s*A[-1][-1]
def check():
    count=0
    for n in range(61):
        S=0
        for k in range(n+1):
            d=det3([[C(n,k+i-j) for j in range(3)] for i in range(3)])
            v=Fraction(1)
            for i in range(3):v*=Fraction(factorial(i)*factorial(n+i),factorial(k+i)*factorial(n-k+i))
            assert d==v;S+=d;count+=1
        assert S==B(n+1)
    print('Exact Toeplitz determinant checks:',count)
    Z=[(1,0),(0,1),(-1,-1)]
    D=defaultdict(int)
    for p in permutations(range(3)):
        a=sum(i*Z[p[i]][0] for i in range(3));b=sum(i*Z[p[i]][1] for i in range(3));D[a,b]+=sign(p)
    W=mul(D,{(-a,-b):v for (a,b),v in D.items()})
    P={(0,0):2, (1,0):1,(-1,0):1,(0,1):1,(0,-1):1,(1,1):1,(-1,-1):1}
    M=W
    for n in range(26):
        assert M.get((0,0),0)==6*B(n+1);M=mul(M,P)
    print('Exact independent Laurent moment checks: 26')
    for k in range(1,51):
        d=det_bareiss([[B(i+j) for j in range(k)] for i in range(k)])
        if d<0: print('First negative leading Hankel determinant: size',k,'det=',d);assert (k,d)==(5,-616);break
    for r in (0,1):
        for k in range(1,13):
            for shift in (0,1):assert det_bareiss([[B(2*(i+j+shift)+r) for j in range(k)] for i in range(k)])>0
    print('Exact parity Hankel checks: 48')
if __name__=='__main__':check()
