#!/usr/bin/env python3
"""Exact N=4 rank-three sphere counterexample; Python standard library only."""
from math import comb
from functools import lru_cache
from hashlib import sha256

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    while len(c)>1 and c[-1]==0: c.pop()
    return c

def scale(a,s): return [v*s for v in a]
def sub(a,b): return add(a,scale(b,-1))
def sh(a,d): return [0]*d+a

def mul_nn(a,b):
    assert min(a)>=0 and min(b)>=0
    if len(a)==1: return scale(b,a[0])
    if len(b)==1: return scale(a,b[0])
    # Each output coefficient is at most min(lengths)*max(a)*max(b).
    # Also fit each input word, even if the other input vanishes.
    bits=max(max(a),max(b),max(a)*max(b)*min(len(a),len(b))).bit_length()
    n=max(1,(bits+7)//8)
    aa=int.from_bytes(b''.join(v.to_bytes(n,'little') for v in a),'little')
    bb=int.from_bytes(b''.join(v.to_bytes(n,'little') for v in b),'little')
    cc=(aa*bb).to_bytes(n*(len(a)+len(b)-1),'little')
    return [int.from_bytes(cc[i:i+n],'little') for i in range(0,len(cc),n)]

def mul(a,b):
    if min(a)>=0 and min(b)>=0: return add(mul_nn(a,b),[0])
    ap=[max(0,v) for v in a]; an=[max(0,-v) for v in a]
    bp=[max(0,v) for v in b]; bn=[max(0,-v) for v in b]
    return add(sub(mul_nn(ap,bp),mul_nn(ap,bn)),
               sub(mul_nn(an,bn),mul_nn(an,bp)))

@lru_cache(None)
def binom_poly(m): return [comb(m,i) for i in range(m+1)]

def A_pow(m):
    return mul_nn(binom_poly(m),[v for c in binom_poly(m) for v in (c,0)][:-1])

def div_linear(a,c):
    out=[]; v=0
    for x in a:
        v=x-c*v; out.append(v)
    assert out[-1]==0
    return out[:-1] or [0]

def H(m):
    p=binom_poly(2*m)
    if not m: return p
    h=add(p,sh(scale(div_linear(sub(p,A_pow(m)),1),2),2))
    h=add(h,sh(scale(mul_nn(binom_poly(2*m-2),[1,1]),m),2))
    h=add(h,sh(scale(mul_nn(binom_poly(2*m-2),[1,1]),-m),3))
    return h

def K(m):
    return sh(add(scale(mul(mul_nn(A_pow(m),binom_poly(2*m)),
                            [1,3,4+m,-m]),2),binom_poly(4*m+2)),4)

def exact_difference(m,r):
    l=m+1
    d=sub(mul(H(l),H(l)),mul(H(m),H(m+2)))
    assert d==mul(K(m),[1,-2,1])
    p=mul(mul(K(m),H(l)),[1,3,3,1])
    first=sum(p[:r+1]) # (1-z)^(-1)
    p=mul(mul(d,H(l)),[1,3,3,1])
    second=sum(v*comb(r-i+2,2) for i,v in enumerate(p[:r+1]))
    assert first==second
    return first

def brute_H(m):
    # Independent original Q_A path enumeration, including zero phases.
    from itertools import product
    ans=[0]
    for v in product(range(4),repeat=m):
        a=sorted(x for x in v if x)
        c=sum(4-x for x in a)
        ans=add(ans,sh([1],c))
        for x in a:
            ans=add(ans,sh([-1],c+x))
            c+=2*x-4
            ans=add(ans,sh([1],c))
    return ans

def main():
    for m in range(7):
        assert H(m)==brute_H(m),m
    for m in range(1,10):
        for r in range(1,5*m+9):
            exact_difference(m,r)
    m,r=700,2514
    d=exact_difference(m,r)
    s=4**(3*m+1)
    assert -8*s<d<-7*s
    digest=sha256(str(d).encode()).hexdigest()
    assert digest=='390b30f857923f5e02ee6486e07a414e5400c660448474a5be076aa19b4c2f34'
    print('PASS: independent phase enumeration, exact exchange and two coefficient evaluations')
    print('N=4, k=3, (701,702,703) beats (702,702,702) at R=2514')
    print('-8*4^2101 < balanced-minus-unbalanced < -7*4^2101')
    print('signed decimal SHA-256:',digest)

if __name__=='__main__': main()
