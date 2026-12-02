"""Exact arithmetic for the order-83 balanced-overlap lift (standard library)."""
from math import gcd, lcm, prod
from verify_sparse_primitive_agent9 import prime64, power

def carryless(a,b):
    c=0
    while b:
        if b&1:c^=a
        a<<=1;b>>=1
    return c

def positive(Q,d,margin=0):
    # (Q-4)/d^3 - 2 sqrt(Q) - 3 > margin
    a=Q-4-(3+margin)*d**3
    return a>0 and a*a>4*Q*d**6

n=83
rows=[
    (2,0x7,[3]),
    (14,0x665d,[3,43,127]),
    (26,0x79ceddb,[3,2731,8191]),
    (41,0x360d374da57,[13367,164511353]),
]
p=1
for d,f,fac in rows:
    M=(1<<d)-1
    assert f.bit_length()==d+1 and prod(fac)==M
    assert all(prime64(q) for q in fac)
    assert power(2,M,f)==1 and all(power(2,M//q,f)!=1 for q in fac)
    p=carryless(p,f)
assert p==(1<<n)|3
M2,M14,M26,M41=[(1<<d)-1 for d,_,_ in rows]
assert gcd(M2,M14)==3 and M14>n and positive(1<<14,3,3*n)
B=lcm(M2,M14)
assert B>n and gcd(B,M26)==3
assert gcd(M2,M26)==gcd(M14,M26)==3 and positive(1<<26,3)
assert gcd(lcm(B,M26),M41)==1
print('PASS: n=83 primitive 2,14,26,41; 2 -> 10 -> 21 pairs by balanced lift')
