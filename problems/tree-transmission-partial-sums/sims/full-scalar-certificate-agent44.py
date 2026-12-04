#!/usr/bin/env python3
"""Exact binomial-basis certificate for the scalar path inequality.
No external dependencies. All arithmetic is six times the desired expression.
"""
from itertools import product
from math import comb

def polynomial6(H,r,u,v,d,nu,alpha,beta):
    p,m,l=r-u,r-v,H-r
    Lh6=6*l*u*(u+1-alpha)+3*nu*u*(u+1)+u*(u+1)*(2*u+1)
    Ll6=6*r*v*(v-1+beta)+3*nu*v*(v-1)-v*(v-1)*(2*v-1)
    D=r*(r+nu+beta)-m*(m+1)-p*nu
    return Lh6+Ll6+6*p*d*d-6*d*D

# x=m, and the other coordinates express the nonnegative differences.
def parameters(case,x,a,b,c):
    if case==0: # d<=u<=v
        d,u,v=a,a+b,a+b+c
        H=2*(x+v)
    elif case==1: # u<=d<=v
        u,d,v=a,a+b,a+b+c
        H=2*(x+v)
    elif case==2: # u<=v<=d<=u+v
        u,v,d=a+b,a+b+c,2*a+b+c
        H=2*(x+v)
    else: # u+v<=d, H>=d+p+m
        u,v,d=a,a+c,2*a+c+b
        H=2*(x+v)+b
    return H,x+v,u,v,d

def diff(f,k):
    return sum((-1)**(sum(k)-sum(j))*f(*j)*prodcomb(k,j)
               for j in product(*(range(i+1) for i in k)))

def prodcomb(k,j):
    a=1
    for u,v in zip(k,j): a*=comb(u,v)
    return a

if __name__=='__main__':
    # A cubic polynomial on four variables has the exact expansion
    # f(X)=sum_k Delta^k f(0)*prod_i binom(X_i,k_i), sum(k)<=3.
    # This follows by applying Newton's forward difference formula
    # separately in each variable. All basis factors are nonnegative
    # on nonnegative integers. The finite check is thus universal.
    for typ in [(0,0,1),(0,1,0),(1,0,0)]:
        for case in range(4):
            f=lambda *args: polynomial6(*parameters(case,*args),*typ)
            coeffs={k:diff(f,k) for k in product(range(4),repeat=4) if sum(k)<=3}
            assert all(c>=0 for c in coeffs.values()), (typ,case,coeffs)
            nz={k:c for k,c in coeffs.items() if c}
            print(typ,case+1,'nonzero',len(nz),'min',min(nz.values()),'max',max(nz.values()),'sum',sum(nz.values()))
            # Redundant direct interpolation check on an extended grid.
            for j in product(range(5),repeat=4):
                assert f(*j)==sum(c*prodcomb(j,k) for k,c in nz.items() if all(a<=b for a,b in zip(k,j)))
    print('PASS: 12 exact cubic binomial-basis certificates')
