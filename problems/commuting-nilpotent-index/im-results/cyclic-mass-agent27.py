#!/usr/bin/env python3
"""Independent exact multiplication-table and generator-marking checks."""
from itertools import product
from fractions import Fraction
import numpy as np

def gl(n,q):
    z=1
    for i in range(n): z*=q**n-q**i
    return z

def poly_candidates(h,q,ny,x_nonzero,first_y,extra=0):
    return np.array([ (a,)+u+y+z for a in (range(1,q) if x_nonzero else [0])
                      for u in product(range(q),repeat=h-1) for y in first_y
                      for z in product(range(q),repeat=extra)],dtype=np.int64)

def table(h,kind,par):
    d=2 if kind=='stretched' else 1
    extra=int(kind!='stretched'); n=h+d+extra
    T=np.zeros((n,n,n),dtype=np.int64)
    for i in range(h):
        for j in range(h):
            if i+j+1<h:T[i,j,i+j+1]=1
    if kind=='stretched':
        a,b,c=par
        T[h,h,h-1]=a;T[h,h+1,h-1]=T[h+1,h,h-1]=b;T[h+1,h+1,h-1]=c
    if kind=='split':
        T[h,h,h+1]=1;T[h,h+1,h-1]=T[h+1,h,h-1]=par[0]
    if kind=='double':
        A,B=par
        T[0,h,h+1]=T[h,0,h+1]=1
        T[h,h,h-2]=A;T[h,h,h-1]=B
        T[h,h+1,h-1]=T[h+1,h,h-1]=A
    return T

def check_assoc(T,q):
    n=T.shape[0]
    for i,j,k in product(range(n),repeat=3):
        assert np.all((T[i,j]@T[:,k,:]-T[j,k]@T[i,:,:])%q==0)

def count_markings(q,h,kind,par):
    T=table(h,kind,par);check_assoc(T,q)
    d=2 if kind=='stretched' else 1
    zero=(0,)*d; yall=list(product(range(q),repeat=d))
    X=poly_candidates(h,q,d,True,[zero] if kind=='split' else yall,int(kind!='stretched'))
    if kind=='double':
        X=np.einsum('bi,bj,ijk->bk',X,X,T)%q
    L=np.einsum('bi,ijk->bjk',X,T)%q
    if kind=='stretched':
        ys=[y for y in yall if y!=zero]
        nums=[]
        for y in ys:
            Y=poly_candidates(h,q,d,False,[y])
            Z=np.einsum('bjk,aj->bak',L,Y)%q
            nums.append(np.count_nonzero(np.all(Z==0,axis=2),axis=1))
        got=sum(int(np.dot(nums[i],nums[j])) for i,u in enumerate(ys) for j,v in enumerate(ys) if (u[0]*v[1]-u[1]*v[0])%q)
        want=(q-1)*gl(2,q)*q**(h+3)
    else:
        Y=poly_candidates(h,q,d,False,[(a,) for a in range(1,q)],1)
        Z=np.einsum('bjk,aj->bak',L,Y)%q
        got=np.count_nonzero(np.all(Z==0,axis=2))
        want=(q-1)**2*q**(h+(2 if kind=='split' else 4))
    assert got==want,(q,h,kind,par,got,want)
    return got

def check_cubic(q):
    v=np.array(list(product(range(q),repeat=2)),dtype=np.int64)
    ts=np.array(list(product(range(q),repeat=4)),dtype=np.int64).reshape(-1,2,2)
    mus=0; pairs=0
    for a,b,c in product(range(len(v)),repeat=3):
        M=v[[a,b,c]]
        if not any((M[i,0]*M[j,1]-M[i,1]*M[j,0])%q for i,j in [(0,1),(0,2),(1,2)]):continue
        mus+=1
        keep=((ts[:,1]@M[0]-ts[:,0]@M[1])%q==0)&((ts[:,1]@M[1]-ts[:,0]@M[2])%q==0)
        z=int(keep.sum())-1;assert z==q*q-1
        pairs+=z
    assert mus==(q*q+q+1)*gl(2,q)
    assert pairs==mus*(q*q-1)
    print('cubic',q,mus,pairs)

def mass(q,l):
    a=Fraction(1,(q-1)*q**(l+1))
    if l==1:
        a+=Fraction(q**3-1,(q-1)*q**2*gl(2,q))+Fraction(1,gl(3,q))
    else:
        a+=Fraction(1,(q-1)**2*q**(l+1))
        if l==2:
            a+=Fraction(q**6-1,(q-1)*q**3*gl(3,q))+Fraction(q*q+q+1,q**4*gl(2,q))
        elif l==3:
            a+=Fraction(1,(q-1)*gl(2,q)*q**l)+Fraction(q*q+q+1,(q-1)**2*q**6)
        else:
            a+=Fraction(1,(q-1)*gl(2,q)*q**l)+Fraction(1,(q-1)**2*q**(l+1))+Fraction(1,(q-1)**2*q**(l+2))
            assert a==Fraction(q**4+q**3-1,(q-1)**3*(q+1)*q**(l+2))
    return a

def main():
    for q in (2,3):
        h=4
        for k,r in [('stretched',3),('split',1),('double',2)]:
            counts=[count_markings(q,h,k,p) for p in product(range(q),repeat=r)]
            print('markings',q,h,k,len(counts),counts[0],flush=True)
        check_cubic(q)
    for q in (2,3,4,5,7,8):
        for l in range(1,11):
            x=mass(q,l)*Fraction(gl(l+3,q),(q-1)*q**(l+2));assert x.denominator==1
            if q==2 and l<=5: print('cyclic spaces',q,l,x)
if __name__=='__main__':main()
