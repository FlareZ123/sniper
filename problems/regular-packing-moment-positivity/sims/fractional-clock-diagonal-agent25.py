#!/usr/bin/env python3
"""Exact rational diagnostics for fractional-clock packing diagonal theorem."""
from fractions import Fraction as F

def triangle(A,B,C,N):
    row=[F(1)]; out=[row]
    for n in range(1,N+1):
        s=F(0); nxt=[]
        for k in range(n+1):
            if k<n: s+=(A*n+B*k+C)*row[k]
            nxt.append(s)
        row=nxt; out.append(row)
    return out

def dyck_prefixes(n,k):
    if n==k==0: yield ()
    if n>k:
        for p in dyck_prefixes(n-1,k): yield p+(1,)
    if k>0:
        for p in dyck_prefixes(n,k-1): yield p+(0,)

def gamma_increment_product(p,beta,delta):
    r=0; v=F(1)
    for j,up in enumerate(p,1):
        if up:
            v*=delta+beta*j+r
            r+=1
    return v

def det(M):
    M=[list(map(F,row)) for row in M]; v=F(1)
    for k in range(len(M)):
        pivot=next((i for i in range(k,len(M)) if M[i][k]),None)
        if pivot is None: return F(0)
        if pivot!=k: M[k],M[pivot]=M[pivot],M[k];v=-v
        x=M[k][k];v*=x
        for i in range(k+1,len(M)):
            q=M[i][k]/x
            for j in range(k+1,len(M)): M[i][j]-=q*M[k][j]
            M[i][k]=0
    return v

def main():
    entries=paths=scales=hankels=0
    for beta in [F(1,2),F(3,5),F(2,3),F(3,4),F(9,10),F(1)]:
        for delta in sorted({F(0),beta/2,beta,2*beta,1+beta}):
            a=triangle(1+beta,beta,delta-1,12)
            for n in range(8):
                for k in range(n+1):
                    ps=list(dyck_prefixes(n,k)); paths+=len(ps)
                    assert sum((gamma_increment_product(p,beta,delta) for p in ps),F(0))==a[n][k]
                    entries+=1
            for lam in [F(2),F(5,3)]:
                b=triangle(lam*(1+beta),lam*beta,lam*(delta-1),12)
                for n in range(13):
                    for k in range(n+1):
                        assert b[n][k]==lam**n*a[n][k]
                        scales+=1
            for z in [F(0),F(1,3),F(1),F(2)]:
                seq=[sum((x*z**k for k,x in enumerate(row)),F(0)) for row in a]
                for shift in range(2):
                    for n in range(1,7):
                        assert det([[seq[i+j+shift] for j in range(n)] for i in range(n)])>0
                        hankels+=1
            seq=[row[-1] for row in a]
            for shift in range(2):
                for n in range(1,7):
                    assert det([[seq[i+j+shift] for j in range(n)] for i in range(n)])>0
                    hankels+=1
    print(f'{entries} path-sum identities over {paths} paths; {scales} scaling identities; {hankels} positive exact Hankel diagnostics')
if __name__=='__main__': main()
