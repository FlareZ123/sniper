#!/usr/bin/env python3
"""Check complete disjoint-prefix transcript, field witnesses, and Frobenius families."""
from pathlib import Path
from collections import Counter
from math import gcd,isqrt,prod
import sys
F=(1<<61)|(1<<45)|(1<<32)|5
P=(1<<61)-1
N=2**34

def rem(v,f=F):
    while v.bit_length()>=f.bit_length():v^=f<<(v.bit_length()-f.bit_length())
    return v

def sq(x):return rem(sum(1<<(2*i) for i in range(x.bit_length()) if x>>i&1))
def power(n):
    x=1
    for a in bin(n)[2:]:
        x=sq(x)
        if a=='1':x=rem(2*x)
    return x

def pgcd(a,b):
    while b:a,b=b,rem(a,b)
    return a
assert all(61%d for d in range(2,isqrt(61)+1))
x=2
for _ in range(61):x=sq(x)
assert x==2 and pgcd(F,6)==1
qs=(61,151,331,1321);Q=prod(qs)
assert Q>isqrt(P) and (P-1)%Q==0
for q in qs:
    assert all(q%d for d in range(2,isqrt(q)+1))
    assert any(pow(a,P-1,P)==1 and gcd(pow(a,(P-1)//q,P)-1,P)==1 for a in range(2,100))
assert power(P)==1

# Input lines: part, even, odd, retained, filtered even, pair count;
# pair, prefix, a, b. The compact transcript was extracted from all raw logs.
counts={};pairs={};endpoint=None
for line in Path(sys.argv[1]).read_text().splitlines():
    t=line.split()
    if not t or t[0].startswith('#'):continue
    if t[0]=='endpoint':endpoint=int(t[1]);continue
    if t[0]=='part':
        p,e,o,r,f,c=map(int,t[1:]);assert p not in counts and r<=o and f<=e
        counts[p]=(e,o,r,f,c)
    elif t[0]=='pair':
        p,a,b=map(int,t[1:]);assert 0<a<b<=N and (a,b) not in pairs
        ra,rb=power(a),power(b);assert ra^rb==1 and ra>>58==rb>>58==p
        pairs[a,b]=p
    else:raise ValueError(t)
assert endpoint==power(N) and sorted(counts)==list(range(8))
assert sum(e+o for e,o,_,_,_ in counts.values())==N
assert Counter(pairs.values())==Counter({p:c for p,(_,_,_,_,c) in counts.items()})
for j in range(31,35):
    z=[(a,b) for a,b in pairs if b<=2**j]
    print(j,len(z),'primitive (one exponent odd)',sum(bool((a|b)&1) for a,b in z))
    if j==32:
        assert sorted(z,key=lambda p:p[1])==[(301682885,848144186),(452471585,1293170928),(603365770,1696288372),(2185923149,2202121232),(904943170,2586341856),(355893359,2785394282),(1206731540,3392576744),(3043955782,4242304083)]
for a,b in pairs:
    if (a|b)&1==0:assert (a//2,b//2) in pairs
    if 2*b<=N:assert (2*a,2*b) in pairs
print('PASS: all',len(pairs),'pairs; full coverage',N,'endpoint',endpoint)
