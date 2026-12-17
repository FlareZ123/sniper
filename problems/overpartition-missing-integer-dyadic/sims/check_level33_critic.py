from math import gcd, isqrt
from itertools import product

SECTORS = list(product((1, -1), repeat=2))

def trace(n, a, modulus=None):
    x, y = 2, a
    for _ in range(n):
        x, y = y, a*y-2*x
        if modulus:
            x, y = x % modulus, y % modulus
    return x

def classnum(m):
    total = 0
    for a in range(1, isqrt(m//3)+1):
        for b in range(-a, a+1):
            v = b*b+m
            if v % (4*a):
                continue
            c = v//(4*a)
            if c < a or gcd(gcd(a,b),c) != 1:
                continue
            if (abs(b)==a or a==c) and b<0:
                continue
            total += 1
    return total

def leg(a,p):
    x=pow(a%p,(p-1)//2,p)
    assert x in (1,p-1)
    return 1 if x==1 else -1

def census(t):
    q=2**t
    counts=[0]*4
    seen=set()
    for u in range(1,isqrt(4*q)+1,2):
        d=4*q-u*u
        for v in range(1,isqrt(d)+1,2):
            if d%(v*v):
                continue
            m=d//(v*v)
            assert m not in seen
            seen.add(m)
            k=SECTORS.index((leg(-m,3),leg(-m,11)))
            counts[k]+=classnum(m)
    return counts, len(seen)

def numerators(t, modulus=None):
    q=pow(2,t,modulus) if modulus else 2**t
    A=trace(t,1,modulus)
    S=trace(t,-2,modulus)
    return (q-5-2*S-A,q+1+2*S+A,q+1+A,q-1-A)

def U8(t):
    assert t>=9 and t%2
    A=pow(27,t,32)
    nums=(-5-A,1+A,1+A,-1-A)
    assert all(x%4==0 for x in nums)
    return tuple(x//4%8 for x in nums)

def check():
    fields=0
    for t in (1,3,5,7,9,11):
        counts,n=census(t)
        fields+=n
        assert tuple(4*x for x in counts)==numerators(t)
    for t in range(3,256,2):
        assert tuple(x%8//4 for x in numerators(t,8))==(0,1,1,1)
        if t>=9:
            assert tuple(x%32//4 for x in numerators(t,32))==U8(t)
    # The recurrence admits 27 as a root mod 32, so the two base
    # values below certify the closed formula by induction.
    assert (27*27-27+2)%32==0
    assert all(trace(t,1,32)==pow(27,t,32) for t in (5,6))
    # Exponent residue classes modulo 2 exhaust the boundary tables:
    # 3 and 11 are both 3 mod 8, and 27 has order eight mod 32.
    for b in range(3,13):
        for p,index in ((3,0),(11,1)):
            t=p**b
            d=tuple((U8(t)[k]-e[index]*U8(t//p)[k])%8 for k,e in enumerate(SECTORS))
            x,y=(6,2) if b%2 else (2,6)
            assert d==((x,y,0,0) if p==3 else (x,0,y,0))
    for b in range(2,12):
        for c in range(2,12):
            t=3**b*11**c
            d=tuple((U8(t)[k]-e*U8(t//3)[k]-f*U8(t//11)[k]+e*f*U8(t//33)[k])%8 for k,(e,f) in enumerate(SECTORS))
            assert d==(4,0,0,0)
    residues=[11**i*5**j%32 for i in range(8) for j in range(2)]
    assert sorted(residues)==list(range(1,32,2))
    assert all((11**i*5**j%4==1)==(i%2==0) for i in range(8) for j in range(2))
    print(f'PASS: {fields} norm orders; 127 odd trace parities; 20 pure and 100 mixed boundary cases; residue permutation')

if __name__=='__main__':
    check()
