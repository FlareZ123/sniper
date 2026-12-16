"""Finite exact dense-prefix certificate in c in [0,1]."""
from math import comb,factorial,prod
from itertools import combinations
import sys

def det(M):
    n=len(M); M=[list(r) for r in M]; sg=1; prev=1
    for k in range(n-1):
        if M[k][k]==0:
            j=next((i for i in range(k+1,n) if M[i][k]),None)
            if j is None:return 0
            M[k],M[j]=M[j],M[k];sg=-sg
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=p*M[i][j]-M[i][k]*M[k][j]
                q,rem=divmod(num,prev)
                assert rem==0
                M[i][j]=q
            M[i][k]=0
        prev=p
    return sg*M[-1][-1]

def matmul(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]

def matrices(r,p,z,u,bound=False):
    n=r+p+1
    g=[i+(i+1)*u for i in range(n)]
    R=[[prod(g[j+1:i+1]) if i>=j else 0 for j in range(n)] for i in range(n)]
    T=[[comb(i+1,j)*z**(i+1-j) if j<=i+1 else 0 for j in range(n)] for i in range(n)]
    Q=matmul(T,R)
    V=[[int(i==j) for j in range(n)] for i in range(r)]
    A=[];H=[]
    for t in range(1,p+1):
        VV=matmul(V,Q)
        DD=[[(g[j+1]*(VV[i][j+1] if j+1<n else 0))+ (1 if bound else -1)*(1+2*u)*(V[0][j] if i==0 else 0) for j in range(n-1)] for i in range(r)]
        if t<p:
            A.append([VV[i][0] for i in range(r)]);H.append([DD[i][0] for i in range(r)])
        else:
            A.extend([[VV[i][j] for i in range(r)] for j in range(r+p)]);H.extend([[DD[i][j] for i in range(r)] for j in range(r+p)])
        V=VV
    return A,H

def test(r,p):
    A,H=matrices(r,p,1,1,True)
    # all coefficients of A and both pieces of H are nonnegative in the bounding evaluation.
    M=max(max(col) for col in A);N=max(max(col) for col in H)
    B=r*factorial(r)*N*M**(r-1)
    bits=(2*B+1).bit_length()
    base=1<<bits
    stride=r*(r-1+p)+2
    A,H=matrices(r,p,base,base**stride)
    neg=[];count=0;ncoeff=0;positive=0
    for K in combinations(range(len(A)),r):
        v=sum(det(list(zip(*(H[j] if s==i else A[j] for i,j in enumerate(K))))) for s in range(r))
        # Balanced radix, exact recovery: each coefficient abs <= B < base/2.
        exp=0
        while v:
            v,b=divmod(v,base)
            if b>=base//2:
                neg.append((K,exp%stride,exp//stride,b-base));break
            if b:positive+=1
            exp+=1
            ncoeff+=1
        count+=1
        if neg:break
    print('r,p',r,p,'bits',bits,'stride',stride,'tested minors',count,'decoded',ncoeff,'positive',positive,'negative',neg[:1],flush=True)
    return not neg
if __name__=='__main__':
    args=list(map(int,sys.argv[1:])) or [3,3,4,3,5,3]
    assert len(args)%2==0
    for r,p in zip(args[::2],args[1::2]):
        assert test(r,p)
