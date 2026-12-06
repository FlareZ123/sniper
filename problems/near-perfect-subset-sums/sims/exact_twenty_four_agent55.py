#!/usr/bin/env python3
"""Exact r=24 exclusions. Generic finite sieve and mixed witnesses by Agent70."""
from math import comb, prod
from exact_r27_40_agent70 import sieve, mixed_witness, scalar, vpbin, primes, order

R=24

def rem(a,b,q):
    a=a[:]; inv=pow(b[-1],-1,q)
    while a and len(a)>=len(b):
        c=a[-1]*inv%q; k=len(a)-len(b)
        for i,v in enumerate(b): a[k+i]=(a[k+i]-c*v)%q
        while a and a[-1]==0: a.pop()
    return a

def gcd_degree(a,b,q):
    a=[x%q for x in a]; b=[x%q for x in b]
    while a and a[-1]==0:a.pop()
    while b and b[-1]==0:b.pop()
    while b:a,b=b,rem(a,b,q)
    return len(a)-1

def repeated(m,p):
    c,j=divmod(m,p); n=p-1
    assert p in primes and p>R and vpbin(m,R,p)==1
    assert j==2 and c+j<p and 2*j*m<p*(p-j)
    assert scalar(m,R,p)==p-1
    assert 4*c<=R and 2*R!=p+j and p>comb(8,2)+2*8
    assert order(2,p)==n
    logs={pow(2,i,p):i for i in range(n)}
    u=[logs[R-k] for k in range(3)]
    assert u=={351:[29,184,22],540:[112,176,231]}[m]
    f=[0]*(max(u)+1)
    for i,b in enumerate([1,-2,1]):f[u[i]]+=b
    z=[-1]+[0]*(n-1)+[1]
    fac={q:vpbin(m,R,q) for q in primes if q<=m and vpbin(m,R,q)>0}
    assert prod(q**e for q,e in fac.items())==comb(m,R)
    degrees={q:gcd_degree(f,z,q) for q in fac if q!=p}
    assert all(d==(2 if m==351 and q==5 else 1) for q,d in degrees.items())
    bad=prod(q**fac[q] for q,d in degrees.items() if d!=1)
    assert bad=={351:25,540:1}[m]
    assert 2*c<=R and comb(n,2)>p*bad
    print('two-exception',m,p,c,u,'gcd degrees',degrees,'bad order',bad,'capacity',comb(n,2),p*bad)

def main():
    counts,rows=sieve(R)
    assert counts==[1654,468,83,83,49,29,11,8]
    assert rows==[(m,False) for m in [345,351,408,540,760,891,1083,1596]]
    expected={345:(31,23,'sparse',30,28),408:(79,17,'sparse',51,79),760:(149,19,'sparse',148,149),891:(109,11,'sparse',108,109),1083:(37,361,'sparse',36,37),1596:(53,133,'sparse',35,24)}
    for m,parity in rows:
        w=mixed_witness(m,R,parity)
        assert w==expected.get(m)
        print('mixed',m,w)
    repeated(351,349);repeated(540,269)
    print('PASS: all radius-24 sizes excluded (given cited analytic lemmas).')
if __name__=='__main__':main()
