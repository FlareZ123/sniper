#!/usr/bin/env python3
"""Literal check of power-kernel root restriction and weighted carries."""
from fractions import Fraction
from itertools import product
from check_line_chart53 import literal_source_images, shear3, subvec

def source(p):
    G=list(product(range(p),range(p),range(p*p)))
    def mul(g,h):
        x,y,z=g
        u,v,w=h
        return ((x+u)%p,(y+v)%p,(z+w+p*x*v)%(p*p))
    return G,mul,(0,0,0),lambda g:(g[2]%p,g[0])

def vp(x,p):
    assert x>0
    k=0
    while x%p==0:
        k+=1
        x//=p
    return k

def check_restriction(p):
    G,mul,one,coord=source(p)
    for g in G:
        a=one
        for _ in range(p):
            a=mul(a,g)
        assert (a==one)==(coord(g)[0]==0)
    counts=literal_source_images(G,mul,one,coord,p)
    roots={}
    for (f,c),n in counts.items():
        roots[f]=roots.get(f,0)+n
    V=list(product(range(p),repeat=3))
    zero=(0,0,0)
    Z=p**4*(p**3+p**2-1)
    A=p**4*(p**2-1)
    for f in V:
        expected=Z if f==zero else A if f[:2]==(0,0) else 0
        assert roots.get(f,0)==expected,(p,f,roots.get(f,0),expected)
    S=Fraction((p-1)*A,Z)
    B=2*(p-1)
    C=Fraction(p**B-1,1)/S
    assert C.denominator==1 and C>0
    assert vp(Z,p)==vp(A,p)==4
    for d in range(7):
        U=1
        for i in range(d):
            U*=1+p**(B*2**i)
        assert 1+S*C*U==p**(B*2**d)
    print("Source",p,"all",len(G),"power-kernel elements;",
          len(V),"root fibers; B=",B,"C=",C,"seven carries PASS",
          flush=True)

def check_raw_shear(n):
    p=3
    V=list(product(range(p),repeat=3))
    zero=(0,0,0)
    G,mul,one,coord=shear3(n)
    W=literal_source_images(G,mul,one,coord,p)
    roots={f:sum(W[g,subvec(g,f,p)] for g in V) for f in V}
    inactive=p**6
    active=p**(n+2)
    for f in V:
        if f==zero:
            e=inactive
        elif f[0]==f[1]==0 or f[2]==0:
            e=inactive+active
        else:
            e=inactive+2*active
        assert roots[f]==e,(n,f,roots[f],e)
    print("Raw shear",n,"all",len(V),"root fibers PASS",flush=True)

if __name__=="__main__":
    for p in (3,5,7):
        check_restriction(p)
    for n in (4,5):
        check_raw_shear(n)
