#!/usr/bin/env python3
"""Exact replay: all symmetric matrices counted by rank DP, not enumerated at the asserted sizes."""
from functools import lru_cache
from itertools import product
from math import comb
from fractions import Fraction as F

@lru_cache(None)
def sym_counts(n, q):
    if n == 0:
        return (1,)
    out = [0] * (n + 1)
    for r, a in enumerate(sym_counts(n - 1, q)):
        out[r] += a * q**r
        out[r+1] += a * q**r * (q-1)
        if r+2 <= n:
            out[r+2] += a * (q**(n-1)-q**r) * q
    assert sum(out) == q**(n*(n+1)//2)
    return tuple(out)

@lru_cache(None)
def col_counts(c, j, q):
    if c == j:
        return sym_counts(c, q)
    out = [0] * (c+1)
    for r,a in enumerate(col_counts(c,j-1,q)):
        out[r] += a*q**r
        if r<c:
            out[r+1] += a*(q**c-q**r)
    return tuple(out)

@lru_cache(None)
def sub_counts(i,j,c,q):
    if i == c:
        return col_counts(c,j,q)
    out = [0] * (min(i,j)+1)
    for r,a in enumerate(sub_counts(i-1,j,c,q)):
        out[r] += a*q**r
        if r<j:
            out[r+1] += a*(q**j-q**r)
    assert sum(out) == q**(i*j-c*(c-1)//2)
    return tuple(out)

def moments(m,q):
    d = m*(m+1)//2
    bases = axis = bmax = 0
    for i in range(m+1):
        for j in range(m+1):
            for c in range(max(0,i+j-m),min(i,j)+1):
                mult = comb(m,i)*comb(i,c)*comb(m-i,j-c)
                cnt = sub_counts(i,j,c,q)
                lift = q**(d-i*j+c*(c-1)//2)
                axis += mult*3**(m-j)*sum(v*(-1)**(j-r) for r,v in enumerate(cnt))*lift
                if i == j:
                    bases += mult*4**(m-i)*cnt[-1]*lift
                    bmax += mult*4**(m-i)
    total = q**d
    delta = F(1,q**m)+sum(F(comb(m,a),q**(a*(m-a))) for a in range(1,m//2+1))
    return F(bases,total),F(axis,total),bmax,delta

def rank(mat,q):
    rows=[list(r) for r in mat]
    if not rows:return 0
    j=0
    for c in range(len(rows[0])):
        k=next((k for k in range(j,len(rows)) if rows[k][c]%q),None)
        if k is None:continue
        rows[j],rows[k]=rows[k],rows[j]
        v=pow(rows[j][c]%q,-1,q)
        rows[j]=[(a*v)%q for a in rows[j]]
        for k in range(j+1,len(rows)):
            v=rows[k][c]
            rows[k]=[(a-v*b)%q for a,b in zip(rows[k],rows[j])]
        j+=1
        if j==len(rows):break
    return j

def symmetric_matrices(m,q):
    coords=[(i,j) for i in range(m) for j in range(i,m)]
    for vals in product(range(q),repeat=len(coords)):
        S=[[0]*m for _ in range(m)]
        for (i,j),v in zip(coords,vals):S[i][j]=S[j][i]=v
        yield S

def literal_moments(m,q):
    B=T=Tdual=0
    count=0
    for S in symmetric_matrices(m,q):
        mat=[]
        for i in range(m):
            e=[int(i==j) for j in range(m)]
            mat.append(e+e+[S[i][j] for j in range(m)]+[0]*m)
        for i in range(m):
            e=[int(i==j) for j in range(m)]
            mat.append([0]*(2*m)+e+e)
        b=t=td=0
        for mask in range(1<<(4*m)):
            ix=[i for i in range(4*m) if mask>>i&1]
            r=rank([[row[i] for i in ix] for row in mat],q)
            b+=len(ix)==r==2*m
            t+=(-1)**(len(ix)-r)
            td+=(-1)**(2*m-r)
        assert t==td and b>0
        B+=b;T+=t;Tdual+=td;count+=1
    assert T==Tdual
    return F(B,count),F(T,count)

def finite_k3(m):
    q=2;s=2*m;n=6*m
    dg=2*sum(F(comb(n,a)*(2**a-1),2**s+1) for a in (1,2))
    dc=F(0);dp=F(0);ordinary=F(0)
    for a in range(1,n//2+1):
        if a>=2:
            u=min(s,a-a//3)//2
            dc+=F(8*comb(n,a),2**(u*max(0,s-a)+u*(u+1)//2))
            ordinary+=F(8*comb(n,a),2**(u*(max(0,s-a)+u)))
        u=a//6+1
        dp+=F(8*comb(n,a),2**(u*max(0,s-a)+u*(u+1)//2))
    c=[1]
    for _ in range(m):
        out=[0]*(len(c)+2)
        for i,v in enumerate(c):
            out[i]+=v;out[i+1]+=3*v;out[i+2]+=3*v
        c=out
    J=sum(v*v for v in c)
    complement=F(1)
    for i in range(1,13):complement*=1-F(1,2**i)
    complement*=1-F(1,2**12)
    assert complement>F(2887,10000)
    assert dg+dc+dp < F(1,2**400)
    assert dg+ordinary < F(1,2**400)
    bound=F(999,1000) if m==237 else F(981,1000)
    assert (F(2887,10000)-dg-dc-dp)*J*bound>48**m
    if m==238:assert (F(2,7)-dg-ordinary)*J*F(991,1000)>48**m
    print('k=3:',n,'elements, Lagrangian + two bases; ratio <',bound,'bad < 2^-400')

if __name__=='__main__':
    for q in (2,3):
        for m in (1,2):
            assert literal_moments(m,q)==moments(m,q)[:2]
    print('Tiny literal matroid rank-sum checks pass (2 fields, m=1,2).')
    for q,m,bound in ((2,29,F(23,25)),(3,22,F(193,200)),(4,20,F(24,25)),(5,19,F(24,25)),(7,18,F(24,25)),(8,18,F(93,100)),(9,17,F(993,1000)),(16,17,F(94,100))):
        B,T,U,delta=moments(m,q)
        assert bound*B-T>bound*delta*U
        print('q=',q,'n=',4*m,'ratio <',bound,'E[T]/E[B]=',float(T/B))
    finite_k3(237);finite_k3(238)
