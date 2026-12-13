#!/usr/bin/env python3
"""Exact certificates for A77 overlap/effective-root peel, i>=z.
Python 3 + SymPy. No floating point, no bounded-only inference.
The manuscript proves the endpoint identities, coefficient comparison, mass
bound for q>=140, and the monotone infinite-tail reductions for q<140.
"""
from itertools import product
from math import comb, prod
from sympy.polys.rings import ring
from sympy import ZZ

RING,I,J,V,Z = ring('I,J,V,Z',ZZ)

def coeffs(i,j,v,z):
    p=z+j; q=p+i; y=z+i; r=y+v; a=q+v; A=a-1
    den=a*(a+1)*(a+2); n1=q*r*(q+1); n2=p*r*(z-1)
    P=[(A-1)*A*((i+1)*A-p),A*((i+1)*A+p*(A-2)),A*p]
    S=[-(A*A-1)*((i+v+2)*A-2*p),
       -2*(A*A*p+(i+v+2)*A-3*p),(i+v+2)*A-6*p,2*p]
    R=[A*(A+1)*((v+1)*A-q+v),A*((A+2)*(q-v)-(v+1)*A),-A*(q-v)]
    return p,q,y,r,a,A,den,n1,n2,P,S,R

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def add(*ls):
    return [sum(l[m] if m<len(l) else 0 for l in ls) for m in range(max(map(len,ls)))]

def scale(a,s):return [s*x for x in a]

def sign_certificates():
    cases=[('j<=v',Z+2+I,J+8,J+8+V,Z+2,J+8,J+8+V),
           ('v<=j',Z+2+I,V+2+J,V+2,Z+2,V+2,V+2+J)]
    n=ncoeff=0; minconstant=None
    for label,i,j,v,z,k,ell in cases:
        p,q,y,r,a,A,den,n1,n2,P,S,R=coeffs(i,j,v,z)
        cn=k*ell; cd=y+k-1
        subcount=subcoeff=0
        for e1,e2 in product([0,1],repeat=2):
            C=add(scale(P,den),scale([0,e1*R[1],e2*R[2]],n2))
            H=add(mul([cn,cd],C),scale([0]+S,n1*cd))
            cert=[C[0]-den*A**3,
                  C[1]-den*p*A**2,
                  2*C[2]-den*p*A,
                  H[0]-cd*den*A**3,
                  H[1]-cd*den*p*A**2,
                  H[2]-cd*den*p*A,
                  2*H[3]-cd*den*p*A]
            for f in cert:
                assert f and all(x>0 for x in f.values()), (label,e1,e2,f)
                const=f.get((0,0,0,0),0)
                assert const>=0
                minconstant=const if minconstant is None else min(minconstant,const)
                subcount+=1; subcoeff+=len(f)
        n+=subcount;ncoeff+=subcoeff
        print('sign region:',label,'polynomials',subcount,'positive nonzero coefficients',subcoeff,flush=True)
    print('sign total:',n,ncoeff,'minimum constant',minconstant,flush=True)

def params(z,i,j,v):
    p=z+j;q=p+i;y=z+i;r=y+v;a=q+v;A=a-1
    k=min(j,v);b=min(j,i+v);ell=min(i,b);n=k+ell;d=n+3;N=p+q+r
    return p,q,y,r,a,A,k,b,ell,n,d,N

def mass(z,i,j,v,tail=False):
    p,q,y,r,a,A,k,b,ell,n,d,N=params(z,i,j,v)
    D=comb(N,q)*comb(a+z,p)
    mV=prod(min(A-y-h,y+h) for h in range(k))
    mL=prod(min(A-z-h,z+h) for h in range(ell))
    return D*mV*mL*p*p>=16*q*(q+1)*d*(A if tail else A-1)*A**(n+3)

def finite_certificates():
    assert all(2**(q//2-14)>=64*q**7 for q in (140,141))
    assert 142**7<2*140**7
    count=tailcount=0
    for q in range(12,140):
        for z in range(2,q-7):
            for i in range(z,q-z-7):
                j=q-z-i
                if j<8 or i>=z+j//4:continue
                # If v<j, i<z+floor(v/4) is equivalent to v>=4(i-z+1).
                for v in range(4*(i-z+1),j):
                    assert mass(z,i,j,v), (z,i,j,v)
                    count+=1
                # If v>=j, k=b=j and ell=min(i,j) are fixed.
                ell=min(i,j);n0=q+z+1;A0=q+j-1
                assert 2*n0*A0 >= (ell+5)*(2*A0+n0+1), (z,i,j)
                assert mass(z,i,j,j,tail=True), (z,i,j,'tail')
                tailcount+=1
    print('finite mass cases:',count,'infinite tail starts:',tailcount,flush=True)
    assert count==1382355 and tailcount==41184

if __name__=='__main__':
    sign_certificates();finite_certificates()
    print('PASS: overlap/effective-root peel on i>=z (new residual outside quarter theorem)',flush=True)
