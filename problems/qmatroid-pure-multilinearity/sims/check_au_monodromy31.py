#!/usr/bin/env python3
"""Independent exact verifier for binary rank-two AU witnesses (A31).
Usage: python3 check.py witnesses.txt
All numbers following the decimal degree are low-first binary-polynomial hex.
Requires only Python standard library. No RNG, no floating point, no search.
"""
import sys
from math import isqrt
from pathlib import Path

def mod(a,b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b:
        a,b=b,mod(a,b)
    return a

class Field:
    def __init__(self,r,p):
        self.r,self.p=r,p
        self.mask=(1<<r)-1
    def mul(self,a,b):
        z=0
        while b:
            bit=b&-b
            z ^= a << (bit.bit_length()-1)
            b ^= bit
        return mod(z,self.p)
    def sq(self,a):
        z=0
        while a:
            bit=a&-a
            z ^= 1 << (2*(bit.bit_length()-1))
            a ^= bit
        return mod(z,self.p)
    def inv(self,a):
        assert a
        b,x,y=self.p,1,0
        while a!=1:
            assert a
            d=a.bit_length()-b.bit_length()
            if d<0:
                a,b,x,y=b,a,y,x
                d=-d
            a ^= b<<d
            x ^= y<<d
        x=mod(x,self.p)
        return x
    def trace(self,a):
        z=0
        for _ in range(self.r):
            z ^= a
            a=self.sq(a)
        assert z in (0,1)
        return z
    def check_irred(self):
        # Rabin criterion: every proper irreducible divisor has degree
        # dividing r/d for some prime divisor d of r if X^(2^r)-X vanishes.
        assert self.p.bit_length()==self.r+1 and self.p&1
        divisors=[d for d in range(2,self.r+1) if self.r%d==0 and
                  all(d%e for e in range(2,isqrt(d)+1))]
        x=2
        for i in range(1,self.r+1):
            x=self.sq(x)
            if i in [self.r//d for d in divisors]:
                assert gcd(x^2,self.p)==1
        assert x==2
    def trim(self,p):
        while p and not p[-1]: p.pop()
        return p
    def rem(self,a,b):
        a=a[:]; self.trim(a)
        inv=self.inv(b[-1]); assert self.mul(inv,b[-1])==1
        while len(a)>=len(b):
            d=len(a)-len(b); c=self.mul(a[-1],inv)
            for i,bi in enumerate(b): a[d+i]^=self.mul(c,bi)
            self.trim(a)
        return a
    def rootfree(self,p):
        # X^(2^r)-X splits into all distinct linear factors over this field.
        x=[0,1]
        for _ in range(self.r):
            y=[0]*(2*len(x)-1)
            for i,xi in enumerate(x): y[2*i]=self.sq(xi)
            x=self.rem(y,p)
            if not x: break
        x += [0]*max(0,2-len(x)); x[1]^=1; self.trim(x)
        a,b=p[:],x
        while b: a,b=b,self.rem(a,b)
        return len(a)==1

def check_row(r,p,u,h0,a,c):
    f=Field(r,p); f.check_irred()
    assert all(0<=x<=f.mask for x in [u,h0,a,c])
    H=[0,1,h0,1^h0]
    assert len(set(H))==4 and a not in H and f.trace(u)==1
    for h in H:
        invy=f.mul(u,f.inv(a^h)); assert f.mul(invy,a^h)==u
        assert f.trace(f.mul(c,f.sq(invy))^invy)==1
        for k in H[1:]:
            if h>(h^k): continue # P(h+k,k)=P(h,k).
            A=a^h; k2=f.sq(k)
            # Unnormalized P = u^2 Y^5 + ku Y^4 + (A^2+kA)Y^3
            #                      + k^2 Y^2 + ck^2 Y + k^3.
            poly=[f.mul(k,k2),f.mul(c,k2),k2,f.sq(A)^f.mul(k,A),f.mul(k,u),f.sq(u)]
            assert f.rootfree(poly),(r,h,k)
    return 6

def main(path):
    rows=[]
    for line in Path(path).read_text().splitlines():
        s=line.split('#')[0].split()
        if s: rows.append((int(s[0]),*[int(t,16) for t in s[1:]]))
    assert [r[0] for r in rows]==list(range(13,104))
    tests=sum(check_row(*row) for row in rows)
    print(f'PASS {len(rows)} exact degrees, {tests} distinct quintic root exclusions, {4*len(rows)} trace conditions, and {len(rows)} irreducible base moduli')
if __name__=='__main__': main(sys.argv[1])
