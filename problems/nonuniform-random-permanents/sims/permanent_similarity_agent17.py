#!/usr/bin/env python3
"""Finite diagnostics for rank-one shear orbit mixing; proofs are analytic."""
from itertools import product, permutations, combinations
from fractions import Fraction as F
from random import Random

def prod(xs):
    z=1
    for x in xs:z*=x
    return z

def per(A,p):
    n=len(A)
    if n==0:return 1
    dp={0:1}
    for row in A:
        nd={}
        for mask,c in dp.items():
            for j,x in enumerate(row):
                if mask>>j&1==0:
                    nm=mask|1<<j;nd[nm]=(nd.get(nm,0)+c*x)%p
        dp=nd
    return dp[(1<<n)-1]

def cof(B,j,p):
    return per([row[:j]+row[j+1:] for row in B],p)

def shear(A,v,p):
    n=len(A);B=[list(row) for row in A]
    B[0]=[(A[0][j]+sum(v[i-1]*A[i][j] for i in range(1,n)))%p for j in range(n)]
    return [[row[0]]+[(row[j]-row[0]*v[j-1])%p for j in range(1,n)] for row in B]

def mul_forms(forms,p,r):
    dp={0:1}
    for X in forms:
        nd={}
        for mask,c in dp.items():
            for i,x in enumerate(X):
                if mask>>i&1==0:
                    m=mask|1<<i;nd[m]=(nd.get(m,0)+c*x)%p
        dp=nd
    return dp

def H_poly(U,cols,v,p):
    r=len(U);S=[i for i,x in enumerate(v) if x%p];
    a=mul_forms([U]+[tuple((x-v[j]*u)%p for x,u in zip(cols[j],U)) for j in S],p,r)
    b=mul_forms([U]+[cols[j] for j in S],p,r)
    return {m:(a[m]-b[m])%p for m in a}

def identity():
    rng=Random(170617); checks=0
    for p in (3,5,7,9,15):
        for n in range(3,8):
            r=n-1
            for s in range(1,r):
                for _ in range(12):
                    A=[[rng.randrange(p) for j in range(n)] for i in range(n)]
                    S=set(rng.sample(range(r),s));v=[rng.randrange(1,p) if j in S else 0 for j in range(r)]
                    U=tuple(A[i][0] for i in range(1,n));cols=[tuple(A[i][j+1] for i in range(1,n)) for j in range(r)]
                    H=H_poly(U,cols,v,p);Apr=shear(A,v,p);B=A[1:];Bp=Apr[1:]
                    for j in range(r):
                        if j in S:continue
                        T=mul_forms([cols[l] for l in range(r) if l not in S and l!=j],p,r)
                        z=sum(c*T.get(((1<<r)-1)^m,0) for m,c in H.items())%p
                        assert z==(cof(Bp,j+1,p)-cof(B,j+1,p))%p;checks+=1
                        AA=[row[:] for row in A];AA[0][j+1]=(AA[0][j+1]+1)%p
                        assert (per(shear(AA,v,p),p)-per(AA,p)-per(Apr,p)+per(A,p))%p==z
    return checks

def h_failure():
    p=3;checks=0
    for r,s in [(2,1),(3,1),(3,2),(4,1)]:
        forms=list(product(range(p),repeat=r));S=range(s)
        for weights in product(range(1,p),repeat=s):
            v=list(weights)+[0]*(r-s);bad=0;total=0
            for data in product(forms,repeat=s+1):
                U=data[0];cols=list(data[1:])+[(0,)*r]*(r-s)
                H=H_poly(U,cols,v,p);bad+=not any(H.values());total+=1
            k=F(1,p);rhs=F(1+r*(p-1),p**r)+(1+1/(1-k))*k**(r-s)
            assert F(bad,total)<=rhs;checks+=1
    return checks

def projection():
    p=3;r=3;checks=0
    # arbitrary nonzero degree-2 H, not necessarily a product; outside 2 columns.
    forms=list(product(range(p),repeat=r));masks=[3,5,6]
    g2=F(1,p**2)
    for vals in product(range(p),repeat=3):
        if not any(vals):continue
        H=dict(zip(masks,vals));bad=0
        for x,y in product(forms,repeat=2):
            a=sum(H[m]*x[(((1<<r)-1)^m).bit_length()-1] for m in masks)%p
            b=sum(H[m]*y[(((1<<r)-1)^m).bit_length()-1] for m in masks)%p
            bad+=a==b==0
        assert F(bad,len(forms)**2)<=g2;checks+=1
    return checks

def exact_orbit():
    p=3;n=3;L=1;N=p**(n*n);normsum=0;corr=[0]*3
    for flat in product(range(p),repeat=n*n):
        A=[list(flat[i*n:(i+1)*n]) for i in range(n)];a=per(A,p)
        b=[per(shear(A,[t,0],p),p) for t in range(p)]
        cnt=[b.count(i) for i in range(p)];x,y,z=cnt;normsum+=x*x+y*y+z*z-x*y-y*z-z*x
        corr[(b[1]-a)%p]+=1
    # by v->-v symmetry correlation is real; exact orbit identity.
    assert corr[1]==corr[2]
    C=F(corr[0]-corr[1],N);actual=F(normsum,N*p*p)
    assert actual==F(1,p)+F(p-1,p)*C
    # Here s=1,r-s=1; H=U^2; g_1=0.
    assert abs(C)<=F(1+(n-1)*(p-1),p**(n-1))
    return 3,actual,C

if __name__=='__main__':
    print('PASS conjugation and cofactor identities',identity())
    print('PASS H-invisibility exact checks',h_failure())
    print('PASS row-projection exact checks',projection())
    print('PASS exact orbit L2 and correlation',exact_orbit())
