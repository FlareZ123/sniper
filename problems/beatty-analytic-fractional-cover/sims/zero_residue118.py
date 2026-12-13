#!/usr/bin/env python3
"""Check the closed zero-residue formula against the earlier exact transportation solver."""
from fractions import Fraction as F
from math import floor,ceil
from odd_two_prime118 import base_envelope,value,shifted_piece,reduce_merge,d

def zero_odd_t(p,q,theta):
    a=theta-F(1,2)
    x=-p*a
    row=min(d(a),(1-d(x))/p)
    col=min(max(abs(a+F(floor(F(q*j,p)),q)),abs(a+F(ceil(F(q*j,p)),q)))
            for j in {floor(x),ceil(x)})
    return min(row,col)

def min_cutoff(p,q):
    return F((p-1)*(q-1),2*p*q)

def sep(p,q):
    ell=(-pow(q,-1,p))%p
    return F(2*ell*q+q-p+1,p*q)

def grid_formula(p,q,L):
    return min_cutoff(p,q)+(1-d(L*sep(p,q)))/(2*L)

def grid_exact(p,q,L,f):
    h=F(p*q,L)
    env=reduce_merge([shifted_piece(f,i*h,h) for i in range(L)],True)
    return F(1,2)-min(min(a*l+c,a*r+c) for l,r,a,c in env)

def main():
    primes=[3,5,7,11,13,17,19,23]
    fixed=grid=mins=0
    for i,p in enumerate(primes):
        for q in primes[i+1:]:
            f=base_envelope(p,q,0)
            # Include every exact prior envelope endpoint, one point on each segment,
            # and the new formula breakpoints / proposed maxima.
            xs={t for l,r,_,_ in f for t in (l,r,(l+r)/2)}
            xs|={F(i*p*q,101) for i in range(102)}
            for U in xs:
                z=zero_odd_t(p,q,U/(p*q))
                assert value(f,U)==z,(p,q,U,value(f,U),z)
                fixed+=1
            max_t=max(max(a*l+c,a*r+c) for l,r,a,c in f)
            assert F(1,2)-max_t==min_cutoff(p,q)
            ell=(-pow(q,-1,p))%p
            x=F(ell)+F(q-p+1,2*q)
            theta=(F(1,2)-x/p)%1
            assert zero_odd_t(p,q,theta)==max_t
            mins+=1
            for L in (p*q,p*q+1,p*q+7,p*q*2,p**3,q**3):
                if L<p*q or L>1500:continue
                assert grid_exact(p,q,L,f)==grid_formula(p,q,L),(p,q,L,grid_exact(p,q,L,f),grid_formula(p,q,L))
                grid+=1
            print(p,q,'PASS',fixed,mins,grid,flush=True)
    print('TOTAL',fixed,mins,grid)
if __name__=='__main__':main()
