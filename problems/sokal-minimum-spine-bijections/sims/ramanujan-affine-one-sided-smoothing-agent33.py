from fractions import Fraction
from math import comb
from functools import lru_cache

@lru_cache(None)
def power(k,i,j):
    p=[1]
    for h in range(1,k+1):
        q=[0]*(len(p)+1)
        for l,b in enumerate(p): q[l]+=h*b; q[l+1]+=b
        p=q
    return sum(b*comb(i,j-l)*k**(i-j+l) for l,b in enumerate(p) if 0<=j-l<=i)

def det(M):
    M=[list(map(Fraction,row)) for row in M]; n=len(M); d=Fraction(1)
    for i in range(n):
        j=next((j for j in range(i,n) if M[j][i]),None)
        if j is None:return 0
        if j!=i:M[i],M[j]=M[j],M[i];d=-d
        v=M[i][i]; d*=v
        for j in range(i+1,n):
            vj=M[j][i]/v
            for l in range(i+1,n):M[j][l]-=vj*M[i][l]
    return d

def h(values,n):
    c=[1]+[0]*n
    for w in values:
        for i in range(1,n+1): c[i]+=w*c[i-1]
    return c[n]

def direct(k,r):
    I=range(r); J=range(k-1,k+r-1)
    M=[[power(k,i,j) for j in J] for i in I]
    C=[[(j+2)*power(k,i,j+1)-(i+1)*power(k,i-1,j)*(i>0)-2*int(i==0)*power(k-1,0,j) for j in J] for i in I]
    d=0
    for i in I:
        A=M[:];A[i]=C[i];d+=det(A)
    return d

def formula(k,r):
    v=list(range(1,k+1))
    return (k+r)*h(v,r-1)-2*h(v+[k],r-1)

if __name__=='__main__':
    n=0
    for k in range(1,8):
        for r in range(1,15):
            assert direct(k,r)==formula(k,r),(k,r,direct(k,r),formula(k,r));n+=1
    for k in range(1,101):
        H=sum((Fraction(1,j) for j in range(1,k)),Fraction(0))
        b=2*k*H-k+2
        r=b.numerator//b.denominator+1
        assert formula(k,r)<0,(k,r)
    print(n,'exact determinant identities and 100 explicit threshold margins PASS')
    for k in range(1,8):
        r=next(r for r in range(1,1000) if formula(k,r)<0)
        print(k,r,formula(k,r))
