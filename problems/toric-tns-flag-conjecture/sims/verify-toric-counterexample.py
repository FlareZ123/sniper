#!/usr/bin/env python3
"""Exact rational certificates for the two Solomadin toric TNS conjectures.
No external dependencies. Ray indices are zero-based, new rays appended.
"""
from fractions import Fraction as F
from itertools import combinations
from hashlib import sha256

PATH = [(3,4,1),(3,5,1),(0,4,1),(0,1,1),(4,8,1),(2,8,1),
        (6,10,0),(2,12,0),(6,11,1),(12,14,0),(5,7,1),(2,5,1),
        (6,14,0),(1,2,1),(2,19,1),(10,17,1)]
# Nonedge weights in lexicographic order, for parameter 0.
WEIGHTS = [39,54,57,46,46,40,49,43,62,23,50,29,55,50,54,22,17,14,26,30,10,13,11,36,42,33,90,47,65,63,31,88,24,46,19,118,38,21,43,23,27,26,33,30,27,19,24,37,29,53,54,14,31,11,18,16,5,27,33,37,37,86,38,80,80,39,114,18,41,96,25,34,39,44,73,33,49,38,44,79,40,80,32,36,36,71,81,19,15,72,16,39,25,34,23,15,62,58,8,85,50,9,30,45,27,84,41,41,39,20,43,30,63,56,37,126,85,92,104,66,63,66,61,62,55,76,35,37]

def transpose(A): return list(map(list,zip(*A)))
def matmul(A,B): return [[sum(x*y for x,y in zip(row,col)) for col in transpose(B)] for row in A]
def outer(v,w): return [[x*y for y in w] for x in v]

def solve(A,b):
    """Solve consistent rational system, free variables set to zero."""
    if not A: return []
    m,n=len(A),len(A[0]); C=[list(map(F,row))+[F(x)] for row,x in zip(A,b)]
    piv=[]; i=0
    for j in range(n):
        k=next((k for k in range(i,m) if C[k][j]),None)
        if k is None: continue
        C[i],C[k]=C[k],C[i]; t=C[i][j]; C[i]=[x/t for x in C[i]]
        for k in range(m):
            if k!=i and C[k][j]:
                t=C[k][j]; C[k]=[x-t*y for x,y in zip(C[k],C[i])]
        piv.append(j); i+=1
        if i==m: break
    assert all(not any(row[:-1]) and not row[-1] for row in C[i:])
    ans=[F(0)]*n
    for i,j in enumerate(piv): ans[j]=C[i][-1]
    assert all(sum(x*y for x,y in zip(row,ans))==z for row,z in zip(A,b))
    return ans

def det(A):
    A=[list(map(F,row)) for row in A]; d=F(1); n=len(A)
    for i in range(n):
        k=next((k for k in range(i,n) if A[k][i]),None)
        if k is None: return 0
        if k!=i: A[i],A[k]=A[k],A[i]; d=-d
        t=A[i][i]; d*=t
        for k in range(i+1,n):
            q=A[k][i]/t; A[k]=[x-q*y for x,y in zip(A[k],A[i])]
    return d

def start(k):
    rays=[(1,0,0,0),(0,1,0,0),(-1,-1,k,0),(0,0,1,0),(0,0,0,1),(0,0,-1,-1)]
    facets=[a+b for a in combinations(range(3),2) for b in combinations(range(3,6),2)]
    return rays,facets

def edges(facets): return {e for c in facets for e in combinations(c,2)}
def nonedges(rays,facets): return sorted(set(combinations(range(len(rays)),2))-edges(facets))

def subdiv(rays,facets,a,b):
    assert (a,b) in edges(facets)
    s=len(rays); out=[]
    for c in facets:
        if a in c and b in c:
            out.extend(tuple(sorted((set(c)-{i})|{s})) for i in (a,b))
        else: out.append(c)
    rays=rays+[tuple(x+y for x,y in zip(rays[a],rays[b]))]
    assert len(set(rays))==len(rays) and len(set(out))==len(out)
    assert all(abs(det([rays[i] for i in c]))==1 for c in out)
    return rays,out

def flag(rays,facets):
    E=edges(facets); fs=[set(c) for c in facets]
    for k in range(3,6):
        for c in combinations(range(len(rays)),k):
            if all(e in E for e in combinations(c,2)):
                assert any(set(c)<=f for f in fs),c

def check_gram(rays,facets,B):
    assert B==transpose(B)
    assert not any(x for row in matmul(transpose(rays),B) for x in row)
    assert all(B[i][j]==0 for i,j in nonedges(rays,facets))

def gram_step(rays,facets,B,a,b,mode):
    m=len(rays); allowed={i for c in facets if a in c and b in c for i in c}
    bad=sorted(set(range(m))-allowed); dot=B[a][b]
    if mode==0:
        g=[F(0)]*m; delta=t=-dot
    else:
        assert mode==1
        p=[(row[a]+row[b])/2 for row in B]
        c=solve([[B[i][j] for j in bad] for i in bad],[p[i] for i in bad])
        g=[p[i]-sum(B[i][j]*x for j,x in zip(bad,c)) for i in range(m)]
        assert all(g[j]==0 for j in bad)
        n=(g[a]+g[b])/2; delta=n-dot; t=2*n-dot
    assert delta>=0 and t>=0
    q=[int(i in (a,b)) for i in range(m)]
    C=[[B[i][j]-q[i]*g[j]-g[i]*q[j]+t*q[i]*q[j] for j in range(m)] for i in range(m)]
    D=[g[i]-t*q[i] for i in range(m)]
    B=[row+[x] for row,x in zip(C,D)]+[D+[t]]
    rays,facets=subdiv(rays,facets,a,b)
    check_gram(rays,facets,B)
    return rays,facets,B,delta

def psd_pivots(B):
    A=[row[:] for row in B]; n=len(A); p=[]
    for i in range(n):
        v=A[i][i]; assert v>=0
        if not v:
            assert all(not A[i][j] for j in range(i+1,n))
        else:
            for j in range(i+1,n):
                for k in range(i+1,n): A[j][k]-=A[j][i]*A[i][k]/v
        p.append(v)
    return p

def negative(k=5,path=PATH):
    r,f=start(k); v=list(map(F,[1,1,1,-k,0,0])); B=outer(v,v)
    check_gram(r,f,B); signs=[]
    for a,b,mode in path:
        r,f,B,delta=gram_step(r,f,B,a,b,mode); signs.append(int(delta>0))
    flag(r,f); p=psd_pivots(B); rank=sum(1 for x in p if x>0)
    assert rank>0
    digest=sha256(repr([[str(x) for x in row] for row in B]).encode()).hexdigest()
    print('non-TNS',k,'rays',len(r),'maximal cones',len(f),'rank',rank,'delta signs',signs,'Gram SHA256',digest)
    return f

def positive(k=0,path=PATH,weights=WEIGHTS):
    r,f=start(k)
    for a,b,mode in path: r,f=subdiv(r,f,a,b)
    flag(r,f); U=transpose(r); m=len(r)
    I=list(f[0]); J=[j for j in range(m) if j not in I]
    A=[[row[i] for i in I] for row in U]
    Z=[[F(0)]*len(J) for _ in r]
    for col,j in enumerate(J):
        x=solve(A,[-row[j] for row in U]); Z[j][col]=F(1)
        for i,y in zip(I,x): Z[i][col]=y
    assert not any(x for row in matmul(U,Z) for x in row)
    M=nonedges(r,f); assert len(M)==len(weights)
    Q=[[F(0)]*m for _ in r]
    for (a,b),w in zip(M,weights): Q[a][b]=Q[b][a]=F(w)
    R=matmul(matmul(transpose(Z),Q),Z); p=psd_pivots(R)
    assert len(p)==m-4 and all(x>0 for x in p)
    print('TNS',k,'rays',m,'maximal cones',len(f),'positive pivots',len(p),'determinant',det(R))
    return f

if __name__=='__main__':
    assert negative()==positive()
    print('Identical flag face lattices; exact certificates passed.')
