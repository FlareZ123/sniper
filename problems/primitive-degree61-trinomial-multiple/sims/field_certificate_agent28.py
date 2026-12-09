#!/usr/bin/env python3
"""Independent polynomial-long-division and partial Pocklington certificate."""
from math import gcd,isqrt,prod
import sys
F=(1<<61)|(1<<45)|(1<<32)|5
P=(1<<61)-1
QS=(61,151,331,1321)
def rem(v,f=F):
    while v.bit_length()>=f.bit_length():
        v^=f<<(v.bit_length()-f.bit_length())
    return v
def product(a,b):
    return rem(sumless_product(a,b))
def sumless_product(a,b):
    z=0
    for i in range(b.bit_length()):
        if b>>i&1:z^=a<<i
    return z
def square(a):
    # Squaring is coefficient interleaving, not the C++ recurrence.
    return rem(sum(1<<(2*i) for i in range(a.bit_length()) if a>>i&1))
def power(n):
    r=1
    for bit in bin(n)[2:]:
        r=square(r)
        if bit=='1':r=rem(r<<1)
    return r
def polynomial_gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a
assert all(61%d for d in range(2,isqrt(61)+1))
r=2
for _ in range(61):r=square(r)
assert r==2 and polynomial_gcd(F,6)==1
# Every prime divisor p of P has order divisible by q for each q in QS.
# Since prod(QS)>sqrt(P), this forces p>sqrt(P), hence P prime.
Q=prod(QS)
assert Q>isqrt(P) and (P-1)%Q==0
print('Pocklington product',Q,'sqrt(P)',isqrt(P))
for q in QS:
    assert all(q%d for d in range(2,isqrt(q)+1))
    for a in range(2,100):
        v=pow(a,(P-1)//q,P)
        if pow(a,P-1,P)==1 and gcd(v-1,P)==1:break
    else:raise AssertionError(q)
    print('prime factor',q,'base',a,'residue',v)
assert power(P)==1 and power(1)==2
print('field irreducible; P prime; alpha order P')
N=int(sys.argv[1]) if len(sys.argv)>1 else 2**31
print('N',N,'endpoint',power(N))
if len(sys.argv)>2:
    pairs=[];counts=[];complete=None
    for line in open(sys.argv[2]):
        s=line.split()
        if not s:continue
        if s[0]=='stage':
            assert s[2]=='even' and s[4]=='odd' and s[8]=='final_residue'
            assert int(s[3])+int(s[5])==N and int(s[9])==power(N)
            counts.append((int(s[1]),int(s[3]),int(s[5]),int(s[7])))
        elif s[0]=='pair':pairs.append(tuple(map(int,s[1:3])))
        elif s[0]=='complete':complete=int(s[2])
    assert [c[0] for c in counts]==[1,2,3] and len({c[1:3] for c in counts})==1
    assert complete==len(pairs)==len(set(pairs))
    assert pairs==sorted(pairs,key=lambda p:(p[1],p[0]))
    for a,b in pairs:
        assert 0<a<b<=N
        ra,rb=power(a),power(b)
        assert ra^rb==1
        print('validated',a,b,ra,rb)
    print('PASS',len(pairs))
