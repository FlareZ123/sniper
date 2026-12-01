#!/usr/bin/env python3
"""Exact regression of q-Abel-offset factorization and q-SGS degree bands."""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from itertools import combinations

def ident(R,N):
    return [[R.one if i==j else R.zero for j in range(N)] for i in range(N)]

def matmul(A,B,R):
    N=len(A)
    return [[sum((A[i][h]*B[h][j] for h in range(j,i+1)),R.zero) if j<=i else R.zero for j in range(N)] for i in range(N)]

def qdata(q,N,R):
    Q=[R.one];S=[R.zero]
    for _ in range(N+1):Q.append(Q[-1]*q);S.append(S[-1]+Q[-2])
    G=[[R.one]]
    for i in range(1,N+1):G.append([R.one]+[G[-1][j-1]+Q[j]*G[-1][j] for j in range(1,i)]+[R.one])
    return Q,S,G

def check_factorization(N=8):
    R,q,z,b=ring('q,z,b',ZZ);Q,S,G=qdata(q,N*2,R)
    d=[Q[n]*z+b*S[n] for n in range(N)]
    def stage(i):
        A=ident(R,N)
        for n in range(i,N):
            for k in range(i,n+1):A[n][k]=q**(i*(n-k))*G[n-i][k-i]*d[n]**(n-k)
        return A
    for i in range(N-1):
        L,T=ident(R,N),ident(R,N)
        for k in range(i,N-1):L[k+1][k]=q**(k+1)*d[i]
        for k in range(i,N):
            for n in range(k+1,N):T[n][k]=T[n-1][k]*q**i*b*S[n-i]
        assert stage(i)==matmul(matmul(stage(i+1),L,R),T,R)
    print('PASS stage identities',N-1,'prefix',N,flush=True)

def coeff_triangle(q,y,a,b,N,R):
    Q,S,_=qdata(q,N,R)
    A=[[R.zero for _ in range(N)] for _ in range(N)]
    for n in range(N):
        p=[R.one]
        for i in range(1,n+1):
            c=y+S[i]*a+Q[i]*S[n+1-i]*b
            pp=[R.zero]*(len(p)+1)
            for k,v in enumerate(p):pp[k]+=v*c;pp[k+1]+=v*Q[i]
            p=pp
        for k,v in enumerate(p):A[n][k]=v.exquo(q**(k*(k+1)//2))
    return A

def check_specialization(N=8):
    R,q,z,b,c=ring('q,z,b,c',ZZ);Q,S,G=qdata(q,N,R)
    A=coeff_triangle(q,z+c-b,b+(q-1)*c,b,N,R)
    B=coeff_triangle(q,z-b,b,b,N,R)
    from math import comb
    for n in range(N):
        for k in range(n+1):
            rhs=sum((B[n][j]*comb(j,k)*c**(j-k)*q**((j*(j+1)-k*(k+1))//2) for j in range(k,n+1)),R.zero)
            assert A[n][k]==rhs and all(v>=0 for v in A[n][k].values())
    print('PASS mixed translation',N*(N+1)//2,flush=True)

def det(M,R):
    if len(M)==0:return R.one
    return sum(((-1)**j*M[0][j]*det([r[:j]+r[j+1:] for r in M[1:]],R) for j in range(len(M))),R.zero)

def check_bands(N=7):
    R,q,y,a,b=ring('q,y,a,b',ZZ);A=coeff_triangle(q,y,a,b,N,R)
    count=0
    for m in (1,2,3):
        for I in combinations(range(N),m):
            for J in combinations(range(N),m):
                if any(i<j for i,j in zip(I,J)):continue
                D=sum(i*i-j*j for i,j in zip(I,J))
                f=det([[A[i][j] for j in J] for i in I],R)
                for mon,v in f.items():
                    if mon[0]<=min(I) or mon[0]>D-min(I):assert v>=0,(I,J,mon,v)
                    if mon[1]==0 and mon[0]>=D-min(I):assert v>=0
                count+=1
    print('PASS both q-edge bands',count,flush=True)

if __name__=='__main__':
    check_factorization();check_specialization();check_bands()
