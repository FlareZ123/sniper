#!/usr/bin/env python3
"""Independent literal incidence Gram checks, using actual chart column spans."""
from itertools import product
import numpy as np
from line_literal74 import Field,spaces,chart_data,local_value
from line_gram74 import params,table


def basis(n,i,p,f,fam):
    herm='hermitian' in fam
    F=Field(p,2*f if herm else f);q=F.q
    _,ds=params(p,f,fam)
    lines=[W[0] for W in spaces(n,1,q)]
    row={(u,a):j for j,(u,a) in enumerate(product(lines,product(*(range(d) for d in ds))))}
    locs=[W[0] for W in spaces(i,1,q)];bas={}
    for W in spaces(n,i,q):
        coords=[]
        for u in locs:
            v,c=F.normline(F.project(u,W));coords.append((tuple(F.mul[c,a] for a in u),v))
        for H,C in chart_data(F,i,fam):
            inds=[row[v,local_value(F,u,H,C,herm)] for u,v in coords]
            if p==2:
                b=sum(1<<j for j in inds)
                while b:
                    j=b.bit_length()-1
                    if j not in bas:bas[j]=b;break
                    b^=bas[j]
            else:
                b=np.zeros(len(row),dtype=np.int16);b[inds]=1
                while np.any(b):
                    j=int(np.flatnonzero(b)[0]);a=int(b[j])
                    if j not in bas:bas[j]=(b*pow(a,-1,p))%p;break
                    b=(b-a*bas[j])%p
    return list(bas.values())


def pairing(U,V,p):
    if p==2:
        bas={}
        for u in U:
            b=sum(((u&v).bit_count()%2)<<j for j,v in enumerate(V))
            while b:
                j=b.bit_length()-1
                if j not in bas:bas[j]=b;break
                b^=bas[j]
        return len(bas)
    A=np.asarray(U,dtype=np.int64)@np.asarray(V,dtype=np.int64).T%p;r=0
    for j in range(A.shape[1]):
        nz=np.flatnonzero(A[r:,j]);
        if not len(nz):continue
        k=int(nz[0])+r;A[[r,k]]=A[[k,r]];A[r]=A[r]*pow(int(A[r,j]),-1,p)%p
        if r+1<len(A):A[r+1:]=(A[r+1:]-A[r+1:,j:j+1]*A[r:r+1])%p
        r+=1
        if r==len(A):break
    return r


def literal(n,p,f,fam):
    V=[basis(n,i,p,f,fam) for i in range(1,n+1)]
    R=[[pairing(U,W,p) for W in V] for U in V]
    assert R==table(n,p,f,fam),(n,p,f,fam,R)
    print('literal PASS',n,p,f,fam,flush=True)


if __name__=='__main__':
    N=0;C=0
    for n,p,f in ((2,2,1),(3,2,1),(2,3,1),(3,3,1),(2,2,2),(3,2,2)):
        for fam in ('symplectic','parabolic','elliptic','hermitian-even','hermitian-odd'):
            if n==3 and p==3 and 'hermitian' in fam:continue
            if f==2 and ('hermitian' in fam or (n==3 and fam=='elliptic')):continue
            literal(n,p,f,fam);N+=1;C+=n*n
    print('PASS',N,'literal graph incidence Gram tables,',C,'layer-pair ranks')
