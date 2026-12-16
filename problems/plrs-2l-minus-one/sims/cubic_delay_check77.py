from math import gcd

def first_failure(m):
    A,B,C=m,m+1,m-2
    assert m>=7 and m%6 in (1,3)
    L=3*(A+B+C)-5
    dmax=(2*C)//3
    N=A*(C*(B+1)-B*dmax)
    nstar=3*(N-A)+1
    assert nstar == (m**3+3*m*m-10*m+1 if m%6==1 else m**3+4*m*m-9*m+1)
    a,b,c=3*A,3*B//2,C
    def mul(r,k,d):
        u=[0]*(len(r)+d*(k-1))
        for i in range(k):
            for j,x in enumerate(r):u[i*d+j]+=x
        return u
    r=mul(mul([1]*a,b,2),c,3)
    coeff=[2*r[j-1]-r[j] for j in range(1,len(r))]+[2*r[-1]]
    assert len(coeff)==L and min(coeff)>=0 and coeff[0]==1 and coeff[-1]==2
    P=[0]*(nstar//3+2);P[0]=1
    for p in (A,B,C):
        for j in range(p,len(P)):P[j]+=P[j-p]
    D=[P[0]]+[P[i]-P[i-1] for i in range(1,len(P))]
    def q(j):return 0 if j<0 or j%3==2 else D[j//3]
    n=next(j+1 for j in range(nstar) if 1-q(j)+q(j-L)<0)
    assert n==nstar and 1-q(n-1)+q(n-1-L)==-1
    return L,nstar
for m in range(7,100,2):
    if m%6 in (1,3):first_failure(m)
print('32 cubic families exact PASS')
