#!/usr/bin/env python3
"""Decode the order-20 height weights and verify the unbounded-star tail."""
from pathlib import Path
from fractions import Fraction as F
import base64,zlib,sys
fn=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('golden-tree-ideal-weights20-agent25.b64')
data=zlib.decompress(base64.b64decode(''.join(fn.read_text().split()),validate=True))
assert len(data)==5064
pos=0

def vi():
    global pos
    v=s=0
    while True:
        assert pos<len(data) and s<=63
        x=data[pos];pos+=1;v|=(x&127)<<s
        if x<128:return v
        s+=7

p=0;weights=[]
while pos<len(data):
    p+=vi();v=vi();k=v%4;z=v//4;w=-(z+1)//2 if z%2 else z//2
    assert p>=2 and w
    weights.append((p,k,w))
assert len(weights)==1083 and len(set((p,k) for p,k,w in weights))==1083
assert (5,1,-12430) in weights
# Other prime weights have negative part <= .045 times their norm-log contribution.
# The C++ replay independently checks all these p are prime.
for p,k,w in weights:
    if p==5 or w>=0:continue
    f=1 if p>2 and pow(p-1,(p-1)//2,p)==1 and pow(5%p,(p-1)//2,p)==1 else 2
    if -w<=4500*f*(p.bit_length()-1):continue
    assert p==6329 and p**10>2**121 and -10*w<=4500*f*121
# For k>=19, both conjugate factors of the star-center ratio have
# modulus >99/100 and >15/16, respectively, and norm ratio >2^(-1/4).
assert F(9,5)**19>200 and F(117,100)**19>16
assert (F(99,100)**2*F(15,16)**2)**4>F(1,2)
assert 5**3<2**7
assert 19*(F(12430,100000)-F(45,1000)*F(7,3))-F(955,1000)/4>0
print(100000)
for row in weights:print(*row)
