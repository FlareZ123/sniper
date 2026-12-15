#!/usr/bin/env python3
"""Exact trace-polynomial and unbounded recurrence certificate; stdin is C++ CSV."""
import csv
import sys
from itertools import product

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def polynomial(rows,key,g):
    c=[1]; r=[2*g]+[int(x[key]) for x in rows[:g]]
    for k in range(1,g+1):
        v=-sum(c[k-i]*r[i] for i in range(1,k+1))
        assert v%k==0
        c.append(v//k)
    c += [2**(g-i)*c[i] for i in range(g-1,-1,-1)]
    for n in range(g+1,2*g+1):
        r.append(-sum(c[i]*r[n-i] for i in range(1,n))-n*c[n])
    for n in range(2*g+1,129): r.append(-sum(c[i]*r[n-i] for i in range(1,2*g+1)))
    assert r[1:22]==[int(x[key]) for x in rows]
    return c,r

def factorization(factors):
    c=[1]
    for p,e in factors:
        for _ in range(e): c=mul(c,p)
    return c

def certify(c,r,mod,start,pattern):
    # Newton's identities establish r[0:degree+1], then the homogeneous
    # recurrence applies. The periodic pattern satisfies every residue case.
    degree=len(c)-1
    assert all(r[n]%mod==pattern[n%len(pattern)] for n in range(start,degree+1))
    assert all((sum(v*pattern[(n-i)%len(pattern)] for i,v in enumerate(c)))%mod==0
               for n in range(len(pattern)))
    effective=max(i for i,v in enumerate(c) if v%mod)
    assert degree+1-effective>=start
    # Induction is now valid for every n>degree, not only the checked prefix.
    assert all(r[n]%mod==pattern[n%len(pattern)] for n in range(start,len(r)))

def prime_factors(t):
    f=[]; p=2
    while p*p<=t:
        a=0
        while t%p==0:t//=p;a+=1
        if a:f.append((p,a))
        p+=1
    if t>1:f.append((t,1))
    return f

def mobius(t):
    f=prime_factors(t)
    return 0 if any(a>1 for p,a in f) else (-1)**len(f)

def expected(t):
    f=prime_factors(t);s=int(all(a==1 for p,a in f))
    a=int(len(f)==1 and f[0][0]%4==3)
    b=int(len(f)==1 and f[0][0]%8 in (3,5));c=s^b
    return [c,c,c,c^s,c^a^s,c^a,c^a^s,c^a^s]

def main():
    rows=list(csv.DictReader(sys.stdin));assert len(rows)==21
    assert [int(r['n']) for r in rows]==list(range(1,22))
    assert all(int(r['ordinary_j'])==2**int(r['n'])-1 for r in rows)
    P15,R15=polynomial(rows,'trace15',1)
    P33,R33=polynomial(rows,'trace33',3)
    P55,R55=polynomial(rows,'trace55',5)
    P165,R165=polynomial(rows,'trace165',21)
    A=[1,-1,2]; S=[1,2,2]; D=[1,1,2]; B=[1,-2,3,-4,4]
    assert P15==D
    assert P33==factorization([(A,1),(S,2)])
    assert P55==factorization([(A,1),(S,2),(B,1)])
    assert P165==factorization([(A,4),(D,2),(S,4),([1,0,1,0,4],1),(B,2),
                                 ([1,2,3,4,4],1),([1,1,1,3,2,4,8],1)])
    certify(P55,R55,8,3,[3,1,7,5])
    certify(P165,R165,16,4,[1,1,1,9,1,9,1,1])
    # Independently validate the exact rank-zero tensor by direct discriminant counts.
    U={int(r['n']):int(r['rankzero_mask']) for r in rows if int(r['n'])%2}
    for t in range(3,22,2):
        mask=0
        for d in range(1,t+1,2):
            if t%d==0 and mobius(t//d):mask^=U[d]
        got=[(mask>>i)&1 for i in range(8)]
        assert got==expected(t),(t,got,expected(t))
    # Check all Boolean input triples against the literal pair marginals.
    for s,a,b in product(range(2),repeat=3):
        c=s^b;x=[c,c,c,c^s,c^a^s,c^a,c^a^s,c^a^s]
        assert all(x[4*i+2*j]^x[4*i+2*j+1]==s*(i^j) for i,j in product(range(2),repeat=2))
        assert all(x[4*i+k]^x[4*i+2+k]==s*k for i,k in product(range(2),repeat=2))
        assert all(x[2*j+k]^x[4+2*j+k]==a^(s*(1-k)) for j,k in product(range(2),repeat=2))
    print('PASS: 21 exact point-count rows, four reciprocal Frobenius polynomials,')
    print('12 recurrence residue checks plus seed coverage, ten actual exact-order tensors, eight Boolean marginal cases.')
    print('P55 coefficients:',P55)
    print('P165 coefficients:',P165)

if __name__=='__main__':main()
