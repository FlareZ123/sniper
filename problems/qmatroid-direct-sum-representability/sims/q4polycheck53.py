#!/usr/bin/env python3
"""Literal GF(4)[T] modulus and determinant checker, independent of sieve."""
from itertools import product
import sys

def fm(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&4:a^=7
    return z

def sc(x,c):
    z=0;i=0
    while x:
        z|=fm(x&3,c)<<(2*i);x>>=2;i+=1
    return z

def mul(a,b):
    z=0;i=0
    while b:
        z^=sc(a,b&3)<<(2*i);b>>=2;i+=1
    return z

def rem(a,p):
    d=(p.bit_length()-1)//2
    while a and (j:=(a.bit_length()-1)//2)>=d:
        a^=sc(p,(a>>(2*j))&3)<<(2*(j-d))
    return a

def rank(xs):
    piv={}
    for a in xs:
        while a:
            j=(a.bit_length()-1)//2;c=(a>>(2*j))&3
            if j in piv:a^=sc(piv[j],c)
            else:piv[j]=sc(a,next(b for b in range(1,4) if fm(b,c)==1));break
    return len(piv)

def check(p,f):
    assert p>>18==1
    for d in range(1,5):
        assert all(rem(p,(1<<(2*d))|a) for a in range(4**d))
    bad=[]
    for u in product(range(4),repeat=5):
        if next((a for a in u if a),0)!=1:continue
        j=next(i for i,a in enumerate(u) if a);x=sum(a<<(2*i) for i,a in enumerate(u));y=0
        for i,a in enumerate(u):y^=sc(f[i],a)
        ds=[mul(x,f[i])^(y<<(2*i)) for i in range(5) if i!=j]
        rr=rank([rem(d,p) for a in ds for d in (a,a<<2)])
        if rr<8:bad.append((u,rr))
    return bad
if __name__=='__main__':
    p,*f=map(int,sys.argv[1:]);assert len(f)==5
    bad=check(p,f);print('failures',len(bad));print(*bad,sep='\n')
