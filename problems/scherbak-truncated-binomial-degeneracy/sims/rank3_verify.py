#!/usr/bin/env python3
"""Verify first-prime survivors with a distinct prime and exact counts.
Run rank3_full 3 110 > hits.txt before this script.
No dependencies outside Python standard library.
"""
from pathlib import Path
from math import comb, isqrt
import sys
p=65519
assert all(p%i for i in range(2,isqrt(p)+1))
assert all(65521%i for i in range(2,isqrt(65521)+1))

def coeff(d,m):
    a=[pow(d,-1,p)]
    for j in range(1,m+1):
        a.append(a[-1]*(m-j+1)*pow(d-j,-1,p)%p)
    return a

def diff(d,a,b):
    aa=coeff(d,a);bb=coeff(d,b)
    return [(bb[j]-(aa[j] if j<len(aa) else 0))%p for j in range(1,len(bb))]

def gcd_degree(a,b):
    while b:
        q=pow(b[-1],-1,p)
        while len(a)>=len(b):
            v=a[-1]*q%p;offset=len(a)-len(b)
            for i,z in enumerate(b): a[offset+i]=(a[offset+i]-v*z)%p
            while a and not a[-1]: a.pop()
        a,b=b,a
    return len(a)-1
hits=0
pairhits=0
survivors=[]
seen=set()
summary=None
for line in Path(sys.argv[1]).read_text().splitlines():
    fields=line.split()
    if fields[0]=='HIT':
        _,d,a,b,c,word,g=fields; d,a,b,c,g=map(int,(d,a,b,c,g)); assert 3<=d<=110 and 0<=a<b<c<d and word=='degree' and g>0
        assert (d,a,b,c) not in seen;seen.add((d,a,b,c));hits+=1
        g2=gcd_degree(diff(d,a,b),diff(d,b,c))
        if g2: survivors.append((d,a,b,c,g2))
    elif fields[0]=='PAIRHIT':
        _,d,a,b,word,g=fields; d,a,b,g=map(int,(d,a,b,g)); assert 3<=d<=110 and 0<=a<b<d and word=='degree' and g>0
        assert (d,a,b) not in seen;seen.add((d,a,b));pairhits+=1
        g2=gcd_degree(coeff(d,a),coeff(d,b))
        if g2: survivors.append((d,a,b,g2))
    elif fields[0]=='TOTAL':
        assert summary is None and len(fields)==6 and fields[3]=='PAIRS'
        summary=tuple(map(int,[fields[1],fields[2],fields[4],fields[5]]))
    else: raise AssertionError(line)
assert summary==(sum(comb(d,3) for d in range(3,111)),hits,sum(comb(d,2) for d in range(3,111)),pairhits)
assert (hits,pairhits)==(99,4)
print('first-prime counts',summary,'second-prime survivors',survivors)
assert not survivors
print('PASS: all rank-two and rank-three planes through ambient degree 110')
