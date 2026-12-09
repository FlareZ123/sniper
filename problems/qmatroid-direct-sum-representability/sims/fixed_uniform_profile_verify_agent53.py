#!/usr/bin/env python3
"""Exact polynomial certificates for U(2,4) + U(1,2), q=2.
The extra uniform block of corank one is appended by the theorem in
fixed-uniform-profile-agent53.md. No third-party packages needed to verify.
"""
from itertools import combinations
from mixed_multi_verify_agent53 import mul, rem, gcd, lcm, irreducible, det, result, add, prod

B6 = [(31,55,12,52), (33,23,2,38), (57,28,21,43), (48,57,14,35)]


def relations():
    # The strict condition for a 2-plane is: no line in block 2 and
    # the whole plane cannot be in block 1. Enumerate canonical bases.
    for x,y in combinations(range(1,64),2):
        if y>x^y or not all(z&15 for z in (x,y,x^y)):
            continue
        if not (x>>4 or y>>4):
            continue
        yield x,y


def certificate(B, modulus):
    assert irreducible(modulus)
    P=det(B)
    assert rem(P,modulus)
    f1=[(0,0,0,0)]
    for x in range(1,16):
        j=(x&-x).bit_length()-1
        f1.append(add(f1[x^(1<<j)], B[j]))
    for a,b,c,d in f1[1:]:
        h=det([(a,b),(c,d)])
        assert rem(h,modulus)
        P=lcm(P,h)
    f2=[(0,0),(1,0),(0,1),(1,1)]
    def forms(x):
        a,b,c,d=f1[x&15]
        return [(a,b),(c,d),f2[x>>4]]
    count=0
    for x,y in relations():
        u,v=forms(x),forms(y)
        p=[add(prod(u[j],v[k]),prod(u[k],v[j])) for j,k in [(0,1),(0,2),(1,2)]]
        c=[]
        for mask in range(1,8):
            z=(0,0,0)
            for i in range(3):
                if mask>>i&1:z=add(z,p[i])
            c.append(z)
        H=[h for a,b in combinations(c,2) if rem(h:=result(a,b),modulus)]
        if not H:
            # In case the binary span of the minors has no good pair,
            # use its span over F2[Y] with one extra coefficient Y.
            c += [add(a,tuple(mul(2,v) for v in b)) for a,b in combinations(c,2)]
            H=[h for a,b in combinations(c,2) if rem(h:=result(a,b),modulus)]
        assert H, (x,y)
        h=min(H,key=lambda h:(lcm(P,h).bit_length(),h.bit_length(),h))
        P=lcm(P,h)
        count+=1
    assert count==525
    return P

FACTORS = [
    (0x2,12), (0x3,10), (0x7,5), (0xb,4), (0xd,3), (0x13,2), (0x19,2),
    (0x1f,2), (0x25,2), (0x29,2), (0x2f,1), (0x37,2), (0x3b,1), (0x3d,2),
    (0x49,1), (0x57,1), (0x5b,1), (0x61,2), (0x67,1), (0x6d,1), (0x73,1),
    (0x75,1), (0x83,1), (0x89,1), (0x8f,1), (0x91,1), (0x9d,1), (0xa7,1),
    (0xbf,1), (0xc1,1), (0xcb,1), (0xd3,1), (0xd5,1), (0xe5,1), (0xef,1),
    (0xf1,1), (0xf7,1), (0xfd,1), (0x11b,1), (0x11d,1), (0x139,1), (0x15f,1),
    (0x165,1), (0x169,1), (0x177,1), (0x187,1), (0x18b,1), (0x18d,1), (0x19f,1),
    (0x1a9,1), (0x1b1,1), (0x1bd,1), (0x1c3,1), (0x1cf,1), (0x1d7,1), (0x1e7,1),
    (0x1f3,1), (0x1f9,1), (0x211,1), (0x221,1), (0x233,1), (0x24b,1), (0x25f,1),
    (0x26f,1), (0x277,1), (0x287,1), (0x295,1), (0x2a5,1), (0x2cf,1), (0x2d1,1),
    (0x2db,1), (0x2f5,1), (0x2f9,1), (0x331,1), (0x34f,1), (0x373,1), (0x385,1),
    (0x3cd,1), (0x3e9,1), (0x40f,1), (0x453,1), (0x48b,1), (0x4c9,1), (0x4ed,1),
    (0x51f,1), (0x531,1), (0x58f,1), (0x5a1,1), (0x625,1), (0x65b,1), (0x70f,1),
    (0x735,1), (0x78d,1), (0x7b1,1), (0x7db,1), (0x805,1), (0x863,1), (0x865,1),
    (0x871,1), (0x88d,1), (0x8f5,1), (0xa15,1), (0xa91,1), (0xad5,1), (0xb4b,1),
    (0xb59,1), (0xb6f,1), (0xbb7,1), (0xd27,1), (0xd47,1), (0xd59,1), (0xe2b,1),
    (0xef3,1), (0xef9,1), (0xf9b,1), (0x10eb,1), (0x114f,1), (0x12cb,1), (0x15a9,1),
    (0x1603,1), (0x18f1,1), (0x19f9,1), (0x1b0b,1), (0x1b8f,1), (0x1ca5,1), (0x1cc9,1),
    (0x1ccf,1), (0x1cd7,1), (0x1d51,1), (0x1d5b,1), (0x1ed3,1), (0x1f4b,1), (0x210d,1),
    (0x264b,1), (0x2699,1), (0x26c3,1), (0x2885,1), (0x2a21,1), (0x2a69,1), (0x2bb3,1),
    (0x2c0f,1), (0x2d19,1), (0x2f17,1), (0x317b,1), (0x35d5,1), (0x3d69,1), (0x3ddb,1),
    (0x3e09,1), (0x3f43,1), (0x4257,1), (0x5271,1), (0x5c79,1), (0x5e03,1), (0x648b,1),
    (0x6b7d,1), (0x744f,1), (0x7cd1,1), (0x8c27,1), (0xa7bd,1), (0xb243,1), (0xb3a5,1),
    (0xc0e3,1), (0xdf17,1), (0xf2f9,1), (0x10e97,1), (0x1139d,1), (0x125e5,1), (0x12ec9,1),
    (0x139bd,1), (0x146cb,1), (0x1490b,1), (0x15e25,1), (0x15ff3,1), (0x17ca1,1), (0x18683,1),
    (0x18d1b,1), (0x18fcb,1), (0x198b9,1), (0x1d7b1,1), (0x1da31,1), (0x232f1,1), (0x25f81,1),
    (0x2d6cb,1), (0x31bb3,1), (0x3ba33,1), (0x44765,1), (0x4ac65,1), (0x544fb,1), (0x5d407,1),
    (0x6d751,1), (0x72c5b,1), (0x76699,1), (0xc096d,1), (0xcac31,1), (0x105d49,1), (0x1279f9,1),
    (0x19d9c1,1),
]
MODULI = [(6, 67), (7, 171), (8, 299), (9, 515), (10, 1033), (11, 2071), (12, 4105), (13, 8219), (14, 16417), (15, 32771), (16, 65579), (17, 131081), (18, 262153), (19, 524327), (20, 1048585)]

if __name__=='__main__':
    P=certificate(B6,0x43)
    Q=1
    for p,e in FACTORS:
        assert irreducible(p)
        for _ in range(e):Q=mul(Q,p)
    assert Q==P and P.bit_length()-1==2229
    assert max(p.bit_length()-1 for p,e in FACTORS)==20
    for b,p in MODULI:
        assert p.bit_length()-1==b and irreducible(p) and rem(P,p)
    assert [b for b,p in MODULI]==list(range(6,21))
    print('PASS: 15 singleton and 525 full strict relation spaces')
    print('Certificate degree 2229, 197 irreducible factors, maximum degree 20')
    print('All b >= 6 certified')
