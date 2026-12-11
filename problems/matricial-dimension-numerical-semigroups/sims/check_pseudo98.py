"""Independent literal Fraction-matrix replay of the reduced-cycle construction."""
from fractions import Fraction as Q
from itertools import product


def mul(A,B):
    n=len(A)
    return [[sum((A[i][k]*B[k][j] for k in range(n) if A[i][k] and B[k][j]),Q(0))
             for j in range(n)] for i in range(n)]


def mat(m,a,k):
    I=[j for j in range(m) if j!=k]
    return [[Q(2**(1+a[i]),2**a[j]) * (int((j-1)%m==i)-int((k-1)%m==i))
             for i in I] for j in I]


def is_integral(A):
    return all(x.denominator==1 for row in A for x in row)


def check(m,a,k,N):
    A=mat(m,a,k)
    I=[j for j in range(m) if j!=k]
    P=[[Q(i==j) for j in I] for i in I]
    C=max(a[j] for j in I)
    for n in range(N+1):
        expected=n>=a[n%m] or n>=C
        assert is_integral(P)==expected,(m,a,n)
        formula=[[Q(2**(n+a[i]),2**a[j]) * (int((j-n)%m==i)-int((k-n)%m==i))
                  for i in I] for j in I]
        assert P==formula,(m,a,n,'matrix formula')
        P=mul(A,P)
    return N+1


def main():
    cases=0;powers=0
    for m in range(3,19):
        a=[0]+[3*m-2 if j==m-2 else m+j for j in range(1,m)]
        N=3*m+3
        assert all((n>=a[n%m])==(n==0 or m<=n<=2*m-3 or n>=2*m-1) for n in range(N+1))
        powers+=check(m,a,m-2,N);cases+=1
    # All Apéry tables for multiplicities 2..5 and Kunz entries 1..3,
    # retaining the exact closure inequalities. This tests the new
    # general formula including cases where the quotient fills gaps.
    for m in range(2,6):
        for K in product(range(1,4),repeat=m-1):
            a=[0]+[m*K[j-1]+j for j in range(1,m)]
            if any(a[(i+j)%m]>a[i]+a[j] for i in range(m) for j in range(m)):
                continue
            k=max(range(m),key=a.__getitem__)
            powers+=check(m,a,k,max(a)+m);cases+=1
    print(f'PASS: {cases} matrices, {powers} actual exact matrix powers and formula/integrality comparisons')

if __name__=='__main__':main()
