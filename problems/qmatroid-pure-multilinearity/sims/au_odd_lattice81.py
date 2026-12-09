#!/usr/bin/env python3
"""Exact F2 polynomial-lattice reduction for the odd cyclic AU criterion."""
from itertools import product
import sys

def deg(a): return a.bit_length()-1

def mul(a,b):
    z=0
    while b:
        t=b&-b; z^=a<<(t.bit_length()-1); b^=t
    return z

def sq(a):
    z=0
    while a:
        t=a&-a; z|=1<<(2*(t.bit_length()-1)); a^=t
    return z

def divmod2(a,b):
    q=0; d=deg(b)
    while a and deg(a)>=d:
        j=deg(a)-d; q^=1<<j; a^=b<<j
    return q,a

def mod(a,b):return divmod2(a,b)[1]

def pow2(a,k,f):
    for _ in range(k): a=mod(sq(a),f)
    return a

def gcd(a,b):
    while b:a,b=b,mod(a,b)
    return a

def irreducible(f):
    d=deg(f); a=2
    for k in range(1,d+1):
        a=mod(sq(a),f)
        if k<=d//2 and gcd(a^2,f)!=1: return False
    return a==2

def power(f,j):
    a=1
    while j:
        if j&1:a=mul(a,f)
        f=sq(f);j>>=1
    return a

def leading(v):
    r=max(map(deg,v));return r,((v[0]>>r)&1)+2*((v[1]>>r)&1)

def red(v,w):
    while True:
        r,a=leading(v);s,b=leading(w)
        if a!=b:return v,w
        if r<s:v,w=w,v;r,s=s,r
        v=(v[0]^(w[0]<<(r-s)),v[1]^(w[1]<<(r-s)))

def lift(eta,j,f):
    k=(j-1).bit_length(); d=deg(f)
    a=pow2(eta,(-k)%d,f)
    for _ in range(k):a=sq(a)
    return mod(a,power(f,j))

def basis(eta,j,f): return red((1,lift(eta,j,f)),(0,power(f,j)))

def pair(f,eta,m):
    d=deg(f); fm=power(f,m); l=lift(eta,m+1,f)
    v,w=basis(eta,m,f)
    if max(map(deg,v))!=d*m//2 or max(map(deg,w))!=d*m//2:return None
    u,r=divmod2(v[1]^mul(l,v[0]),fm);assert not r
    z,r=divmod2(w[1]^mul(l,w[0]),fm);assert not r
    u,z=mod(u,f),mod(z,f)
    if not u or not z or u==z:return None
    alpha=pow2(2,d-1,f)
    # One unique ordered basis with residual ratio alpha; alpha has degree >2.
    candidates=[(v,u),(w,z),((v[0]^w[0],v[1]^w[1]),u^z)]
    hits=[]
    for (a,x),(b,y) in product(candidates,repeat=2):
        if x==mod(mul(alpha,y),f):hits.append((a,b))
    if not hits:return None
    assert len(hits)==1
    a,b=hits[0]; aa=sq(a[0])^(sq(b[0])<<1); bb=sq(a[1])^(sq(b[1])<<1)
    assert gcd(aa,bb)==1
    return aa,bb

if __name__=='__main__':
    d=int(sys.argv[1]); count=int(sys.argv[2]) if len(sys.argv)>2 else 4
    ms=list(map(int,sys.argv[3:])) if len(sys.argv)>3 else list(range(1,((1<<(d.bit_length()))-1)//2+1))
    fs=[]
    for f in range((1<<d)+1,1<<(d+1),2):
        if irreducible(f):fs.append(f)
        if len(fs)>=count:break
    for f in fs:
        res=[]
        for m in ms:
            h=2*m+1
            hits=[]
            for eta in range(2,1<<d):
                x=pair(f,eta,m)
                if x:hits.append(eta)
            res.append((h,len(hits),hits[:12]))
        print(hex(f),res,flush=True)
