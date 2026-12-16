#!/usr/bin/env python3
"""Exact PSD schedules and PSD-matrix nullity certificate for the two-phase family."""
from itertools import combinations
from fractions import Fraction as F

def graph(p):
    assert p>=3
    z,w=p,p+1;S=list(range(p+2));n=p+2;edges=list(combinations(range(p),2))+[(z,w)];T=[];blocks=[]
    def add(l,attachments,cycle=False,seed=None):
        nonlocal n
        v=list(range(n,n+l));n+=l
        edges.extend(zip(v,v[1:]))
        if cycle:edges.append((v[0],v[-1]))
        for i,ss in enumerate(attachments):edges.extend((v[i],s) for s in ss)
        if seed is not None:T.append(v[seed])
        blocks.append((v,cycle,attachments))
        return v
    add(1,[[0]],seed=0)
    for i in range(p-1):add(i+2,[[i]]+[[j] for j in range(i)]+[[i+1]],seed=0)
    # Q0: seeded path, first attached to s_p, last to s_1,z,w.
    q0=add(p,[[p-1]]+[[j] for j in range(1,p-1)]+[[0,z,w]],seed=0)
    # Q1: seedless path, first attached to s_1, last to s_2,z,w.
    q1=add(p,[[0]]+[[j] for j in range(2,p)]+[[1,z,w]])
    # Q2: cycle with precolored reserved vertex, then path s2,...,s3.
    q2=add(p,[[0,z,w],[1]]+[[j] for j in range(3,p)]+[[2,z,w]],cycle=True,seed=0)
    for i in range(2,p-1):add(p-i,[[i]]+[[j] for j in range(i+2,p)]+[[i+1,z,w]])
    qp=add(1,[[p-1,z]])
    assert n==p*p+3*p+3 and len(T)==len(S)==p+2
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return a,S,T,blocks,q0,q1,q2,qp

def bits(w):
    while w:
        v=w&-w;w^=v;yield v.bit_length()-1

def mask(vs):return sum(1<<v for v in vs)

def comps(a,w):
    while w:
        c=f=w&-w
        while f:
            v=f&-f;f^=v;z=a[v.bit_length()-1]&w&~c;c|=z;f|=z
        yield c;w^=c

def trace(a,S):
    full=(1<<len(a))-1;W=full^mask(S);tr=[]
    while W:
        H=0;cs=list(comps(a,W))
        for C in cs:
            for i in bits(full^W):
                x=a[i]&C
                if x and not x&(x-1):H|=x
        if not H:return None
        tr.append((len(cs),H));W^=H
    return tr

def inverse(M):
    n=len(M);A=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        v=A[i][i];assert v;A[i]=[x/v for x in A[i]]
        for j in range(n):
            if i==j:continue
            v=A[j][i];A[j]=[x-v*y for x,y in zip(A[j],A[i])]
    return [r[n:] for r in A]

def cert(p):
    a,S,T,blocks,q0,q1,q2,qp=graph(p);k=p+2;z,w=p,p+1
    inv={};B={}
    for v,cycle,atts in blocks:
        m=len(v);M=[[F(4 if i==j else -int(bool(a[u]>>vv&1))) for j,vv in enumerate(v)] for i,u in enumerate(v)]
        A=inverse(M);assert all(x>0 for row in A for x in row)
        inv[tuple(v)]=A;B[tuple(v)]=[[F(int(s in ss)) for s in S] for ss in atts]
    b0=B[tuple(q0)];b1=B[tuple(q1)];b2=B[tuple(q2)];bp=B[tuple(qp)]
    b1[-1][w]=-1
    for r in b2:r[w]*=2
    # Make the Qp contribution strictly smaller than the Q2 z contribution for s_p.
    def gram(v,i,j):
        b=B[tuple(v)];A=inv[tuple(v)];return sum(b[x][i]*A[x][y]*b[y][j] for x in range(len(v)) for y in range(len(v)))
    bp[0][z]=min(F(1),gram(q2,p-1,z)/(2*inv[tuple(qp)][0][0]))
    for s in range(p):
        az=sum(gram(v,s,z) for v,_,_ in blocks if v not in (q0,q1));aw=sum(gram(v,s,w) for v,_,_ in blocks if v not in (q0,q1))
        assert 0<az<aw
        i0=next(i for i,row in enumerate(b0) if row[s]);i1=next(i for i,row in enumerate(b1) if row[s])
        b0[i0][s]=-(az+aw)/(2*inv[tuple(q0)][i0][-1]);b1[i1][s]=(aw-az)/(2*inv[tuple(q1)][i1][-1])
    for i,j in combinations(S,2):
        c=sum(gram(v,i,j) for v,_,_ in blocks)
        assert bool(c)==bool(a[i]>>j&1),(p,i,j,c)
    # A strictly diagonally dominant symmetric positive block, Schur complement zero.
    return len(a)

def main():
    for p in range(3,31):
        a,S,T,*_=graph(p);k=p+2;n=len(a);f=trace(a,S);s=trace(a,T)
        assert len(f)==1 and len(s)==n-k and all(c==1 and h.bit_count()==1 for c,h in s)
    print('28 exact schedules PASS')
    for p in range(3,13):print('matrix certificate',p,cert(p),'PASS')
if __name__=='__main__':main()
