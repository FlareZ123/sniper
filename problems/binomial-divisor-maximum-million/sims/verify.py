#!/usr/bin/env python3
"""Independent exact integer verification of the logarithm brackets and incumbent factorization."""
import collections
import hashlib
import math
import sys
sys.set_int_max_str_digits(0)
LO=[0,4096,6492,8192,9510,10588,11498,12288,12984,13606,14169,14684,15157,15594,16002,16384,16742,17080,17399,17702]
HI=[0,4096,6493,8192,9511,10589,11499,12288,12985,13607,14170,14685,15158,15595,16003,16384,16743,17081,17400,17703]
for e,(lo,hi) in enumerate(zip(LO,HI)):
    v=pow(e+1,4096)
    assert 2**lo<=v<=2**hi
    assert lo==v.bit_length()-1 and hi==lo+(v&(v-1)!=0)
n,k=999973,499979
s=bytearray(b'\x01')*(n+1)
s[:2]=b'\0\0'
for p in range(2,math.isqrt(n)+1):
    if s[p]:
        s[p*p::p]=b'\0'*((n-p*p)//p+1)
pairs=[]
for p in range(2,n+1):
    if s[p]:
        q,e=p,0
        while q<=n:
            e+=n//q-k//q-(n-k)//q
            q*=p
        if e:pairs.append((p,e))
hist=collections.Counter(e for p,e in pairs)
assert hist=={1:53422,2:52,3:2,4:2,5:2,9:2}
assert len(pairs)==53482
product=math.prod(e+1 for p,e in pairs)
assert product==2**53430*3**54*5**4
assert sum(LO[e] for p,e in pairs)==219237888
decimal=str(product)
assert len(decimal)==16113
assert hashlib.sha256(decimal.encode()).hexdigest()=="eb871647369adda8a099759f9b395fb12583cba0e5a9081767bed7f1c2454893"
data='\n'.join(f'{p}^{e}' for p,e in pairs)+'\n'
assert hashlib.sha256(data.encode()).hexdigest()=="2343ebd1f84e4627e76d919a907a17fa497a9ad2e8aed2c8ade0923ab842edd7"
if "--write" in sys.argv:
    open("prime-exponents.txt","w").write(data)
    open("maximum.txt","w").write(decimal+"\n")
print("OK",len(pairs),sorted(hist.items()),len(decimal),219237888)
