from math import isqrt, lcm

p, q = 309583, 311347
def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))
def order_cert(a, d, factors):
    assert prime(a) and pow(2,d,a)==1
    assert all(prime(r) and d%r==0 and pow(2,d//r,a)!=1 for r in factors)
    t=d
    for r in factors:
        while t%r==0: t//=r
    assert t==1
order_cert(p,441,[3,7])
order_cert(q,882,[2,3,7])
assert lcm(2,441)==lcm(2,882)==882
sieve=bytearray(b'\x01')*(q+1)
sieve[:2]=b'\x00\x00'
for r in range(2,isqrt(q)+1):
    if sieve[r]:
        sieve[r*r:q+1:r]=b'\x00'*((q-r*r)//r+1)
i,j=sum(sieve[:p+1]),sum(sieve)
assert (i,j,j-i+1)==(26773,26905,133)
assert 231*230//2<=i<231*232//2
assert 232*231//2<=j<232*233//2
print("PASS: effective order 882, prime indices",i,j,"shifted window length",j-i+1)
