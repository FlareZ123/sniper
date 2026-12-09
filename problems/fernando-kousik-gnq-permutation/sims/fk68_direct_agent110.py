#!/usr/bin/env python3
"""Independent exact definition check for Fernando--Kousik Q6.8.
Uses polynomial quotient R=F[Z]/(Z^4+Z+x), not digit products.
No external libraries. Moduli tested by trial division by every monic
binary polynomial of degree at most half the extension degree.
"""
def deg(p):
    return p.bit_length()-1
def mod(a,b):
    while a and deg(a)>=deg(b):
        a ^= b << (deg(a)-deg(b))
    return a
def irreducible(p):
    return all(mod(p,b) for d in range(1,deg(p)//2+1)
               for b in range(1<<d,1<<(d+1)))

class Field:
    def __init__(self,p):
        assert irreducible(p)
        self.p=p;self.N=deg(p);self.size=1<<self.N
        self.F4=tuple(a for a in range(self.size) if self.pow(a,4)==a)
        assert len(self.F4)==4
    def mul(self,a,b):
        r=0
        while b:
            if b&1:r^=a
            a<<=1;b>>=1
        return mod(r,self.p)
    def pow(self,a,n):
        r=1
        while n:
            if n&1:r=self.mul(r,a)
            n>>=1;a=self.mul(a,a)
        return r
    def fr(self,a,k):
        return self.pow(a,1<<(k%self.N))
    def trace(self,a):
        r=0
        for i in range(self.N//2):r^=self.fr(a,2*i)
        return r
    def direct(self,x,n):
        def mul(a,b):
            c=[0]*7
            for i,u in enumerate(a):
                for j,v in enumerate(b):c[i+j]^=self.mul(u,v)
            for i in range(6,3,-1):
                c[i-3]^=c[i]
                c[i-4]^=self.mul(x,c[i])
            return tuple(c[:4])
        def power(a,n):
            r=(1,0,0,0)
            while n:
                if n&1:r=mul(r,a)
                n>>=1;a=mul(a,a)
            return r
        r=[0]*4
        for a in self.F4:
            for i,v in enumerate(power((a,1,0,0),n)):r[i]^=v
        assert r[1:]==[0]*3
        return r[0]
    def reduced(self,x,r=3):
        b=x^self.fr(x,2)
        return self.fr(x,r+2)^self.mul(self.fr(self.trace(x),1),1^self.mul(b,self.fr(b,r)))

def main():
    for e,p,pairs in [(4,283,None),(6,4105,(161,266,2183)),(8,65579,(466,532,35987))]:
        f=Field(p);n=1+2*4+4**2+2*4**3+2*4**(e+1)
        if pairs is None:
            out=[f.direct(x,n) for x in range(f.size)]
            assert all(y==f.reduced(x) for x,y in enumerate(out))
            assert len(set(out))==f.size
            print('e4 all 256 original-definition inputs PASS')
            for r in (1,3,5,7):
                assert len({f.reduced(x,r) for x in range(f.size)})==f.size
            print('e4 all four odd residues PASS')
        else:
            x,y,z=pairs
            assert x!=y and f.direct(x,n)==f.direct(y,n)==z==f.reduced(x)==f.reduced(y)
            print('e%d original-definition collision PASS'%e)
    for r in (1,3):
        f=Field(19)
        assert len({f.reduced(x,r) for x in range(f.size)})==f.size
    print('e2 all odd residues PASS')
if __name__=='__main__':main()
