#!/usr/bin/env python3
"""Independent exact verifier for binary rank-two AU odd widths.
Usage: python3 verify.py witnesses.txt
All numbers encode binary polynomial coefficients low bit first.
No random choices, no third-party packages, no exponential subspace scan.
"""
from fractions import Fraction
from math import comb, factorial
import sys

def deg(x): return x.bit_length() - 1

def qr(a,b):
    assert b > 0
    q = 0
    while a and deg(a) >= deg(b):
        i = deg(a)-deg(b)
        q |= 1 << i
        a ^= b << i
    return q,a

def mul(a,b):
    x=0
    while b:
        l=b&-b
        x^=a<<(l.bit_length()-1)
        b^=l
    return x

def gcd(a,b):
    while b: a,b=b,qr(a,b)[1]
    return a

def sqmod(a,p): return qr(mul(a,a),p)[1]

def irr(p):
    # Full half-degree Rabin test: no irreducible factor of degree <= m/2.
    # The Frobenius identity additionally checks the full degree.
    m=deg(p)
    if m<1:return False
    x=qr(2,p)[1];z=x
    for i in range(1,m+1):
        z=sqmod(z,p)
        if i<=m//2 and gcd(z^x,p)!=1:return False
    return z==x

def degree_multiset(f):
    # Compute each cumulative count of degree-i irreducibles of multiplicity >=j
    # directly from the ORIGINAL f, by stripping factors with degree dividing i.
    # Subtract earlier proper-divisor degree counts. No search routine is imported.
    n=deg(f);assert f>0
    if n==0:return []
    z=qr(2,f)[1];x=z;layers={};out=[]
    for i in range(1,n//2+1):
        z=sqmod(z,f)
        g=gcd(z^x,f);h=f;cum=[]
        while g!=1:
            h,r=qr(h,g);assert r==0
            cum.append(deg(g))
            g=gcd(h,g)
        prev=[j for j in layers if i%j==0]
        v=[]
        for k in range(len(cum)):
            rem=cum[k]-sum(j*(layers[j][k] if k<len(layers[j]) else 0) for j in prev)
            assert rem>=0 and rem%i==0
            v.append(rem//i)
        while v and v[-1]==0:v.pop()
        assert all(v[j]>=v[j+1] for j in range(len(v)-1))
        if v:
            layers[i]=v
            for j,c in enumerate(v):
                out.extend([(i,j+1)]*(c-(v[j+1] if j+1<len(v) else 0)))
    rem=n-sum(i*j for i,j in out)
    if rem:
        assert rem>n//2
        out.append((rem,1))
    assert sum(i*j for i,j in out)==n
    return out

def unordered_pairs(f,d):
    # All nonzero F2 polynomials monic. Each divisor choice produces one ordered
    # factorization; complementary exponents exchange the factors.
    degs=degree_multiset(f);n=deg(f)
    # Independent DP by a dictionary of counts, not the search code's arrays.
    h={0:1}
    for e,a in degs:
        g={}
        for i,v in h.items():
            for k in range(a+1):g[i+k*e]=g.get(i+k*e,0)+v
        h=g
    ordered=sum(v for i,v in h.items() if i<d and n-i<d)
    square=int(n<2*d and all(a%2==0 for _,a in degs))
    assert ordered>=square and (ordered-square)%2==0
    return (ordered-square)//2

def witness(m,p,a,s=3):
    assert (m+s)%2==0 and 0<a<1<<m and deg(p)==m and irr(p)
    d=(m+s)//2
    counts=[unordered_pairs(a^mul(p,g),d) for g in range(1<<(s-1))]
    assert sum(counts)==1,(m,s,counts)
    # For modest d, independently check the literal W slopes by all field pairs
    # using the graph collision criterion (inverse via exponentiation is not used).
    if d<=9:
        literal=sum(qr(mul(u,v),p)[1]==a for u in range(1,1<<d) for v in range(u+1,1<<d))
        assert literal==1
    return counts

def p2(i):return Fraction(1<<i) if i>=0 else Fraction(1,1<<-i)

def relative_error(k,m,s):
    d=(m+s)//2
    z=p2(2*k-d)+k*(k+1)*p2(-m)
    for e in range(k):
        for f in range(k-e+1):
            g=k-e-f;t=2*e+f
            c=comb(k,e)*comb(k-e,f)
            if f:
                z+=c*p2(t*(f+g)+2*f-f*d-s*g)
            elif e:
                z+=c*(2*e+2)*p2(4*e+2*e*g-m-s*g)
    return z

def threshold(m,s,K):
    L=p2(s-1);d=(m+s)//2
    assert K%2==0 and 2*K<=d and (m+s)%2==0 and s>=0
    low=sum((-1)**(j-1)*L**j/factorial(j-1) for j in range(1,K+1))
    err=sum(L**j/factorial(j-1)*relative_error(j,m,s) for j in range(1,K+1))
    assert low>err>0,(m,s,K,float(low),float(err))
    return low,err

if __name__=='__main__':
    low,err=threshold(205,3,14)
    assert low>Fraction(63,1000) and err<Fraction(59,1000)
    print('Exact threshold PASS: L14 > 63/1000, E14(205,3) < 59/1000.')
    rows=[line.split() for line in open(sys.argv[1]) if line.strip() and not line.startswith('#')]
    seen=[]
    for row in rows:
        m,p,a=int(row[0]),int(row[1],16),int(row[2],16)
        witness(m,p,a);seen.append(m)
    assert seen==list(range(7,205,2))
    print(f'PASS {len(seen)} exact odd-width witnesses; all 396 translate factorizations; literal pair cross-check for m<=15.')
