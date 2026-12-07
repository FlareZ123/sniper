#!/usr/bin/env python3
"""Independent exact binary field/slopes verifier; Python standard library only."""
BASES = [(6,0x43,32,14,54,10),(7,0x83,1,26,70,59),
         (8,0x11b,32,2,32,133),(9,0x211,1,2,68,447),
         (10,0x409,128,2,4,281),(11,0x805,1,2,4,1781),
         (12,0x1053,2048,2,12,820)]

def mod(a,b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def verify(row):
    s,p,u,h0,a,c = row
    q = 1<<s
    for d in range(1,s//2+1):
        assert all(mod(p,(1<<d)|v) for v in range(1<<d))
    def mul(x,y):
        z=0
        while y:
            if y&1: z ^= x
            y >>= 1
            x <<= 1
            if x&q: x ^= p
        return z
    def power(x,n):
        y=1
        while n:
            if n&1:y=mul(y,x)
            x=mul(x,x); n>>=1
        return y
    def inv(x):
        assert x
        return power(x,q-2)
    H=(0,1,h0,1^h0)
    assert len(set(H))==4 and a not in H and u
    assert all(mul(z,z)^z^u for z in range(q))
    for h in H:
        y=mul(a^h,inv(u)); assert y
        assert all(mul(mul(y,y),mul(z,z)^z)^c^y for z in range(q))
        for k in H[1:]:
            for y in range(q):
                b=a^h^mul(u,y)
                assert mul(mul(mul(y,y),y),mul(b,b)^mul(k,b)) ^ mul(mul(c,y)^mul(y,y)^k,mul(k,k))
    # K=L[theta], theta^2=theta+u; (v,w) encodes v+w theta.
    # Inverse of x+t theta via conjugate x+t+t theta and norm x^2+x*t+u*t^2.
    slopes=set()
    count=0
    for t in (0,1):
        for x in range(q):
            if not (x or t):continue
            v=x^t; w=t
            norm=mul(x,v) ^ (u if t else 0)
            ni=inv(norm)
            vi=mul(v,ni); wi=mul(w,ni)
            for h in H:
                r=h^(a if t else 0); j=mul(x,x)^(c if t else 0)
                jw=mul(j,wi)
                slope=(mul(r,vi)^mul(u,jw),mul(r,wi)^mul(j,vi)^jw)
                assert slope not in slopes,(s,t,x,h,slope)
                slopes.add(slope); count+=1
    assert count==8*q-4
    print(f's={s}: irreducibility, 12 quintics, 4 quadratics, {count} distinct finite slopes; head weight 2: PASS',flush=True)

if __name__=='__main__':
    for row in BASES:verify(row)
