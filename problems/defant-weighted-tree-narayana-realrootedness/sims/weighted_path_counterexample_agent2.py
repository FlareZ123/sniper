#!/usr/bin/env python3
"""Rejected witness for Defant's weighted-tree real-rootedness question.
Agent28 corrected singleton gcd normalization; all roots of this example are real.
Python 3 standard library only. Coefficients in ascending degree order.
"""
from itertools import product
from functools import reduce, lru_cache
from math import comb, gcd

# Path 5--3--0--1--2--4, with all translations d_v+1 positive.
EDGES = ((0,1,1),(1,2,2),(0,3,1),(2,4,11),(3,5,2))
D = (0,0,21,0,38,43)

def add(a,b):
    c = [0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i] += x
    for i,x in enumerate(b): c[i] += x
    return c

def mul(a,b):
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j] += x*y
    return c

@lru_cache(None)
def gamma_poly(d):
    return [comb(2*j,j)//(j+1)*comb(d,2*j) for j in range(d//2+1)]

@lru_cache(None)
def narayana_shifted(d):
    # N_{d+1}(x)/x, directly from the source definition.
    return [comb(d+1,k)*comb(d+1,k+1)//(d+1) for k in range(d+1)]

def reconstruct():
    gamma, direct, seen = [0], [0], set()
    degree = sum(D)+sum(m for _,_,m in EDGES)
    for ks in product(*(range(m+1) for _,_,m in EDGES)):
        d = list(D)
        for (u,v,m),k in zip(EDGES,ks):
            d[u] += k
            d[v] += m-k
        assert sum(d) == degree and tuple(d) not in seen
        seen.add(tuple(d))
        gamma = add(gamma,reduce(mul,map(gamma_poly,d),[1]))
        direct = add(direct,reduce(mul,map(narayana_shifted,d),[1]))
    assert len(seen) == 432
    transformed = [0]*(degree+1)
    for j,c in enumerate(gamma):
        for k in range(degree-2*j+1):
            transformed[k+j] += c*comb(degree-2*j,k)
    assert transformed == direct
    return degree,gamma,direct

def primitive(a):
    # Scale by a POSITIVE gcd only; never change the sign.
    while a and not a[-1]: a.pop()
    if not a: return []
    g = reduce(gcd,a,0)
    assert g > 0
    return [x//g for x in a]

def sturm(p):
    a = primitive(p[:])
    b = primitive([i*x for i,x in enumerate(a)][1:])
    signs = []
    while b:
        signs.append((len(a)-1,1 if a[-1]>0 else -1,1 if a[0]>0 else -1 if a[0]<0 else 0))
        r = a[:]
        # Each iteration is a positive multiple of ordinary long division.
        # Primitive normalization preserves that positivity.
        n,lc = len(b),b[-1]
        while len(r)>=n:
            shift=len(r)-n
            c=r[-1]*(1 if lc>0 else -1)
            r=[abs(lc)*x for x in r]
            for j,x in enumerate(b): r[shift+j]-=c*x
            r=primitive(r)
        a,b=b,[-x for x in r]
    signs.append((len(a)-1,1 if a[-1]>0 else -1,1 if a[0]>0 else -1 if a[0]<0 else 0))
    return signs

def variations(s):
    s=[x for x in s if x]
    return sum(a*b<0 for a,b in zip(s,s[1:]))

def main():
    degree,gamma,direct=reconstruct()
    assert degree==119 and len(gamma)==60 and len(direct)==120
    assert gamma[0]==432 and gamma[-1]==12948187387986441329434192879200
    assert all(c>0 for c in gamma)
    signs=sturm(gamma)
    assert signs==[(j,1,1) for j in range(59,-1,-1)]
    vm=variations([s*(-1)**j for j,s,c in signs])
    v0=variations([c for j,s,c in signs])
    assert (vm,v0)==(59,0)
    assert signs[-1][0]==0
    assert vm-v0==59
    print('allocation count: 432; shifted Narayana degree:',degree)
    print('gamma degree:',len(gamma)-1,'constant:',gamma[0],'leading:',gamma[-1])
    print('Sturm degrees: 59,58,...,0; both endpoint coefficient signs all +')
    print('variations at -infinity and 0:',vm,v0,'negative roots:',vm-v0)
    print('gcd degree:',signs[-1][0],'; nonreal gamma roots:',len(gamma)-1-(vm-v0))
    print('Direct Narayana reconstruction equals gamma transform:', True)
    print('This example is log-concave:',all(direct[i]**2>=direct[i-1]*direct[i+1] for i in range(1,len(direct)-1)))

if __name__=='__main__': main()
