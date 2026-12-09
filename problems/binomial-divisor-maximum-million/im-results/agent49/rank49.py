#!/usr/bin/env python3
"""Exact bracket, leaf-ratio, and complete winning factorization checks."""
from collections import Counter
from fractions import Fraction
from math import isqrt, prod
import hashlib, re, sys
Q=16384
source=open('center49.cpp').read()
LO,HI=[list(map(int,re.search(r'constexpr int '+s+r'\[\]=\{([^}]+)\};',source).group(1).split(','))) for s in ('LO','HI')]
assert len(LO)==len(HI)==20
for e,(lo,hi) in enumerate(zip(LO,HI)):
    x=(e+1)**Q
    assert lo==x.bit_length()-1 and hi==lo+bool(x&(x-1))
assert LO==sorted(LO) and HI==sorted(HI)
Mhist={1:53422,2:52,3:2,4:2,5:2,9:2}
M=2**53430*3**54*5**4
assert sum(LO[e]*v for e,v in Mhist.items())==876951560
# Use prime exponents of the small divisor-count factors to form compact ratios.
def factors_hist(hist):
    exp=Counter()
    for e,h in hist.items():
        x=e+1
        for p in (2,3,5,7,11,13,17,19):
            while x%p==0:exp[p]+=h;x//=p
        assert x==1
    return exp
base=factors_hist(Mhist)
assert base=={2:53430,3:54,5:4}
def ratio(hist):
    exp=factors_hist(hist);exp.subtract(base)
    return Fraction(prod(p**e for p,e in exp.items() if e>0),prod(p**(-e) for p,e in exp.items() if e<0))
rows=[];seen=set()
for line in open(sys.argv[1] if len(sys.argv)>1 else 'leaves.log'):
    tag,n,k,*h=line.split(); n,k=int(n),int(k);h=list(map(int,h))
    assert tag=='LEAF' and len(h)==19 and 1<=k<=n//2 and n<=1000000 and (n,k) not in seen
    seen.add((n,k));hist={e+1:v for e,v in enumerate(h) if v}
    rows.append((ratio(hist),n,k,hist))
assert len(rows)==2226
rows.sort(reverse=True)
assert rows[0][:3]==(1,999973,499979) and rows[0][3]==Mhist
assert rows[1][:3]==(Fraction(21,25),999975,499981)
assert rows[2][0]<rows[1][0]
assert [sum(r>=Fraction(1,2**i) for r,*_ in rows) for i in range(5)]==[1,26,268,1031,2225]
for i in range(5):
    print('THRESHOLD',Fraction(1,2**i),sum(r>=Fraction(1,2**i) for r,*_ in rows))
print('RETAINED',len(rows),'MINIMUM',rows[-1][0])
for j,(r,n,k,hist) in enumerate(rows[:30]):print(j+1,n,k,r,hist)
with open('ranked-sixteenth.tsv','w') as f:
    f.write('n\tk\tratio_numerator\tratio_denominator\thistogram\n')
    for r,n,k,hist in rows:
        if r>=Fraction(1,16):f.write(f'{n}\t{k}\t{r.numerator}\t{r.denominator}\t'+','.join(f'{e}:{v}' for e,v in hist.items())+'\n')
# Complete prime-exponent certificate, using an independent Eratosthenes sieve and base-p borrows.
n,k=999973,499979
s=bytearray(b'\x01')*(n+1);s[:2]=b'\0\0'
for p in range(2,isqrt(n)+1):
    if s[p]:s[p*p::p]=b'\0'*((n-p*p)//p+1)
pairs=[]
for p in range(2,n+1):
    if not s[p]:continue
    a,b=n,k;borrow=0;e=0
    while a or b:
        borrow=int(a%p< b%p+borrow);e+=borrow;a//=p;b//=p
    assert borrow==0
    if e:pairs.append((p,e))
assert Counter(e for p,e in pairs)==Mhist
sys.set_int_max_str_digits(0)
assert prod(e+1 for p,e in pairs)==M
factor=''.join(f'{p}^{e}\n' for p,e in pairs)
assert hashlib.sha256(factor.encode()).hexdigest()=='2343ebd1f84e4627e76d919a907a17fa497a9ad2e8aed2c8ade0923ab842edd7'
assert hashlib.sha256(str(M).encode()).hexdigest()=='eb871647369adda8a099759f9b395fb12583cba0e5a9081767bed7f1c2454893'
print('PASS exact maximum, ratios, bracket and full prime-exponent certificate')
