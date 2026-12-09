#!/usr/bin/env python3
"""Independent exact computation of the defining g_{n,4}, using reciprocal moduli.
The coefficient of U^3 in U^n mod (U^4+U+x) equals the root power sum.
"""

def rem(a,b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def mul(a,b,p):
    # Multiplication by X with reduction in the field, not convolution then remainder.
    top = 1 << (p.bit_length()-1)
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1
        a <<= 1
        if a&top: a ^= p
    return z

def qm(a,b,p,x):
    t=[0]*7
    for i,ai in enumerate(a):
        for j,bj in enumerate(b): t[i+j] ^= mul(ai,bj,p)
    for i in range(6,3,-1):
        t[i-3] ^= t[i]
        t[i-4] ^= mul(t[i],x,p)
    return tuple(t[:4])

def g(x,e,p):
    n=1+4**(e-2)+4**(e-1)+2*4**e
    a=(0,1,0,0); b=(1,0,0,0)
    while n:
        if n&1: b=qm(a,b,p,x)
        n >>= 1
        a=qm(a,a,p,x)
    return b[3]

def main():
    for e,p in [(3,97),(5,1153),(7,16897)]:
        # Every reducible degree 2e binary monic polynomial has a factor of degree <= e.
        assert all(rem(p,d)!=0 for d in range(2,1<<(e+1)))
        seen={}
        for x in range(4**e):
            v=g(x,e,p)
            if v in seen:
                print(f'e={e}: original-input collision ({seen[v]}, {x}) -> {v}; reciprocal modulus={p}')
                assert e!=3
                break
            seen[v]=x
        else:
            assert e==3 and set(seen)==set(range(64))
            print('e=3: defining g is bijective, all 64 inputs checked')
    print('independent source-level finite checks PASS')

if __name__=='__main__': main()
