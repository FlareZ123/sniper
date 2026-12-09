#!/usr/bin/env python3
"""Exact certificate for H_{81,29}; Python standard library only."""
from math import comb

M,N=81,29
def rank_counts(m,n):
    out=[]
    for b in range(n+1):
        rows=[[1]+[0]*b]
        for j in range(m):
            v=[0]*(b+1)
            for r,c in enumerate(rows[-1]):
                v[r]+=c*(1<<r)
                if r<b: v[r+1]+=c*((1<<b)-(1<<r))
            rows.append(v)
        assert all(sum(row)==1<<(j*b) for j,row in enumerate(rows))
        out.append(rows)
    return out

def sym_counts(n):
    S=[[1]]
    for s in range(n):
        row=[0]*(s+2)
        for d,c in enumerate(S[-1]):
            z=1<<(s-d)
            row[d]+=c*z
            row[d+1]+=c*z
            if d: row[d-1]+=2*c*((1<<s)-z)
        assert sum(row)==1<<((s+1)*(s+2)//2)
        S.append(row)
    return S

def verify(m=M,n=N):
    R=rank_counts(m,n); S=sym_counts(n)
    L=m*n+n*(n+1)//2
    den=1<<(2*m+n+L+1)
    c=[0,0,0]
    for b in range(n+1):
        for j in range(m+1):
            w=comb(m,j)*3**(m-j)*comb(n,b)
            for r in range(min(j,b)+1):
                s=b-r
                z=w*R[b][j][r] << (L-j*b-s*(s+1)//2)
                for i,k in enumerate((3,4,5)):
                    d=k-j+r
                    c[i]+=z*sum(S[s][t] for t in (d,d-1) if 0<=t<=s)
    # E[j][s]: sum over h of the multinomial factor excluding binom(m,j),
    # multiplied by the TV bound and by 2^m.
    E=[]
    for j in range(m+1):
        row=[0]*(n+1)
        for h in range(m-j+1):
            w=comb(m-j,h) << (m-j-h)
            for s in range(1,n+1):
                if s==1 and h>0: continue
                e=max(0,h-s-1)
                row[s]+=w << (m-e)
        E.append(row)
    err=0
    ed=1<<(3*m+n+m*n)
    for b in range(n+1):
        for j in range(m+1):
            w=comb(m,j)*comb(n,b)
            for r in range(min(j,b)+1):
                err+=w*R[b][j][r]*E[j][b-r] << (m*n-j*b)
    err+=(ed>>m)+(ed>>n)
    print('order',m+n+m*n)
    print('reference coefficient floors at scale 10^12:',*[x*10**12//den for x in c])
    print('TV bound ceiling at scale 10^12:',(err*10**12+ed-1)//ed)
    for i in (0,2):
        assert (c[i]-c[1])*ed>2*err*den
        print('certified gap floor at scale 10^12:',((c[i]-c[1])*ed-2*err*den)*10**12//(den*ed))
    print('PASS: both strict valleys, by exact integer arithmetic')

if __name__=='__main__': verify()
