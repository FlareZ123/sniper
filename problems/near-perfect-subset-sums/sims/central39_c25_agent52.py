#!/usr/bin/env python3
"""Exhaustive C25 profile census and three packing obstructions for r39,m78.
Run from any directory with Python3, numpy, g++ (C++17).
All arithmetic is exact integer modular arithmetic.
"""
import numpy as np
import itertools as I
import math, collections, subprocess, tempfile
from pathlib import Path
from central39_c7_c14_agent52 import incidence, feasible

R=39; N=math.comb(78,39)
SCALARS=((18,15,15,15,15),(17,16,15,15,15),(16,16,16,15,15))
UNITS=[i for i in range(25) if i%5]
def rref(a,p):
    a=np.array(a,dtype=np.int64)%p
    j=0;piv=[]
    for i in range(a.shape[1]):
        nz=np.flatnonzero(a[j:,i])
        if not len(nz): continue
        k=j+nz[0]; a[[j,k]]=a[[k,j]]
        a[j]=a[j]*pow(int(a[j,i]),-1,p)%p
        factors=a[:,i].copy(); factors[j]=0
        a=(a-factors[:,None]*a[j])%p
        piv.append(i); j+=1
        if j==a.shape[0]: break
    return a[:j],piv

def null(a,p):
    b,piv=rref(a,p); d=a.shape[1]
    free=[i for i in range(d) if i not in piv]
    K=np.zeros((len(free),d),dtype=np.int64)
    for j,i in enumerate(free):
        K[j,i]=1
        for l,k in enumerate(piv): K[j,k]=-b[l,i]%p
    assert np.all(a@K.T%p==0)
    return K

def affine(A,b,p):
    rr,piv=rref(np.column_stack([A,b]),p); d=A.shape[1]
    if d in piv:return None,None
    x=np.zeros(d,dtype=np.int64)
    for i,j in enumerate(piv):x[j]=rr[i,-1]
    assert np.all((A@x-b)%p==0)
    return x,null(A,p)

def comps(n,k):
    if k==1:yield (n,);return
    for a in range(n+1):
        for b in comps(n-a,k-1):yield (a,)+b
def vectors(d):
    return np.zeros((1,0),dtype=np.int64) if d==0 else np.array(list(I.product(range(5),repeat=d)),dtype=np.int64).reshape(-1,d)
ST=[[0]*5 for _ in range(5)];ST[0][0]=1
for k in range(1,5):
    for j in range(1,k+1):ST[k][j]=ST[k-1][j-1]+j*ST[k-1][j]
MUL=[m for s in range(5) for m in comps(s,5)];idx={m:i for i,m in enumerate(MUL)};L=len(MUL);zero=idx[(0,)*5]
pairs=[(i,j,idx[tuple(a+b for a,b in zip(m,n))]) for i,m in enumerate(MUL) for j,n in enumerate(MUL) if sum(m)+sum(n)<=4]
I0,J0,K0=map(np.array,zip(*pairs))

def mul(a,b):
    c=np.zeros(L,dtype=np.int64);np.add.at(c,K0,a[I0]*b[J0]);return c%5

def data(n):
    B=np.zeros((5,L,5),dtype=np.int64)
    for i,m in enumerate(MUL):
        j=sum(m);F=np.zeros((R-j+1,25),dtype=np.int64);F[0,0]=1
        for a,c in enumerate(n):
            for _ in range(c-m[a]):F[1:]=(F[1:]+np.roll(F[:-1],a,axis=1))%5
        X=np.roll(F[-1],sum(a*c for a,c in enumerate(m))).reshape(5,5)
        for k in range(5):B[k,i]=(np.arange(5)**k@X)%5
    Q=np.zeros((5,5,L),dtype=np.int64)
    for k in range(1,5):
        for a in range(5):
            for j in range(1,k+1):
                m=[0]*5;m[a]=j;Q[k,a,idx[tuple(m)]]=((-1)**(j-1)*math.factorial(j-1)*ST[k][j])%5
    M=[Q[k]@B[0] for k in range(5)]
    return B,Q,[m.T%5 for m in M]

def records(n,tag):
    B,Q,M=data(n)
    t1,K1=affine(M[1],-B[1,zero],5);T1=(t1+vectors(len(K1))@K1)%5
    Z2=vectors(len(null(M[2],5)))@null(M[2],5)%5
    Q22=np.array([[3*mul(a,b)@B[0] for b in Q[2]] for a in Q[2]])%5
    out=[]
    target4=(N//25*sum(pow(x,4,5) for x in range(5)))%5
    for t in T1:
        if t[0] or (tag>1 and t[1]):continue
        A=t@Q[1]%5;A2=mul(A,A);A3=mul(A2,A);A4=mul(A3,A)
        b2=(A2@B[0]+2*A@B[1]+B[2,zero])%5
        t2,_=affine(M[2],-b2,5)
        if t2 is None:continue
        b3=(A3@B[0]+3*A2@B[1]+3*A@B[2]+B[3,zero])%5
        b4=(A4@B[0]+4*A3@B[1]+6*A2@B[2]+4*A@B[3]+B[4,zero])%5
        C32=np.array([3*(mul(A,x)@B[0]+x@B[1]) for x in Q[2]]).T%5
        C43=np.array([4*(mul(A,x)@B[0]+x@B[1]) for x in Q[3]]).T%5
        C42=np.array([6*(mul(A2,x)@B[0]+2*mul(A,x)@B[1]+x@B[2]) for x in Q[2]]).T%5
        A34=np.block([[M[3],np.zeros((5,5),dtype=np.int64)],[C43,M[4]]])
        K34=null(A34,5);J=null(A34.T,5)
        T2=(t2+Z2)%5
        rhs3=(-b3-T2@C32.T)%5
        rhs4=(target4-b4-T2@C42.T-np.einsum('ia,aby,ib->iy',T2,Q22,T2))%5
        rhs=np.concatenate([rhs3,rhs4],axis=1)
        mask=np.all(rhs@J.T%5==0,axis=1)
        for u,v in zip(T2[mask],rhs[mask]):
            x,K=affine(A34,v,5);assert x is not None and np.array_equal(K,K34)
            out.append([len(K),*t.tolist(),*u.tolist(),*x.tolist(),*K.reshape(-1).tolist()])
    assert len(out)==625
    assert sum(5**a[0] for a in out)==(1953125 if tag==2 else 9765625)
    return str(len(out))+'\n'+''.join(' '.join(map(str,a))+'\n' for a in out)

def canonical(E):
    return min(tuple(sorted((u*x+v)%25 for x in E)) for u in UNITS for v in range(25))
ES=sorted(set(canonical(E) for E in I.combinations_with_replacement(range(25),3)))
assert len(ES)==9

def census():
    expected=[(9765625,9704775,485498,718,896,12,3,3,3),
              (1953125,1943920,1943920,3418,3555,29,4,3,3),
              (9765625,9734600,4867302,7700,9065,95,5,3,3)]
    ans=set()
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'c25'
        subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_suffix('.cpp')),'-o',str(exe)],check=True)
        for tag,n in enumerate(SCALARS,1):
            proc=subprocess.run([str(exe),str(tag),str(N//25%25)],input=records(n,tag),text=True,capture_output=True,check=True)
            line=proc.stderr.strip().splitlines()[-1].split()
            assert line[:2]==['DONE',str(tag)]
            stat=tuple(int(x) for x in line[2:] if x.isdigit())
            assert stat==expected[tag-1],stat
            print('census',tag,stat,flush=True)
            for s in proc.stdout.splitlines():
                t,*v=map(int,s.split());assert t==tag and len(v)==25 and min(v)>=3 and sum(v)==78
                E=tuple(i for i,c in enumerate(v) for _ in range(c-3))
                assert len(E)==3
                incidence(v) # exact uniformity, not merely modular filters
                ans.add(canonical(E))
    assert ans==set(ES)
    print('all nine affine types',ES,flush=True)

def operator(E):
    A=np.zeros((25,25),dtype=np.int64);B=np.zeros((5,25),dtype=np.int64)
    for x in range(25):
        for k in range(4):
            for J in I.combinations(E,k):
                A[((14-k)*x+sum(J))%25,x]+=(-1)**k
                B[((4-k)*x+sum(J))%5,x]+=(-1)**k
    D=A-np.roll(A,5,axis=0)
    return np.vstack([D,B]),D

KPRIMES=[(7,2),(23,1),(41,1),(43,1),(47,1),(53,1),(59,1),(61,1),(67,1),(71,1),(73,1)]
def kills_K(A,c):
    return all(feasible(A.T.tolist(),c.tolist(),p,e) for p,e in KPRIMES)

PAIRS={
    (0,0,0):[(1,24),(2,23),(3,22),(4,21),(5,20),(6,19),(7,18),(8,17),(9,16),(10,15),(11,14),(12,13)],
    (0,5,10):[(1,9),(2,8),(3,7),(4,6),(11,24),(12,23),(13,22),(14,21),(15,20),(16,19),(17,18)]}
WHOLE=[
[6,7,9,10,11,13,15,19,22,23,24],
[3,6,9,11,14,15,17,19,20,22,23],
[3,4,5,6,8,9,11,12,14,17,20],
[3,5,6,7,9,14,15,16,17,19,23],
[3,4,5,7,11,14,15,17,18,19,21],
[4,8,9,10,12,13,16,20,21,22,24],
[4,6,7,8,9,10,13,15,16,22,24],
[3,4,6,7,10,14,15,16,18,19,22],
[6,9,13,15,16,17,19,20,22,23,24],
[4,11,13,15,17,18,19,20,21,22,24],
[6,8,9,10,11,12,14,20,22,23,24],
[4,5,6,8,9,12,13,16,17,20,24],
[3,4,5,7,8,9,10,12,14,16,21],
[4,5,6,7,10,12,13,16,18,19,24],
[4,5,8,12,14,16,17,18,20,21,24],
[4,6,10,11,12,13,18,19,20,22,24],
[4,5,6,7,8,9,10,11,12,13,24]]
def packing():
    eye=np.eye(25,dtype=np.int64)
    for E,pairs in PAIRS.items():
        A,D=operator(E)
        assert len({x for pair in pairs for x in pair})==2*len(pairs)
        assert not set(E)&{x for pair in pairs for x in pair}
        for x,y in pairs:assert kills_K(A,eye[x]-eye[y])
        K11=null(D,11)
        Q=np.array([(K11[:,x]-K11[:,y])%11 for x,y in pairs]).T
        V,piv=rref(Q,11);d=len(piv);assert d==2
        X=np.array(list(I.product(range(2),repeat=len(pairs))),dtype=np.int64)
        h=X@np.array([3*(x-y)%25 for x,y in pairs])%25
        sums=X@V.T%11
        best=min(int(np.bincount(h*11+(sums@z)%11,minlength=275).max()) for z in I.product(range(11),repeat=d))
        assert best>16
        print('excluded',E,'minimum peak over 121 possibilities',best,flush=True)
    A,D=operator((0,1,2))
    assert len({tuple(x) for x in WHOLE})==17
    assert all(len(set(x))==11 and min(x)>=3 and max(x)<25 and 3*sum(x)%25==2 for x in WHOLE)
    ref=eye[WHOLE[0]].sum(axis=0)
    for X in WHOLE[1:]:
        c=eye[X].sum(axis=0)-ref
        assert kills_K(A,c)
        assert feasible(D.T.tolist(),c.tolist(),11,1)
    print('excluded (0,1,2): 17 distinct 33-subsets in a C16 coset',flush=True)

if __name__=='__main__':
    census()
    packing()
    print('PASS')
