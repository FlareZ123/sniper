#!/usr/bin/env python3
"""Independent exact coefficient verification and automaton checks.
No external dependencies.  This checks, but does not replace, the proof.
"""
from itertools import product
import random


def basis_tables(h):
    n=h+1; M=2*h+1
    B=[[0]*n for _ in range(n)]; B[0][0]=-1;B[0][1]=3
    for i in range(1,h): B[i][i-1]=B[i][i+1]=1
    B[h][h-1]=B[h][h]=1
    P=[[3*int(i==j) for j in range(n)] for i in range(n)]
    Q=[[B[i][j]+int(i==j) for j in range(n)] for i in range(n)]
    bs=[P,Q]
    for _ in range(2,h+1):
        P,Q=Q,[[sum(B[i][k]*Q[k][j] for k in range(n) if B[i][k])-P[i][j]
                 for j in range(n)] for i in range(n)]
        bs.append(Q)
    f=[3]+[2 if i%2 else 1 for i in range(1,M)]+[0]
    out=[]
    for X in bs:
        C=[[0]*(M+1) for _ in range(M+1)]
        for r in range(n):
            for s in range(n):
                assert r!=0 or X[r][s]%3==0
                C[2*r][2*s]=C[M-2*r][M-2*s]=X[r][s]//(3 if r==0 else 1)
        E=[[0]*M for _ in range(M)]
        for i in range(M):
            for j in range(M):
                E[i][j]=(f[i]*C[i][j] if (i-j)%2==0 else (3-f[i+1])*C[i+1][j])-(E[i][j-1] if j else 0)
        out.append((C,E))
    return out


def closed_tables(u):
    h=len(u)-1;M=2*h+1
    C=[[0]*(M+1) for _ in range(M+1)]; E=[[0]*M for _ in range(M)]
    def v(s):return u[min(s,M-s)] if 0<s<M else 0
    for r in range(h+1):
        for j in range(r,h+1):
            i=j-r;t=min(r+j,2*h-r-j)
            z=(3*u[0] if not i else u[i])+sum((-1)**(d-i+1)*u[d] for d in range(i+1,t+1))
            E[2*r][2*j]=E[2*j][2*r]=z
            q=z+2*v(r+j)
            assert r!=0 or q%3==0
            q//=3 if r==0 else 1
            C[2*r][2*j]=C[2*j][2*r]=C[M-2*r][M-2*j]=C[M-2*j][M-2*r]=q
    for i in range(M):
        for j in range(M):
            if (i-j)%2:E[i][j]=2*v((i+j+1)//2)
            elif i%2:E[i][j]=2*C[i][j]-2*v((i+j)//2)
    return C,E


def inequalities(u):
    h=len(u)-1
    return all((3*u[0] if not i else u[i])+sum((-1)**(d-i+1)*u[d] for d in range(i+1,t+1))>=0
               for i in range(h+1) for t in range(i,h+1,2))


def V(a,b):return 2 if b>=2 else int(b==1 or a>=2)
def advance(a,b,u):return b+u,min(a-u,u)


def main():
    bc=0
    for h in range(2,41):
        for d,(C,E) in enumerate(basis_tables(h)):
            u=[int(i==d) for i in range(h+1)]
            assert closed_tables(u)==(C,E),(h,d)
            bc+=1
    rng=random.Random(20261202);rc=0
    for h in range(2,31):
        for _ in range(30):
            u=[rng.randrange(10) for _ in range(h+1)]; C,E=closed_tables(u)
            assert inequalities(u)==all(x>=0 for T in (C,E) for row in T for x in row)
            rc+=1
    tc=0
    for a in range(61):
        for b in range(a+1):
            for u in range(a+1):
                if u==0 and b==0:continue
                aa,bb=advance(a,b,u)
                assert bb<=aa and 1+V(aa,bb)<=u+V(a,b)
                if u>=2: assert 3<=u+V(a,b)
                tc+=1
    eq=0
    for h in range(2,10):
        for seq in product(range(3),repeat=h):
            if not seq[-1]:continue
            u=[3,*seq]
            if not inequalities(u):continue
            k=sum(seq)
            assert k>=h-2
            if seq[-1]>=2:
                assert k>=h+(h%2)
            if k==h-2:
                assert seq[0]==0 and seq[1] in (1,2)
                zeros=[i+1 for i,x in enumerate(seq) if not x]
                assert len(zeros)==seq[1]+1 and all(i%2 for i in zeros)
                if seq[1]==2: assert seq[2]==0
                assert all(x<=1 for x in seq[2:])
                eq+=1
    for h in range(4,101):
        u=[1,0,1,0]+[1]*(h-3)
        assert len(u)==h+1 and inequalities(u) and sum(u[1:])==h-2
    print('PASS basis tables:',bc,'random cone checks:',rc,'automaton transitions:',tc,'equality sequences:',eq,'sharp witnesses: 97')

if __name__=='__main__':main()
