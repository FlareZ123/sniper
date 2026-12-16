#!/usr/bin/env python3
"""Independent integer audit of the 5/2 dominant-height inequalities.
Checks rational constants and actual small permutation-term exponent maxima.
The proof is analytic; this is a finite sanity check.
"""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import comb
import sys
b=F(5,2)
L=2/(b-1)+b**-3/(b-1)/(1-b**-2)
S=max(1/b+b**-2/(1-b**-2),2/b+b**-4/(1-b**-2))
H=2/(b-1)+b**-3/(b-1)+b**-5/(b-1)+b**-6+b**-6/(b-1)/(1-b**-2)
Z=max(1/(b-1)+1/b,*(2/b+(l-1)/b**2+b**-l/(b-1) for l in range(1,5)))
V=1+F(100,251)
gap=F(1,200)
assert S < 1-gap and max(L,H,Z)<V-gap
assert 64*100*gap > 1+F(5*16,4)
assert F(7,5)*F(5,4)**2 < b
print('L,S,H,Z,V,gap:',L,S,H,Z,V,gap)
def exponents(N):
    e=[0,100]
    for i in range(2,N+1): e.append((5*e[-1]+1)//2)
    return e
def moments(j,N,e):
    a=[{(0,0):0}]
    for n in range(N):
        c={}
        for (r,z),w in a[-1].items():
            i=n-r-z
            for p in range(i+1):
                s=0
                for h in range(i-p+1):
                    if h:
                        lev=i-p-h+1
                        if lev>=j: break
                        s+=e[lev]
                    key=r+h,z+p
                    c[key]=max(c.get(key,-1),w+s)
        a.append(c)
    return a
def convolve(a,b,one=False):
    c={}
    for (r,z),w in a.items():
        for (s,t),v in b.items():
            if one and s>1: continue
            key=r+s,z+t
            c[key]=max(c.get(key,-1),w+v)
    return c
def audit(maxn):
    e=exponents(maxn+2); checked=0; terms=0
    for n in range(2,maxn+1):
        ml=moments(n-1,n,e); mh=moments(n-2,n,e) if n>=3 else None
        for k in range(2,n//2+2):
            for amax in range(k-1,n-k+2):
                bmax=n-amax
                for I0 in combinations(range(amax),k-1):
                    I=I0+(amax,)
                    for J0 in combinations(range(bmax),k-1):
                        J=J0+(bmax,)
                        D=sum(I)+sum(J); m=k-int(I[0]==J[0]==0); C=D-n-(m-1)
                        for perm in permutations(range(k)):
                            ds=[I[i]+J[perm[i]] for i in range(k)]
                            a={(0,0):0}
                            for d in ds:a=convolve(a,ml[d],one=True)
                            for (r,z),w in a.items():
                                if r==0 or z>C or D-r-z<m:continue
                                if z<comb(max(k-r,0),2):continue
                                rmin=next(s for s in range(k+1) if z>=comb(k-s,2))
                                if r==rmin or r==1:
                                    assert F(w)<=S*e[n-1], (n,k,I,J,perm,r,z,w,'low-single')
                                    terms+=1
                            if perm[-1]==k-1:continue
                            a={(0,0):0}
                            for d in ds:a=convolve(a,ml[d])
                            for (r,z),w in a.items():
                                if r<2 or z>C or D-r-z<m or z<comb(max(k-r,0),2):continue
                                rmin=next(s for s in range(k+1) if z>=comb(k-s,2))
                                if r>rmin:
                                    assert F(w)<=L*e[n-1],(n,k,I,J,perm,r,z,w,'low-multi')
                                    terms+=1
                            if mh is None:continue
                            a={(0,0):0}
                            for d in ds:a=convolve(a,mh[d])
                            for (r,z),w in a.items():
                                if r==0 or z<=C or D-r-z<m or z<comb(max(k-r,0),2):continue
                                bound=1/b if r==1 else max(H,Z)
                                assert F(w)<=bound*e[n-2],(n,k,I,J,perm,r,z,w,'high')
                                terms+=1
                            checked+=1
        print('max entry',n,'avoiding permutations',checked,'tested coefficients',terms,flush=True)
if __name__=='__main__': audit(int(sys.argv[1]) if len(sys.argv)>1 else 8)
