"""Exact arithmetic for the character-star and coprime-factor lift theorem.
The analytic proof turns these inputs into existence; no state traversal.
"""
from functools import lru_cache
from math import gcd, prod
CASES = {
38:[0x7,0xb,0x3ea621f53],39:[0x73,0xcb,0x4de1567],
41:[0x7,0xf1,0x179a654dd],42:[0x19,0x7ac8f591eb],
48:[0xdc41,0x39abd54c3],66:[0xb,0xb972e5cb972e5cb9],
68:[0x7,0xd,0x8caf84657c232be1],74:[0x7,0x2f,0x11501dad,0xfd785c13d3],
84:[0x3e3,0x4c5,0x3445e987988dec7b5],90:[0x3c5c9ef,0x33783309741bf13f5],
94:[0xb,0x13,0xa7f3aa2cc377da56c64847],96:[0xd,0x3a74e9d3a74e9d3a74e9d3a7],
110:[0x7,0xd,0x232be1195f08caf84657c232be1],
114:[0xa7,0x313,0xcd9253d8b395,0x807a1b82c5e87],
120:[0xbae43974c3,0x2cea07896c836bf833c41],
121:[0x61,0xc1,0x1501d89010e9a0709454856f35e3],
123:[0xab77f59,0x143854d6d9056340d0738102b],
133:[0x268049,0x131e72dec5700cf5a257402e7b61b],
148:[0xab,0x280ffa421,0x103e383e971b136408c933566bf9],
}
# Complete factorizations of 2**degree-1 with multiplicity.
ORDERS = {
2:[3],3:[7],4:[3,5],5:[31],6:[3,3,7],7:[127],
9:[7,73],10:[3,11,31],15:[7,31,151],21:[7,7,127,337],
25:[31,601,1801],26:[3,2731,8191],27:[7,73,262657],
28:[3,5,29,43,113,127],32:[3,5,17,257,65537],
33:[7,23,89,599479],38:[3,174763,524287],
39:[7,79,8191,121369],47:[2351,4513,13264529],
51:[7,103,2143,11119,131071],
63:[7,7,73,127,337,92737,649657],
65:[31,8191,145295143558111],
81:[7,73,2593,262657,71119,97685839],
87:[7,233,1103,2089,4177,9857737155463],
93:[7,2147483647,658812288653553079],
96:[3,3,5,7,13,17,97,193,241,257,673,65537,22253377],
105:[7,7,31,71,127,151,337,106681,122921,29191,152041],
108:[3,3,3,3,5,7,13,19,37,73,109,262657,87211,246241,279073],
112:[3,5,17,29,43,113,127,257,5153,15790321,54410972897],
}

@lru_cache(None)
def prime(p):
    # Deterministic Miller-Rabin for 0 <= p < 2**64, using the
    # Jim Sinclair seven-base set listed at miller-rabin.appspot.com.
    assert 0 < p < 2**64
    if p < 2: return False
    if p % 2 == 0: return p == 2
    t, s = p-1, 0
    while t % 2 == 0: t //= 2; s += 1
    for a in (2,325,9375,28178,450775,9780504,1795265022):
        if a % p == 0: continue
        x = pow(a,t,p)
        if x == 1 or x == p-1: continue
        for _ in range(s-1):
            x = x*x % p
            if x == p-1: break
        else: return False
    return True

def mul(a,b):
    z=0
    while b:
        if b&1: z ^= a
        a <<= 1; b >>= 1
    return z

def mod(a,p):
    while a.bit_length() >= p.bit_length():
        a ^= p << (a.bit_length()-p.bit_length())
    return a

def power(a,k,p):
    z=1
    while k:
        if k&1: z=mod(mul(z,a),p)
        a=mod(mul(a,a),p); k >>= 1
    return z

def main():
    primitive_checks=0
    for n,fs in CASES.items():
        ds=[p.bit_length()-1 for p in fs]
        assert len(set(fs))==len(fs) and all(p&1 for p in fs)
        polynomial=1
        for p,a in zip(fs,ds):
            polynomial=mul(polynomial,p)
            m=(1<<a)-1; primes=ORDERS[a]
            assert prod(primes)==m and all(prime(q) for q in primes)
            assert power(2,m,p)==1
            for q in set(primes): assert power(2,m//q,p)!=1
            primitive_checks+=1
        assert polynomial==((1<<n)|3)
        pairs=[(i,j) for i in range(len(ds)) for j in range(i+1,len(ds)) if gcd(ds[i],ds[j])>1]
        assert len(pairs)==1
        i,j=pairs[0]; a,b=sorted((ds[i],ds[j])); d=(1<<gcd(a,b))-1; Q=1<<b
        assert Q-1>n
        lhs=Q-4-d**3*(3+3*n)
        assert lhs>0 and lhs*lhs>4*Q*d**6
        for k in range(len(ds)):
            if k not in (i,j): assert all(gcd(ds[k],ds[l])==1 for l in range(len(ds)) if k!=l)
        c=d+2
        for _ in range(len(ds)-2): c=2*c+1
        print(n,ds,'d=',d,'cycles=',c,'pairs=',(c-1)//2)
    print('PASS',len(CASES),'orders,',primitive_checks,'primitive-factor checks')

if __name__=='__main__': main()
