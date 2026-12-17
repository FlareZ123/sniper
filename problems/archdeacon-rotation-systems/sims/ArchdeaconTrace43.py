#!/usr/bin/env python3
"""Exact trace-slack replay; analytic proof in triangle-trace-agent43.md."""
from fractions import Fraction as F
from itertools import combinations

def poly(c):return 2048*c**4-5568*c**3+2736*c*c-108*c-81

def constants():
    C=F(21,10); u=1-F(3,4)/C; l=F(2,5)
    f=u*u/(1+u); r=(1-2*l)*f+2*l*u-l*l
    assert u==F(9,14) and r==F(3257,8050)
    assert F(9,4)-F(3,8)*r==F(135129,64400)<C
    assert F(48,23)<F(20983,10000)
    assert poly(F(20983,10000))<0<poly(F(20984,10000))
    for C in (F(2),F(21,10),F(9,4),F(7,3)):
        u=1-F(3,4)/C;g=u*u*(u+2)/(1+u)**2
        assert C-F(9,4)+F(3,8)*g==poly(C)/(32*C*(8*C-3)**2)
    print('exact trace scalar constants passed')

def graphs():
    count=mins=peeled=0
    for n in range(2,7):
        E=list(combinations(range(n),2))
        for bits in range(1<<len(E)):
            A=[[0]*n for _ in range(n)]
            for i,(a,b) in enumerate(E):A[a][b]=A[b][a]=(bits>>i)&1
            deg=list(map(sum,A))
            if max(deg)>(n-1)//2:continue
            M=sum(deg)//2; q=F(2*M,n*n);u=1-2*q
            S=[[1-2*a for a in row] for row in A];U=list(map(sum,S))
            G=[[sum(x*y for x,y in zip(S[a],S[b])) for b in range(n)] for a in range(n)]
            Zn=sum((1-A[a][b])*(U[a]-G[a][b])**2 for a in range(n) for b in range(n))
            Zm=sum(A[a][b]*U[b]**2 for a in range(n) for b in range(n))
            Zc=sum(A[a][b]*G[a][b]**2 for a in range(n) for b in range(n))
            zn,zm,zc=(F(z,n**4) for z in (Zn,Zm,Zc));w=zn+zm;z=w+zc
            V=F(sum(x*x for x in U),n**3)-u*u
            tau=F(sum(S[a][b]*G[a][b] for a in range(n) for b in range(n)),n**3)
            b=sum((A[i][j]+A[j][k]+A[k][i])%2 for i,j,k in combinations(range(n),3))
            ea=F(sum(A[i][j]*G[i][j] for i in range(n) for j in range(n)),n**3)
            assert tau==1-F(12*b,n**3)==u*u+V-2*ea
            assert ea*ea<=q*zc and V<=2*w and (1+u)*w>=q*u*u
            for l in (F(0),F(1,5),F(2,5),F(1,2),u/(1+u)):
                assert z>=(1-2*l)*q*u*u/(1+u)+l*(tau-u*u)-q*l*l
            count+=1
            if any(sum(A[i][j]^((mask>>i)&1)^((mask>>j)&1) for i,j in E)<M for mask in range(1<<(n-1))):continue
            mins+=1;assert tau<=u
            C=F(21,10)
            if b and C*b<=F(n**3,16):
                assert F(n*M,4)-F(n**3,16)*z <=(C-F(3,2))*b
                peeled+=1
    print('degree-bounded graphs, cut-minimal, peeled:',count,mins,peeled)

if __name__=='__main__':constants();graphs()
