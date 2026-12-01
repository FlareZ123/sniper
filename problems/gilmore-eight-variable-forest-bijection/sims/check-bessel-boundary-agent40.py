#!/usr/bin/env python3
"""Independent exact diagnostics for Gilmore q-Bessel boundary and matching TP2."""
from collections import defaultdict
from itertools import combinations
from math import comb

ZERO=(0,0,0,0)
ONE={ZERO:1}

def add(a,b,sgn=1):
    out=defaultdict(int,a)
    for key,v in b.items(): out[key]+=sgn*v
    return {k:v for k,v in out.items() if v}

def mul(a,b):
    out=defaultdict(int)
    for A,v in a.items():
        for B,w in b.items():
            out[tuple(i+j for i,j in zip(A,B))]+=v*w
    return dict(out)

def mon(a,ex,c=1):
    return {tuple(i+j for i,j in zip(k,ex)):c*v for k,v in a.items()} if c else {}

def qpow(n): return {(k,0,0,0):comb(n,k) for k in range(n+1)}
def qint(n): return {(k,0,0,0):comb(n,k+1) for k in range(n)}

def lower_inverse(n,weight):
    H=[[{} for _ in range(n)] for _ in range(n)]
    for i in range(n):
        H[i][i]=ONE
        for j in range(i-1,-1,-1): H[i][j]=mul(H[i][j+1],weight(j+1))
    return H

def mm(A,B):
    C=[[{} for _ in B[0]] for _ in A]
    for i,row in enumerate(A):
        for j,a in enumerate(row):
            if a:
                for k,b in enumerate(B[j]):
                    if b: C[i][k]=add(C[i][k],mul(a,b))
    return C

def bessel(N=9):
    m=[[{} for _ in range(N+1)] for _ in range(N+1)]
    m[0][0]=ONE
    moment=[ONE]
    for n in range(1,N+1):
        for k in range(n,0,-1):
            m[n][k]=m[n-1][k-1]
            if k<n:m[n][k]=add(m[n][k],mon(mul(qint(k),m[n][k+1]),(0,0,1,0)))
        a={}
        for k in range(1,n+1):a=add(a,mon(mul(m[n][k],qpow(k*(k-1)//2)),(0,k,0,0)))
        moment.append(a)
    dim=N+1
    L=lower_inverse(dim,lambda h:mon(qint(h),(0,0,1,0)))
    U=lower_inverse(dim,lambda h:mon(qint(h),(1,1,0,0)))
    V=[[{} for _ in range(dim)] for _ in range(dim)]
    for i in range(dim):
        V[i][i]={(0,1,0,0):1}
        if i+1<dim:V[i][i+1]=ONE
    P=mm(mm(L,U),V)
    row=[[ONE]+[{} for _ in range(N)]]
    counts=1
    for n in range(1,N+1):
        row=mm(row,P)
        assert row[0][0]==moment[n],n
        counts+=len(moment[n])
    print('BESSEL boundary: exact moments through n=',N,', nonzero coefficients=',counts,sep='')

def matching_list(points):
    if not points:
        yield ()
        return
    a=points[0]
    for idx in range(1,len(points)):
        b=points[idx]
        for tail in matching_list(points[1:idx]+points[idx+1:]):yield ((a,b),)+tail

def matching_enum(n):
    out=defaultdict(int)
    for M in matching_list(tuple(range(2*n))):
        c=t=d=0
        for (a,b),(u,v) in combinations(M,2):
            if a>u:a,b,u,v=u,v,a,b
            if b<u:d+=1
            elif v<b:t+=1
            else:c+=1
        out[(c,t,d,0)]+=1
    return dict(out)

def matching_paths(n):
    F={(0,0):ONE}
    for level in range(2*n):
        for u in range(n+1):
            d=level-u
            if d<0 or d>u or (u,d) not in F:continue
            v=F[u,d]
            if u<n:F[u+1,d]=add(F.get((u+1,d),{}),v)
            if d<u:
                h=u-d
                w={(j,h-1-j,n-u,0):1 for j in range(h)}
                F[u,d+1]=add(F.get((u,d+1),{}),mul(v,w))
    return F[n,n]

def matching(N=7):
    M=[]; allcoeff=0; allmatchings=0
    for n in range(N+1):
        a=matching_enum(n)
        assert a==matching_paths(n),n
        M.append(a);allcoeff+=len(a);allmatchings+=sum(a.values())
    rectangles=coeff=0
    for a in range(N):
        for b in range(a+1,N):
            for t in range(1,N-b+1):
                p=mul(M[a],M[b+t]);q=mon(mul(M[a+t],M[b]),(0,0,(b-a)*t,0))
                diff=add(p,q,-1)
                assert all(v>=0 for v in diff.values()),(a,b,t)
                rectangles+=1;coeff+=len(diff)
    print('MATCHING: ',allmatchings,' matchings, ',allcoeff,' coefficients, ',rectangles,' strong rectangles / ',coeff,' coefficients',sep='')

if __name__=='__main__':
    bessel()
    matching()
