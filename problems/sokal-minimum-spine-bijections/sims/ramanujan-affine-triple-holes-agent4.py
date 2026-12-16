"""Exact replay of triple-hole projection and signed tail mass."""
from fractions import Fraction as F
from itertools import combinations
from math import comb,factorial,prod

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def inv(A):
    n=len(A);B=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        p=next(j for j in range(i,n) if B[j][i]);B[i],B[p]=B[p],B[i];v=B[i][i];B[i]=[x/v for x in B[i]]
        for j in range(n):
            if j!=i:
                v=B[j][i];B[j]=[x-v*y for x,y in zip(B[j],B[i])]
    return [row[n:] for row in B]
def weights(r,w,A):
    V=[[C(r,a-d) for a in A] for d in range(w)];I=inv(V)
    T=[[sum(I[a][d]*C(i,A[a]-w) for a in range(w))*(-1)**(w+1+d) for i in range(r)] for d in range(w)]
    for d in range(w):
        for _ in range(w-d-1):
            total=F(0)
            for i in reversed(range(r)):total+=T[d][i];T[d][i]=total
    return T
def rising(x,n):return prod(x+j for j in range(n))
def lag(n,y):return [(-1)**(n-j)*C(n,j)*rising(y+j,n-j) for j in range(n+1)]
def det(A):
    B=[list(map(F,row)) for row in A];out=F(1);n=len(B)
    for i in range(n):
        p=next((j for j in range(i,n) if B[j][i]),None)
        if p is None:return F(0)
        if p!=i:B[p],B[i]=B[i],B[p];out=-out
        v=B[i][i];out*=v
        for j in range(i+1,n):
            c=B[j][i]/v
            for k in range(i+1,n):B[j][k]-=c*B[i][k]
    return out
def eval_G(r,i,s,x,Cmom):
    p=lag(r,x+s);q=lag(i,x+s+1)
    return F((-1)**(r-i+1)*sum(p[j]*q[k]*Cmom[s+j+k] for j in range(r+1) for k in range(i+1)),factorial(r)*factorial(i))
def boundary_log(r,s,M,R,Cmom):
    A=[[R[s+i+j] for j in M] for i in range(r)]
    B=inv(A)
    return -sum(B[j][i]*Cmom[s+i+k] for i in range(r) for j,k in enumerate(M))
def projection_check():
    count=0
    for r in range(3,8):
        for A in combinations(range(1,r+2),3):
            M=[m for m in range(r+3) if m not in A]
            T=weights(r,3,A)
            for s in (0,1,3):
                for x in (1,2,5):
                    L=s+2*r+2;R=[rising(x,j) for j in range(L+1)]
                    Cm=[sum(factorial(k-1)*R[j-k] for k in range(1,j+1)) for j in range(L+1)]
                    direct=boundary_log(r,s,M,R,Cm)-boundary_log(r,s,range(3,r+3),R,Cm)
                    pred=sum(F(factorial(r),R[s+r+d])*sum(T[d][i]*eval_G(r,i,s+d,x,Cm) for i in range(r)) for d in range(3))
                    assert direct==pred,(r,A,s,x,direct,pred)
                    count+=1
    return count
def mass_check():
    count=0
    for r in range(3,16):
        for A in combinations(range(1,r+2),3):
            V=[[C(r,a-d) for a in A] for d in range(3)];I=inv(V);T=weights(r,3,A)
            for d in range(3):
                for j in range(r+1):
                    theta=sum(I[a][d]*C(j,A[a]-d) for a in range(3))
                    S=sum(T[d][j:]);assert S==1-theta
                    assert 0<=S<=(1 if d==0 else 3)
                    if d==0 and j<r:assert T[d][j]>=0
                    count+=1
    return count
def ratio_check():
    count=0
    for t in range(0,20):
        for B in combinations(range(t+3),3):
            V=[[C(t,b-d) for b in B] for d in range(3)]
            den=det(V);assert den>0
            for d in range(3):
                if d not in B:continue
                X=[row[:] for row in V];X[d]=[int(b==d) for b in B]
                v=det(X)/den
                assert (-2 if d else 0)<=v<=1,(t,B,d,v)
                count+=1
    return count
if __name__=='__main__':
    print('projection exact comparisons',projection_check(),flush=True)
    print('signed tail mass identities',mass_check(),flush=True)
    print('prefix cofactor ratios',ratio_check(),flush=True)
    assert 8192**3>=216**5
    assert F(4,9)+F(7,256)+F(1,1024)<F(49,100)
    print('PASS')
