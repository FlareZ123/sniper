#!/usr/bin/env python3
"""Exhaustive radius-39 C7/C14 census and primary lift test. Python 3 + C++17."""
from collections import Counter
from itertools import product
from math import comb
from pathlib import Path
import subprocess
import tempfile
from prime_quotient_digit_lift_agent52 import poly, central, affine_solutions, canonical

M,R,P=78,39,7
N=comb(M,R)
SCALARS={15:(15,10,10,11,10,11,11),12:(12,11,11,11,11,11,11)}

def scalar_candidates():
    pending={a+((M-sum(a))%P,) for a in product(range(P),repeat=P-1)}
    reps=[]
    while pending:
        a=min(pending)
        orbit={tuple(a[(u*x+v)%P] for x in range(P)) for u in range(1,P) for v in range(P)}
        pending.difference_update(orbit)
        reps.append(a)
    assert len(reps)==2877
    lifts=set()
    for a in reps:
        B=(M-sum(a))//P
        dp=poly(a,P,R,P*P)
        F=central(dp,P,R,B,P*P)[R]
        if any((N//P-x)%P for x in F):continue
        Q=central(dp,P,R,B-1,P)
        A=[[sum((comb(P,j)//P)*Q[R-j][(y-x*j)%P] for j in range(1,P))%P for x in range(P)] for y in range(P)]
        rhs=[((N//P-x)//P)%P for x in F]
        for b in affine_solutions(A+[[1]*P],rhs+[B%P],P,B):
            if sum(b)<=B:
                c=tuple(x+P*y for x,y in zip(a,b))
                assert (M-sum(c))%(P*P)==0
                lifts.add(canonical(c))
    assert len(lifts)==26495
    out=[]
    for a in sorted(lifts):
        if sum(a)==M:out.append(a)
        else:
            assert sum(a)==M-P*P
            for i in range(P):
                b=list(a);b[i]+=P*P;out.append(tuple(b))
    assert len(out)==27017
    print('C7 mod7 orbits, mod49 orbits, expanded candidates:',len(reps),len(lifts),len(out),flush=True)
    return out

def incidence(n):
    H=len(n)
    F=[[0]*H for _ in range(R+1)];F[0][0]=1
    for a,c in enumerate(n):
        for _ in range(c):
            for k in range(R,0,-1):
                for y in range(H):F[k][y]+=F[k-1][(y-a)%H]
    assert F[R]==[N//H]*H
    ids=[a for a in range(H) if n[a]]
    cols=[]
    for a in ids:
        E=[1]+[0]*(H-1)
        for k in range(1,R):E=[F[k][y]-E[(y-a)%H] for y in range(H)]
        cols.append([E[(y-a)%H] for y in range(H)])
    return ids,[list(row) for row in zip(*cols)]

def feasible(A,b,p,e):
    q=p**e;m=len(A);n=len(A[0])
    A=[[x%q for x in row] for row in A];b=[x%q for x in b]
    def vp(x):
        if not x:return e
        v=0
        while x%p==0:x//=p;v+=1
        return v
    d=[]
    for k in range(min(m,n)):
        v,i,j=min((vp(A[i][j]),i,j) for i in range(k,m) for j in range(k,n))
        if v==e:break
        A[k],A[i]=A[i],A[k];b[k],b[i]=b[i],b[k]
        for row in A:row[k],row[j]=row[j],row[k]
        g=p**v;u=pow(A[k][k]//g,-1,q)
        A[k]=[x*u%q for x in A[k]];b[k]=b[k]*u%q
        for i in range(k+1,m):
            assert A[i][k]%g==0
            t=A[i][k]//g;A[i]=[(x-t*y)%q for x,y in zip(A[i],A[k])];b[i]=(b[i]-t*b[k])%q
        for j in range(k+1,n):
            assert A[k][j]%g==0
            t=A[k][j]//g
            for row in A:row[j]=(row[j]-t*row[k])%q
        d.append(g)
    assert all(A[i][j]==(d[i] if i==j and i<len(d) else 0) for i in range(m) for j in range(n))
    return all(b[i]%g==0 for i,g in enumerate(d)) and not any(b[len(d):])

def primary_lift(n,ids,D,p,e):
    q=p**e;H=len(n)
    base=[(i%p)*n[i] for i in ids]
    rhs=[(N//H)*(y%p+(q//p-1)*p//2)-sum(a*b for a,b in zip(row,base)) for y,row in enumerate(D)]
    return not any(x%p for x in rhs) and feasible(D,[x//p for x in rhs],p,e-1)

def run():
    assert N==27217014869199032015600 and N%49==0 and N%343 and N%16==0 and N%32
    assert next(j for j in range(R+1) if comb(M-j,R-j)%7)==30
    here=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as d:
        binaries=[]
        for s in ('central39_c7_agent52','central39_c14_agent52'):
            exe=Path(d)/s
            subprocess.run(['g++','-O3','-std=c++17',str(here/(s+'.cpp')),'-o',str(exe)],check=True)
            binaries.append(exe)
        inp=''.join(' '.join(map(str,a))+'\n' for a in scalar_candidates())
        x=subprocess.run([str(binaries[0])],input=inp,text=True,stdout=subprocess.PIPE,check=True)
        a=[tuple(map(int,l.split())) for l in x.stdout.splitlines()]
        assert len(a)==2 and {canonical(t) for t in a}=={canonical(t) for t in SCALARS.values()}
        for t in a:incidence(t)
        x=subprocess.run([str(binaries[1])],text=True,stdout=subprocess.PIPE,check=True)
        records=[tuple(map(int,l.split())) for l in x.stdout.splitlines()]
        assert len(set(records))==len(records)==222
        cnt=Counter()
        for tag,*b in records:
            n=[0]*14
            assert sum(b) in (15,31) and all(0<=x<=y for x,y in zip(b,SCALARS[tag]))
            for a in range(7):
                for s in (0,1):n[a+7*((a%2)^s)]=b[a] if s else SCALARS[tag][a]-b[a]
            ids,D=incidence(n)
            ok2=primary_lift(n,ids,D,2,4)
            ok7=primary_lift(n,ids,D,7,2)
            cnt[tag,ok2,ok7]+=1
        print('C14 primary lift counts (tag, C16-compatible, C49-compatible):',sorted(cnt.items()))
        assert cnt=={(15,True,True):2,(12,True,True):169,(12,False,True):51}
    print('PASS: 171 primary-lift-compatible C14 profiles; no complete exclusion claimed.')

if __name__=='__main__':run()
