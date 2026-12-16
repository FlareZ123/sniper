#!/usr/bin/env python3
"""Independent literal chart line-incidence tests (prime and quadratic fields).

Builds actual restriction-indicator columns; no monomial/type orbit machinery
is used in their construction or row reduction. The expected rank is imported
only for comparison after the full enumeration.
"""
from itertools import product,combinations
from functools import lru_cache
import numpy as np
from line_layers74 import rank_layers

class Field:
    def __init__(self,p,f):
        self.p=p;self.f=f;self.q=q=p**f
        assert f in (1,2)
        poly={2:(1,1),3:(1,0)}.get(p)
        if f==2:assert poly is not None
        self.add=np.zeros((q,q),dtype=int);self.mul=self.add.copy()
        for a,b in product(range(q),repeat=2):
            if f==1:self.add[a,b]=(a+b)%p;self.mul[a,b]=a*b%p
            else:
                x,y=a%p,a//p;z,w=b%p,b//p
                self.add[a,b]=(x+z)%p+p*((y+w)%p)
                self.mul[a,b]=(x*z-y*w*poly[0])%p+p*((x*w+y*z-y*w*poly[1])%p)
        self.inv=[0]+[next(b for b in range(1,q) if self.mul[a,b]==1) for a in range(1,q)]
        self.bar=[self.pow(a,p) for a in range(q)]
    def pow(self,a,k):
        b=1
        for _ in range(k):b=self.mul[a,b]
        return int(b)
    def sum(self,values):
        a=0
        for b in values:a=self.add[a,b]
        return int(a)
    def dot(self,u,v):return self.sum(self.mul[a,b] for a,b in zip(u,v))
    def project(self,u,W):return tuple(self.dot(u,V) for V in zip(*W))
    def normline(self,u):
        a=next(x for x in u if x)
        return tuple(self.mul[self.inv[a],b] for b in u),self.inv[a]

@lru_cache(None)
def spaces(n,i,q):
    out=[]
    for piv in combinations(range(n),i):
        free=[(a,b) for a,j in enumerate(piv) for b in range(j+1,n) if b not in piv]
        for vals in product(range(q),repeat=len(free)):
            W=[[0]*n for _ in range(i)]
            for a,j in enumerate(piv):W[a][j]=1
            for (a,b),c in zip(free,vals):W[a][b]=c
            out.append(tuple(map(tuple,W)))
    return out

def chart_data(F,i,fam):
    q=F.q
    if fam in ('parabolic','elliptic'):
        k=1 if fam=='parabolic' else 2
        for C in product(range(q),repeat=i*k):yield None,tuple(C[j*i:(j+1)*i] for j in range(k))
        return
    herm='hermitian' in fam
    for diag in product(range(F.p if herm else q),repeat=i):
        for off in product(range(q),repeat=i*(i-1)//2):
            H=[[0]*i for _ in range(i)]
            for a,c in enumerate(diag):H[a][a]=c
            for (a,b),c in zip(combinations(range(i),2),off):
                H[a][b]=c;H[b][a]=F.bar[c] if herm else c
            if fam=='hermitian-odd':
                for C in product(range(q),repeat=i):yield H,(C,)
            else:yield H,()

def local_value(F,u,H,C,herm):
    ans=[]
    if H is not None:
        v=[F.bar[a] if herm else a for a in u]
        ans.append(F.dot(u,[F.dot(row,v) for row in H]))
    ans.extend(F.dot(u,c) for c in C)
    return tuple(ans)

def literal(n,i,p,f,fam):
    herm='hermitian' in fam
    F=Field(p,2*f if herm else f);q=F.q
    ds={'parabolic':(q,),'elliptic':(q,q),'symplectic':(q,),
        'hermitian-even':(p**f,),'hermitian-odd':(p**f,q)}[fam]
    lines=[W[0] for W in spaces(n,1,q)]
    row={(u,a):j for j,(u,a) in enumerate(product(lines,product(*(range(d) for d in ds))))}
    locs=[W[0] for W in spaces(i,1,q)]
    bas={};count=0
    for W in spaces(n,i,q):
        coords=[]
        for u in locs:
            v,c=F.normline(F.project(u,W));coords.append((tuple(F.mul[c,a] for a in u),v))
        for H,C in chart_data(F,i,fam):
            inds=[row[v,local_value(F,u,H,C,herm)] for u,v in coords]
            count+=1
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
    got=len(bas);expected=rank_layers(n,i,p,f,fam)
    assert got==expected,(n,i,p,f,fam,got,expected)
    print(n,i,p,f,fam,'rows',len(row),'cols',count,'rank',got,flush=True)

if __name__=='__main__':
    N=0
    for p,f in ((2,1),(3,1),(2,2)):
        for fam in ('symplectic','parabolic','elliptic','hermitian-even','hermitian-odd'):
            if f==2 and 'hermitian' in fam:continue
            for n,i in ((2,2),(3,2),(3,3)):
                if (p,f,fam,n,i) in ((3,1,'hermitian-odd',3,3),(3,1,'hermitian-odd',3,2),(3,1,'hermitian-even',3,3)) or (f==2 and fam=='elliptic' and n==3 and i==3):continue
                literal(n,i,p,f,fam);N+=1
    print('PASS',N,'literal chart matrices')
