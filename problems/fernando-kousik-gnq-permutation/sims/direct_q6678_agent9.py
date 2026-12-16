#!/usr/bin/env python3
"""Independent exact computation of Q6.6--6.8 from their defining exponents.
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

def exponent(qn,e):
    if qn==66:
        m=e//2
        assert e==2*m and e>2
        return 1+2*4**(m-1)+2*4**(e-1)+4**e+2*4**(3*m-1)
    if qn==67: return 1+3*4+3*4**2+2*4**3+4**e+4**(e+1)
    if qn==68: return 1+2*4+4**2+2*4**3+2*4**(e+1)
    raise ValueError(qn)

def g(x,qn,e,p):
    n=exponent(qn,e)
    a=(0,1,0,0); b=(1,0,0,0)
    while n:
        if n&1: b=qm(a,b,p,x)
        n >>= 1
        a=qm(a,a,p,x)
    return b[3]

MODULI={e:int(bin(p)[2:][::-1],2) for e,p in [(4,283),(5,1033),(6,4105),(7,16417),(8,65579)]}

def main():
    for e,p in MODULI.items():
        assert all(rem(p,d)!=0 for d in range(2,1<<(e+1)))
    for qn,e,positive in [(66,4,True),(66,6,True),(67,4,True),(67,5,False),(67,7,False),(67,8,False),(68,4,True),(68,6,False),(68,8,False)]:
        p=MODULI[e]
        seen={}
        for x in range(4**e):
            v=g(x,qn,e,p)
            if v in seen:
                print(f'Q{qn} e={e}: collision ({seen[v]}, {x}) -> {v}; p={p}',flush=True)
                assert not positive
                break
            seen[v]=x
        else:
            assert positive and set(seen)==set(range(4**e))
            print(f'Q{qn} e={e}: defining g bijective on all {4**e} inputs; p={p}',flush=True)
    print('Independent Q6.6--6.8 original-definition checks PASS')

if __name__=='__main__': main()
