#!/usr/bin/env python3
"""Independent exact standard-library verification of the F4 inflation witnesses.
The degree is decimal; all five field parameters are hexadecimal integers.
No random search, hardware-specific arithmetic, or prior verifier is imported.
"""
from pathlib import Path
import sys

def bmod(a, b):
    assert b
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def bgcd(a,b):
    while b:a,b=b,bmod(a,b)
    return a

def rawmul(a,b):
    # Explicit base-16 polynomial multiplication (integer addition is XOR).
    a2=a<<1; a4=a<<2; a8=a<<3
    T=(0,a,a2,a^a2,a4,a^a4,a2^a4,a^a2^a4,a8,a^a8,a2^a8,a^a2^a8,a4^a8,a^a4^a8,a2^a4^a8,a^a2^a4^a8)
    p=0; shift=0
    while b:
        p ^= T[b&15]<<shift
        b>>=4;shift+=4
    return p

SQUARE=tuple(sum(((a>>j)&1)<<(2*j) for j in range(8)) for a in range(256))
class Field:
    def __init__(self,r,p):
        self.r=r;self.p=p;self.mask=(1<<r)-1
        self.low=p^(1<<r)
        # Fast exact polynomial remainder via x^r = low; terminates because deg(low)<r.
        assert p.bit_length()==r+1 and p&1
    def red(self,p):
        while p>>self.r:
            p=(p&self.mask)^rawmul(self.low,p>>self.r)
        return p
    def mul(self,a,b):return self.red(rawmul(a,b))
    def sq(self,a):
        p=0; shift=0
        while a:
            p |= SQUARE[a&255]<<shift
            a>>=8;shift+=16
        return self.red(p)
    def inv(self,a):
        assert a
        # Extended Euclid in F2[x].
        u,v=a,self.p;s,t=1,0
        while u!=1:
            assert u
            j=u.bit_length()-v.bit_length()
            if j<0:u,v,s,t=v,u,t,s;j=-j
            u^=v<<j;s^=t<<j
        return self.red(s)
    def trace(self,a):
        t=0
        for _ in range(self.r):t^=a;a=self.sq(a)
        assert t in (0,1)
        return t
    def irreducible(self):
        x=2;y=x
        for j in range(1,self.r+1):
            y=self.sq(y)
            if j<=self.r//2 and bgcd(y^x,self.p)!=1:return False
        return y==x
    @staticmethod
    def trim(p):
        while p and p[-1]==0:p.pop()
        return p
    def prem(self,a,b):
        a=self.trim(list(a));b=self.trim(list(b));assert b
        leadinv=self.inv(b[-1])
        while len(a)>=len(b):
            z=self.mul(a[-1],leadinv);j=len(a)-len(b)
            for i,v in enumerate(b):a[i+j]^=self.mul(z,v)
            self.trim(a)
        return a
    def gcd(self,a,b):
        while b:a,b=b,self.prem(a,b)
        return self.trim(a)
    def rootfree(self,p):
        # Compute x^(2^r) mod p by literal squaring and long division.
        z=[0,1]
        for _ in range(self.r):
            zz=[0]*(2*len(z)-1) if z else []
            for i,v in enumerate(z):zz[2*i]=self.sq(v)
            z=self.prem(zz,p)
        z += [0]*max(0,2-len(z));z[1]^=1
        return len(self.gcd(p,self.trim(z)))==1
    def pmul(self,a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b):c[i+j]^=self.mul(u,v)
        return self.trim(c)

def check(row):
    r,p,w,u,a,c=row; F=Field(r,p); M=F.mul; S=F.sq
    assert r%2==0 and F.irreducible(), (r,'modulus')
    assert all(0<=x<1<<r for x in (w,u,a,c))
    assert w not in (0,1) and S(w)^w^1==0, (r,'omega')
    H=(0,1,w,w^1)
    assert a not in H and F.trace(u)==1
    for h in H:
        z=M(u,F.inv(a^h)); assert F.trace(z)==0 and F.trace(M(c,S(z)))==1, (r,'trace',h)
    # Build directly from equations, not the search's normalized coefficients.
    for ki,k in enumerate(H):
        if not k:continue
        k2=S(k);k3=M(k2,k)
        for hi,h in enumerate(H):
            if hi>(hi^ki):continue
            D=a^h
            P=[k3,M(c,k2),k2,S(D)^M(k,D),M(k,u),S(u)]
            assert F.rootfree(P), (r,'quintic',hi,ki)
    for h in H:
        D=a^h;Z=[M(u,c),D,u]
        R=F.pmul(F.pmul(Z,Z),Z)
        assert len(R)==7
        R[0]^=c^D;R[1]^=c;R[2]^=1;R[3]^=1
        assert F.rootfree(R), (r,'sextic',h)
    return r

def read(path):
    rows=[]
    for line in Path(path).read_text().splitlines():
        if not line.strip() or line.lstrip().startswith('#'):continue
        a=line.split();assert len(a)==6
        rows.append((int(a[0]),*(int(x,16) for x in a[1:])))
    return rows

def main():
    rows=read(sys.argv[1]); lo=int(sys.argv[2]) if len(sys.argv)>2 else 10;hi=int(sys.argv[3]) if len(sys.argv)>3 else 180
    assert [r[0] for r in rows]==list(range(lo,hi+1,2)), 'missing or duplicated degree'
    from concurrent.futures import ProcessPoolExecutor
    with ProcessPoolExecutor(max_workers=4) as ex:
        for r in ex.map(check,rows):print('PASS',r,flush=True)
    print(f'PASS {len(rows)} exact degrees, {6*len(rows)} quintics, {4*len(rows)} sextics, {9*len(rows)} traces')
if __name__=='__main__':main()
