#!/usr/bin/env python3
"""Literal F4 degree-11 compatibility certificate; no search dependencies."""
from itertools import product
Q=4
P=6398109
A=[4**i for i in range(5)]
B=[1,1176,4640,17084]

def fmul(a,b):
    z=0
    for i in range(2):
        if b>>i&1: z ^= a<<i
    return z^7 if z&4 else z

def digit(a,i): return (a>>(2*i))&3
def degree(a): return (a.bit_length()-1)//2

def scale(a,c):
    return sum(fmul(digit(a,i),c)<<(2*i) for i in range(degree(a)+1))
def mul(a,b):
    z=0
    for i in range(degree(b)+1): z ^= scale(a,digit(b,i))<<(2*i)
    return z

def rem(a,b):
    assert b
    j=degree(b); inv=next(i for i in range(1,4) if fmul(i,digit(b,j))==1)
    while a and degree(a)>=j:
        k=degree(a); a ^= scale(b,fmul(digit(a,k),inv))<<(2*(k-j))
    return a

def points(basis):
    pts=[]
    for coeff in product(range(4),repeat=len(basis)):
        if not any(coeff): continue
        if next(c for c in coeff[::-1] if c)!=1: continue
        a=0
        for c,b in zip(coeff,basis): a^=scale(b,c)
        assert a
        pts.append(a)
    assert len(pts)==len(set(pts))==(4**len(basis)-1)//3
    return pts

def norm(a):
    assert a
    return scale(a,next(i for i in range(1,4) if fmul(i,digit(a,degree(a)))==1))

def rank(rows):
    piv={}
    for a in rows:
        while a:
            j=degree(a)
            if j in piv: a ^= scale(piv[j],digit(a,j))
            else: piv[j]=norm(a); break
    return len(piv)

def main():
    assert degree(P)==11 and digit(P,11)==1
    divisors=0
    for d in range(1,6):
        for f in range(4**d,2*4**d):
            assert rem(P,f)!=0, f
            divisors+=1
    assert rank(A)==5 and rank(B)==4
    pa,pb=points(A),points(B)
    products={norm(rem(mul(a,b),P)) for a in pa for b in pb}
    assert len(products)==len(pa)*len(pb)==28985
    pairs=0
    for i,b in enumerate(pb):
        for c in pb[:i]:
            assert rank([rem(mul(x,y),P) for x in A for y in [b,c]])==10
            pairs+=1
    print('F4 polynomial',P, 'coefficients low-to-high',[digit(P,i) for i in range(12)])
    print('B bases',B, 'coefficient lists',[[digit(b,i) for i in range(degree(b)+1)] for b in B])
    print('PASS:',divisors,'monic trial divisors;',len(pa),len(pb),'projective points;',len(products),'distinct projective products;',pairs,'rank-ten pairs')
if __name__=='__main__': main()
