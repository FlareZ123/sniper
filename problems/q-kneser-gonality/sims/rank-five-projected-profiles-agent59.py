#!/usr/bin/env python3
"""Exact certificate for q=3,4 projected rank-five high profiles.
Uses only the Python standard library. The q=4 profile proof is companion
rank-two-q4-affine-high-profile-agent59.py. No LP or numerical arithmetic.
"""
from fractions import Fraction as Q
from itertools import product,combinations

def rank(A):
    A=[list(map(Q,r)) for r in A]; n=len(A[0]); r=0
    for j in range(n):
        i=next((i for i in range(r,len(A)) if A[i][j]),None)
        if i is None:continue
        A[r],A[i]=A[i],A[r];v=A[r][j];A[r]=[x/v for x in A[r]]
        for i in range(r+1,len(A)):
            if A[i][j]:
                v=A[i][j];A[i]=[x-v*y for x,y in zip(A[i],A[r])]
        r+=1
        if r==len(A):break
    return r

def chk(A,w,b): assert all(sum(x*y for x,y in zip(row,w))==b for row in A)

def geometry(q):
    return {tuple(sorted(2*(q-t)*q+q*q*x for x in n))
        for n in product(range(3),repeat=q)
        if sum(n)%2==0 and (t:=sum(n)//2)<=q}

for q in (3,4):
    MUL=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
    add=lambda a,b: (a+b)%3 if q==3 else a^b
    sub=lambda a,b: (a-b)%3 if q==3 else a^b
    mul=lambda a,b: a*b%3 if q==3 else MUL[a][b]
    def dot(a,b):
        c=0
        for x,y in zip(a,b):c=add(c,mul(x,y))
        return c
    def mv(M,x):return dot(M[:2],x),dot(M[2:],x)
    def det(M):return sub(mul(M[0],M[3]),mul(M[1],M[2]))
    def minus(a,b):return tuple(sub(x,y) for x,y in zip(a,b))
    def scale(a,v):return tuple(mul(a,x) for x in v)
    def norm(v):return scale(next(a for a in range(1,q) if mul(a,next(x for x in v if x))==1),v)
    I=(1,0,0,1);Z=(0,0,0,0);MATS=list(product(range(q),repeat=4))
    PTS=[(1,i) for i in range(q)]+[(0,1)]
    ALLOWED=[M for M in MATS if det(M) and det(minus(M,I))]
    bins=[(x,y) for x in PTS for y in product(range(q),repeat=2) if y not in ((0,0),x)]
    def mat(ms):return [[int(mv(M,x)==y) for M in ms] for x,y in bins]
    def planes(H,coord):
        for l in product(range(q),repeat=3):
            if not any(l) or next(x for x in l if x)!=1:continue
            U=[M for M in H if dot(l,coord(M))==0]
            assert len(U)==q*q
            if all(M==Z or det(M) for M in U):yield l,U
    G=geometry(q)
    if q==3:
        assert G=={(18,18,18),(12,12,30),(12,21,21),(6,24,24),(15,15,24)}
        ms=[M for M in ALLOWED if M[0]==M[3]];A=mat(ms)
        w=[1,1,1,1,1,0,0,0,1,0,1]
        assert len(ms)==rank(A)==len(w)==11;chk(A,w,1)
        S={tuple(add(mul(a,I[i]),mul(b,(0,1,2,0)[i])) for i in range(4)) for a,b in product(range(q),repeat=2)}
        assert len(S)==9 and all(M==Z or det(M) for M in S)
        assert {M for M,v in zip(ms,w) if v}==S-{I,Z}
        H=[M for M in MATS if M[1]==M[2]];ms=[M for M in ALLOWED if M in H];A=mat(ms)
        w0=[0,1,1,0,1,0,0,1,1,0,1,1,0]
        w1=[1,0,0,1,0,1,1,0,1,1,0,0,1]
        assert len(ms)==13 and rank(A)==12;chk(A,w0,1);chk(A,w1,1)
        spaces=[{M for M,v in zip(ms,w) if v}|{I,Z} for w in (w0,w1)]
        for S in spaces:
            assert len(S)==9 and all(M==Z or det(M) for M in S)
            assert all(minus(a,b) in S for a in S for b in S)
        assert spaces[0]&spaces[1]=={scale(a,I) for a in range(q)}
        coord=lambda M:(M[0],M[1],M[3])
    else:
        assert G=={(32,32,32,32),(24,24,24,56),(24,24,40,40),(16,16,48,48),(16,32,32,48),(8,40,40,40)}
        H=[M for M in MATS if M[1]==M[2]];ms=[M for M in ALLOWED if M in H];A=mat(ms)
        spaces=[{tuple(add(mul(a,I[i]),mul(b,g[i])) for i in range(4)) for a,b in product(range(q),repeat=2)} for g in ((0,1,1,2),(0,1,1,3))]
        w0,w1=([int(M in S) for M in ms] for S in spaces)
        assert len(ms)==36 and rank(A)==35;chk(A,w0,1);chk(A,w1,1)
        coord=lambda M:(M[0],M[1],M[3])
    accepted=[];nplane=0
    for l,U in planes(H,coord):
        nplane+=1
        for a in range(1,q**3):
            weights=[a*x+(q**3-a)*y for x,y in zip(w1,w0)]
            f=tuple(sorted(q**4-sum(w for M,w in zip(ms,weights) if dot(l,coord(M))==b) for b in range(q)))
            if f in G:
                assert set(U)==spaces[1 if a<q**3/2 else 0]
                accepted.append((a,l))
    expected={4,5,6,7,8,19,20,21,22,23} if q==3 else {6,8,10,54,56,58}
    assert {a for a,l in accepted}==expected and len(accepted)==len(expected)
    assert nplane==(3 if q==3 else 6)
    print('q=',q,'symmetric normal, admissible lighter counts',sorted(min(a,q**3-a) for a in expected if a<q**3/2),'unique lighter plane; PASS')
    H=[M for M in MATS if add(M[0],M[3])==0]
    ms=[M for M in ALLOWED if add(M[0],M[3])==1];A=mat(ms)
    coord=lambda M:M[:3]
    if q==3:
        w0=[0,1,1,0,0,1,1,0,-1,1,1,1,0,1,0]
        w1=[1,-1,-1,1,1,-1,-1,1,2,-1,-1,-1,1,-1,1]
        assert len(ms)==15 and rank(A)==14;chk(A,w0,1);chk(A,w1,0)
        accepted=[];nplane=0
        for l,U in planes(H,coord):
            nplane+=1
            for a in range(14,28):
                weights=[27*x+a*y for x,y in zip(w0,w1)]
                assert min(weights)>=0
                f=tuple(sorted(81-sum(w for M,w in zip(ms,weights) if dot(l,coord(M))==b) for b in range(q)))
                if f in G:accepted.append((a,l))
        assert nplane==3 and len(accepted)==12 and {a for a,l in accepted}=={14,15,16,17}
        print('q=3 trace-one a in 14,15,16,17; PASS')
    else:
        def weights(f,p):
            out=[]
            for M in ms:
                d=det(M)
                if d==1:
                    i=next(i for i,x in enumerate(PTS) if mv(M,x)==scale(2,x))
                    j=next(j for j,x in enumerate(PTS) if mv(M,x)==scale(3,x))
                    out.append(Q(1,4)+f[i][j]);continue
                cyc=[0]
                for _ in range(4):cyc.append(PTS.index(norm(mv(M,PTS[cyc[-1]]))))
                E=sum(f[cyc[i]][cyc[(i+1)%5]] for i in range(5));Hh=sum(f[cyc[i]][cyc[(i+2)%5]] for i in range(5))
                g=Q(3*E+Hh,10);out.append(p+g if d==2 else Q(3,4)-p-g)
            return out
        f0=[[0]*5 for _ in range(5)];base=weights(f0,Q(0));chk(A,base,1)
        cols=[]
        for i,j in combinations(range(1,5),2):
            f=[[0]*5 for _ in range(5)]
            for u,v in ((0,i),(i,j),(j,0)):f[u][v]=1;f[v][u]=-1
            cols.append([a-b for a,b in zip(weights(f,Q(0)),base)])
        cols.append([a-b for a,b in zip(weights(f0,Q(1)),base)])
        assert len(ms)==44 and rank(A)==37 and rank(list(zip(*cols)))==7
        for col in cols:chk(A,col,0)
        nplane=0
        for l,U in planes(H,coord):
            nplane+=1
            coeff=[]
            for b in range(q):
                inds=[i for i,M in enumerate(ms) if dot(l,coord(M))==b]
                coeff.append((64*sum(base[i] for i in inds),tuple(64*sum(col[i] for i in inds) for col in cols)))
            for k,sign in ((320,-1),(128,1)):
                cc=[c for a,c in coeff if a==k]
                assert len(cc)==2 and cc[0][-1]==cc[1][-1]==sign*256
                assert all(x+y==0 for x,y in zip(cc[0][:-1],cc[1][:-1]))
        assert nplane==6
        sums={a+b for f in G for a,b in combinations(f,2)}
        assert sums=={32,48,64,80,96}
        assert {(x+128)//8 for x in sums}=={20,22,24,26,28}
        print('q=4 trace-one 64p in 20,22,24,26,28; PASS')
