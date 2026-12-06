#!/usr/bin/env python3
"""Exhaustive ternary whole-fibre relation test on the 54 C44 orbits.
Use: python whole_fibre_agent10.py c44.out ./whole_fibre_agent10
Requires numpy and the companion C++17 AVX2 executable.
"""
import math,sys,subprocess,tempfile
import numpy as np
m,r,h=78,39,44
N=math.comb(m,r)
primes=[73,71,67,61,59,53,47,43,41,23,7]
def canon(row):return min(tuple(row[4*((x*u)%11)+s] for x in range(11) for s in range(4)) for u in range(1,11))
def cyclic(row):return [row[4*(i%11)+(i%4)] for i in range(44)]
def incidence(n):
    P=np.zeros((r+1,h),dtype=object);P[0,0]=1;t=0
    for i,c in enumerate(n):
        for _ in range(c):
            t+=1;k=min(t,r);P[1:k+1,:]+=np.roll(P[:k,:],i,axis=1)
    assert t==m and all(x==N//h for x in P[r])
    D=np.zeros((h,h),dtype=object)
    for i,c in enumerate(n):
        assert c>0
        E=P[0].copy()
        for j in range(1,r):E=P[j]-np.roll(E,i)
        D[:,i]=np.roll(E,i)
    return D
# Invertible row/column diagonalization for prime or prime-square modulus.
def kernel(D,q):
    A=np.asarray(D%q,dtype=np.int64).copy();n=A.shape[1];m=A.shape[0];C=np.eye(n,dtype=np.int64);p=next(i for i in range(2,q+1) if q%i==0);d=[]
    assert q in (p,p*p)
    for k in range(min(m,n)):
        B=A[k:,k:];u=np.argwhere(B%p!=0)
        if len(u)==0:
            u=np.argwhere(B!=0)
            if len(u)==0:break
        i,j=u[0]+k;v=math.gcd(int(A[i,j]),q)
        A[[i,k]]=A[[k,i]];A[:,[j,k]]=A[:,[k,j]];C[:,[j,k]]=C[:,[k,j]]
        z=pow(int(A[k,k])//v,-1,q);A[k]=A[k]*z%q
        assert np.all(A[k+1:,k]%v==0) and np.all(A[k,k+1:]%v==0)
        A[k+1:]=(A[k+1:]-(A[k+1:,k]//v)[:,None]*A[k])%q
        a=A[k,k+1:]//v;A[:,k+1:]=(A[:,k+1:]-A[:,k,None]*a)%q;C[:,k+1:]=(C[:,k+1:]-C[:,k,None]*a)%q
        d.append(v)
    diag=np.zeros_like(A)
    for j,v in enumerate(d):diag[j,j]=v
    assert np.array_equal(A,diag)
    B=[]
    for j in range(n):
        v=q//d[j] if j<len(d) else 1
        if v!=q:B.append(C[:,j]*v%q)
    B=np.array(B,dtype=np.int64).reshape((len(B),n))
    assert np.all((np.asarray(D%q,dtype=np.int64)@B.T)%q==0)
    return B
def rref(A,q):
    A=np.asarray(A%q,dtype=np.int64).copy();m,n=A.shape;k=0;inds=[]
    for j in range(n):
        u=np.flatnonzero(A[k:,j])
        if len(u)==0:continue
        i=k+u[0];A[[i,k]]=A[[k,i]];A[k]=A[k]*pow(int(A[k,j]),-1,q)%q
        v=A[:,j].copy();v[k]=0;A=(A-v[:,None]*A[k])%q;inds.append(j);k+=1
        if k==m:break
    return A[:k],inds
def main():
    rows=sorted({canon(list(map(int,l.split()))) for l in open(sys.argv[1]) if len(l.split())==44})
    assert len(rows)==54
    DS=[]
    with tempfile.TemporaryFile(mode='w+') as f:
        print(len(rows),file=f)
        for j,row in enumerate(rows):
            n=np.array(cyclic(row));D=incidence(n);DS.append((n,D));K,piv=rref(kernel(kernel(D,5),5),5)
            assert len(K)==16
            non=[i for i in range(44) if i not in piv]
            print(j+1,*n,file=f);print(*piv,file=f);print(*non,file=f)
            for a in K[:,non]:print(*a,file=f)
            print(len(primes),file=f)
            for q in primes:
                B=kernel(D,q);print(q,len(B),file=f)
                for v in B:print(*v,file=f)
        f.seek(0)
        run=subprocess.run([sys.argv[2]],stdin=f,stdout=subprocess.PIPE,text=True,check=True)
    rel=[list(map(int,l.split())) for l in run.stdout.splitlines()]
    assert len(rel)==441 and {x[0] for x in rel}=={13}
    n,D=DS[12];V=np.array([v[1:] for v in rel]);assert V.shape==(441,44)
    assert np.all((V>=-1)&(V<=1)) and np.all(V@n==0) and np.all((V@(np.arange(44)*n))%44==0)
    for q in [25,49]+primes:assert np.all((V@kernel(D,q).T)%q==0)
    assert all(n[i]==1 for i in range(44) if np.any(V[:,i]))
    print('PASS: all 54 orbits, only sorted orbit 13 has relations, 441 up to sign; all singleton support and full prime-square compatible.')
if __name__=='__main__':main()
