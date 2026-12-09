#!/usr/bin/env python3
import math,hashlib
from pathlib import Path
M=239500800; N=10**9
def prime(n):
    if n<2:return False
    if n%2==0:return n==2
    return all(n%p for p in range(3,math.isqrt(n)+1,2))
D=set()
for d in range(1,math.isqrt(M)+1):
    if M%d==0:D.update((d,M//d))
P=sorted(d+1 for d in D if prime(d+1)); H=[]
def visit(i,rem,n):
    if rem==1:H.append(n)
    for j in range(i,len(P)):
        p=P[j]
        if n*p>N:break
        q=p;f=p-1
        while rem%f==0 and n*q<=N:
            visit(j+1,rem//f,n*q)
            q*=p;f*=p
visit(0,M,1)
H.sort();assert len(P)==232
assert len(H)==len(set(H))==30742
assert sum(H)==19214705084684
out=''.join(str(n)+'\n' for n in H).encode()
expected='f55a9a7637be425f13fcd1c2f22a9545db686a0b8b73d3e9dcac191334591980'
assert hashlib.sha256(out).hexdigest()==expected
assert Path(__file__).with_name('preimages.txt').read_bytes()==out
print('232 candidate primes; 30742 unique preimages; hash verified',expected)
