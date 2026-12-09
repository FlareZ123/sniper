#!/usr/bin/env python3
"""Independent exact central leaves, r=4,5,8,9,11. Standard library+C++17."""
from itertools import product
from math import comb
from pathlib import Path
import subprocess, tempfile, re

CASES=[(8,7,1,1,1,1,1,1),(8,7,3,4,1,1,1,1),
       (10,7,3,4,112,7,7,4),(16,13,1,1,28561,91,91,5),
       (16,13,3,5,377,11,11,5),(16,13,5,44,1703,23,23,2),
       (16,13,7,334,1313,37,37,3),(18,17,3,5,1,1,1,1),
       (18,17,7,913,7,7,7,1),(22,19,7,1422,272,112,112,2)]

def primepowers(n):
    p=2
    while p*p<=n:
        q=1
        while n%p==0:n//=p;q*=p
        if q>1:yield p,q
        p+=1
    if n>1:yield n,n

def DP(n,r):
    d=len(n);P=[[0]*d for _ in range(r+1)];P[0][0]=1
    for x,c in enumerate(n):
        for _ in range(c):
            for k in range(r,0,-1):
                P[k]=[a+P[k-1][(y-x)%d] for y,a in enumerate(P[k])]
    return P

def rows(n,r):
    d=len(n);I=[i for i in range(d) if n[i]];P=DP(n,r)
    assert all(v==comb(sum(n),r)//d for v in P[r])
    D=[]
    for x in I:
        E=[1]+[0]*(d-1)
        for k in range(1,r):E=[P[k][y]-E[(y-x)%d] for y in range(d)]
        D.append([E[(y-x)%d] for y in range(d)])
    return I,[[D[j][y]-D[j][0] for j in range(len(I))] for y in range(d)]

def diag(A,p,q):
    n=len(A);m=len(A[0]);A=[list(a%q for a in row) for row in A]
    R=[[int(i==j) for j in range(n)] for i in range(n)]
    C=[[int(i==j) for j in range(m)] for i in range(m)]
    def val(x):
        if not x:return q
        d=1
        while x%p==0:d*=p;x//=p
        return d
    ds=[]
    for k in range(min(n,m)):
        d,i,j=min((val(A[i][j]),i,j) for i in range(k,n) for j in range(k,m))
        if d==q:break
        A[i],A[k]=A[k],A[i];R[i],R[k]=R[k],R[i]
        for X in (A,C):
            for row in X:row[j],row[k]=row[k],row[j]
        u=pow(A[k][k]//d,-1,q)
        for X in (A,R):X[k]=[x*u%q for x in X[k]]
        assert A[k][k]==d
        for i in range(k+1,n):
            assert A[i][k]%d==0;u=A[i][k]//d
            for X in (A,R):X[i]=[(a-u*b)%q for a,b in zip(X[i],X[k])]
        for j in range(k+1,m):
            assert A[k][j]%d==0;u=A[k][j]//d
            for X in (A,C):
                for row in X:row[j]=(row[j]-u*row[k])%q
        ds.append(d)
    assert all(A[i][j]==(ds[i] if i==j and i<len(ds) else 0) for i in range(n) for j in range(m))
    return ds,R,C

def collision(n,r):
    d=len(n);I,A=rows(n,r);k=len(I);K=comb(sum(n),r)//d
    moduli=[(0,[n[i] for i in I]),(d,[i*n[i] for i in I])];local=[]
    for p,q in primepowers(K):
        ds,R,C=diag(A,p,q);local.append((q,ds,R,C))
        for j in range(k):
            h=ds[j] if j<len(ds) else q
            if h>1:moduli.append((h,[row[j] for row in C]))
    def keys(lo,hi):
        cols=[tuple(col[i] for _,col in moduli) for i in range(lo,hi)]
        mods=[h for h,_ in moduli];s=[0]*len(mods);v=[0]*(hi-lo)
        def dfs(i):
            if i==len(cols):yield tuple(s),tuple(v);return
            c=cols[i]
            for sign in (-1,0,1):
                v[i]=sign
                for j,h in enumerate(mods):s[j]=(s[j]+sign*c[j])%h if h else s[j]+sign*c[j]
                yield from dfs(i+1)
                for j,h in enumerate(mods):s[j]=(s[j]-sign*c[j])%h if h else s[j]-sign*c[j]
        yield from dfs(0)
    split=k//2;D={}
    for key,v in keys(0,split):
        if key not in D or any(v):D[key]=v
    for key,v in keys(split,k):
        opp=tuple((-z)%h if h else -z for z,(h,_) in zip(key,moduli))
        if opp not in D:continue
        w=D[opp]+v
        if not any(w):continue
        pos=[I[j] for j in range(k) if w[j]==1];neg=[I[j] for j in range(k) if w[j]==-1]
        assert 0<sum(n[i] for i in pos)==sum(n[i] for i in neg)<=r
        assert (sum(i*n[i] for i in pos)-sum(i*n[i] for i in neg))%d==0
        lam=[0]*d
        for q,ds,R,C in local:
            u=[sum(w[i]*C[i][j] for i in range(k))%q for j in range(k)]
            v0=[u[j]//ds[j] if j<len(ds) else 0 for j in range(d)]
            lam0=[sum(v0[i]*R[i][j] for i in range(d))%q for j in range(d)]
            assert all(sum(lam0[i]*A[i][j] for i in range(d))%q==w[j]%q for j in range(k))
            h=K//q;c=h*pow(h,-1,q);lam=[(a+c*b)%K for a,b in zip(lam,lam0)]
        assert all(sum(lam[i]*A[i][j] for i in range(d))%K==w[j]%K for j in range(k))
        return pos,neg,lam
    raise AssertionError(('no collision',n,r))

def run():
    unsigned={};signed5=[]
    for r in (4,5,8,9,11):
        N=comb(2*r,r);q=N&-N;J=next(j for j in range(r+1) if comb(2*r-j,r-j)%2)
        assert J==q-1 and q==1<<r.bit_count()
        assert [b for b in range(r+1) if comb(b,J)%2]==[b for m,p,b,*_ in CASES if m==2*r]
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'central_signed')
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('central_parity_moments_agent34.cpp')),'-o',exe],check=True)
        for m,p,b,aff,leaf,valid,exact,norb in CASES:
            lines=subprocess.check_output([exe,str(m),str(p),str(b)],text=True).splitlines()
            v={k:int(x) for k,x in re.findall(r'(affine|leaves|valid residues|exact|unsigned orbits)=(\d+)',lines[0])}
            assert list(v.values())==[aff,leaf,valid,exact,norb],lines[0]
            j=lines.index('SIGNED');U=[tuple(map(int,l.strip(',').split(','))) for l in lines[1:j]]
            S=[tuple(map(int,l.strip(',').split(','))) for l in lines[j+1:]]
            assert len(U)==norb and len(S)==exact
            unsigned.setdefault(m,set()).update(U)
            if m==10:signed5=S
            print(lines[0])
    assert [len(unsigned[m]) for m in (8,10,16,18,22)]==[1,4,5,1,2]
    tested=0
    for m in (8,16,18,22):
        for n in sorted(unsigned[m]):
            P,M,L=collision(n,m//2);tested+=1
            print('PASS collision',m,n,P,M,L)
    lifts=set();total=0
    for v in signed5:
        n=[0]*14
        for s in range(2):
            for x in range(7):n[x+7*((x%2)^s)]=v[s*7+x]
        for c in product(*(range(t+1) for t in n)):
            total+=1;w=tuple(n[i]-c[i] for i in range(14))+tuple(c)
            if all(a==9 for a in DP(w,5)[5]):lifts.add(w)
    assert (total,len(lifts))==(4992,20)
    for n in sorted(lifts):
        P,M,L=collision(n,5);tested+=1;print('PASS collision',10,n,P,M,L)
    assert tested==29
    print('PASS all five central radii; 29 literal row-module collision certificates')
if __name__=='__main__':run()
