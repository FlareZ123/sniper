from math import comb

def mul(A,B):
    n=len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def eye(n): return [[int(i==j) for j in range(n)] for i in range(n)]
def pascal(n,z): return [[comb(i,j)*z**(i-j) if j<=i else 0 for j in range(n)] for i in range(n)]
def block(n,k,z):
    B=eye(n); P=pascal(n-k,z)
    for i in range(k,n):
        for j in range(k,n): B[i][j]=P[i-k][j-k]
    return B

def inv(L):
    n=len(L); X=eye(n)
    for i in range(n):
        assert L[i][i]==1 and not any(L[i][i+1:])
        for j in range(i): X[i][j]=-sum(L[i][k]*X[k][j] for k in range(j,i))
    return X

def test(n,a,c,d,e):
    z=d+e; x=2*d+e
    W=eye(n)
    for i in range(1,n):
        q=x if i==1 else d
        W[i]=[q*W[i-1][j]+(W[i-1][j-1] if j else 0) for j in range(n)]
    G=eye(n)
    for i in range(1,n): G[i][i-1]=a*(i+c)
    direct=mul(mul(mul(W,G),pascal(n,z)),inv(W))
    U=eye(n);V=eye(n);N=eye(n)
    for i in range(1,n):
        U[i][i-1]=d if i>=2 else 0
        V[i][i-1]=a*(i-1+c)
        N[i][i-1]=z
    M=mul(U,V)
    for i in range(1,n): M[i][i-1]+=a
    predicted=mul(mul(mul(N,block(n,2,d)),M),block(n,1,e))
    assert direct==predicted,(a,c,d,e)
    Kinv=inv(predicted)
    A=[[(-1)**(i+j)*Kinv[i][j] for j in range(n)] for i in range(n)]
    Up=[[0]*n for _ in range(n)]
    for i in range(n):
        Up[i][i]=x if i==0 else d
        if i+1<n: Up[i][i+1]=1
    Q=mul(A,Up)
    R=eye(n)
    for i in range(n):
        for j in range(i): R[i][j]=a*(i+c)*R[i-1][j]
    D=[[int(j==i+1) for j in range(n)] for i in range(n)]
    P=mul(mul(pascal(n,z),R),D)
    p=[1]+[0]*(n-1);q=p[:]
    for m in range(n):
        assert sum(p[j]*x**j for j in range(n))==q[0],(a,c,d,e,m)
        p=[sum(p[k]*P[k][j] for k in range(n)) for j in range(n)]
        q=[sum(q[k]*Q[k][j] for k in range(n)) for j in range(n)]

if __name__=='__main__':
    cases=0
    for a in range(3):
        for c in range(4):
            for d in range(3):
                for e in range(3):
                    test(9,a,c,d,e);cases+=1
    print(f'PASS: {cases} exact factor comparisons and {9*cases} moment comparisons')
