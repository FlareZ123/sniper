#!/usr/bin/env python3
"""Literal generator-image enumeration for short-height j=1 cyclotomic shears.

Uses only numpy.  Checks both types of extraspecial 2-groups of order 32,
and an extraspecial 3-group of exponent 9.  D8 is a negative control:
its transfer cutoff at j=1 fails for some acting characters.
"""
import itertools
import numpy as np

class Shear:
    def __init__(self,p,n):
        self.p,self.n=p,n
        q=p**n
        self.q=q
        assert p==2 or (p==3 and n%2==0)
        mod=q if p==2 else p**(n//2)
        self.mod=mod
        size=p*p*q
        self.size=size
        ids=np.arange(size,dtype=np.int32)
        self.t=ids//(p*q)
        self.c=(ids//q)%p
        self.m=ids%q
        def add(a,b):
            if p==2: return (a+b)%mod
            return (a%mod+b%mod)%mod+mod*((a//mod+b//mod)%mod)
        self.add=add
        def zeta(a):
            if p==2: return (-a)%mod
            return ((-(a//mod))%mod)+mod*((a%mod-a//mod)%mod)
        w=mod//p
        acted=[self.m]
        for _ in range(1,p):
            acted.append(add(zeta(acted[-1]),self.c*w))
        table=np.empty((size,size),dtype=np.int32)
        for a in range(size):
            table[a]=((self.t[a]+self.t)%p*p+(self.c[a]+self.c)%p)*q+add(self.m[a],acted[self.t[a]])
        self.mul=table
        inv=np.argmax(table==0,axis=1).astype(np.int32)
        pw=ids.copy()
        for _ in range(1,p): pw=table[pw,ids]
        self.pw=pw
        self.comm=table[table[table,inv[:,None]],inv[None,:]]

    def pairs(self,ta,tb,powa,powb):
        """[a,b]=z, z^p=1, [a,z]=[b,z]=1; powers a^p,b^p either 1 or z."""
        p=self.p
        aa,bb=np.meshgrid(np.flatnonzero(self.t==ta),np.flatnonzero(self.t==tb),indexing='ij')
        a,b=aa.ravel(),bb.ravel()
        z=self.comm[a,b]
        good=(self.pw[z]==0)&(self.comm[a,z]==0)&(self.comm[b,z]==0)
        good&=(self.pw[a]==(z if powa else 0))&(self.pw[b]==(z if powb else 0))
        return a[good],b[good],z[good]

    def extraspecial(self,f,powers):
        """Four-generator class-two presentation with common central z."""
        p=self.p
        a,b,z=self.pairs(*f[:2],*powers[:2])
        c,d,w=self.pairs(*f[2:],*powers[2:])
        counts=np.zeros(p**4,dtype=np.int64)
        for zz in np.intersect1d(z,w):
            i=np.flatnonzero(z==zz);j=np.flatnonzero(w==zz)
            cc,dd=c[j],d[j]
            cd=self.c[cc]*p+self.c[dd]
            for k in i:
                x,y=a[k],b[k]
                ok=(self.comm[x,cc]==0)&(self.comm[x,dd]==0)&(self.comm[y,cc]==0)&(self.comm[y,dd]==0)
                base=(self.c[x]*p+self.c[y])*p*p
                counts+=np.bincount(base+cd[ok],minlength=p**4)
        return counts

def test_extra(p,n,powers,fs):
    g=Shear(p,n)
    total=0
    for f in fs:
        got=g.extraspecial(f,powers)
        expected=np.full(p**4,p**((p-1)*4),dtype=np.int64) if not any(f) else np.zeros(p**4,dtype=np.int64)
        if any(f): expected[0]=p**(n+3)
        assert np.array_equal(got,expected),(p,n,powers,f,got,expected)
        total+=int(got.sum())
    print('PASS extraspecial',p,n,powers,'fibers',len(fs)*p**4,'maps',total)

if __name__=='__main__':
    all2=list(itertools.product(range(2),repeat=4))
    for n in (2,3,4):
        for powers in ((0,0,0,0),(1,1,0,0)):
            test_extra(2,n,powers,all2)
    fs3=[(0,0,0,0),(1,0,0,0),(0,1,0,0),(1,1,1,1),(2,0,1,2)]
    test_extra(3,4,(1,0,0,0),fs3)
    g=Shear(2,3)
    bad=[]
    for f in itertools.product(range(2),repeat=2):
        if not any(f): continue
        a,b,z=g.pairs(*f,1,0) # D8: r^2=z, s^2=1
        count=int(np.sum((g.c[a]!=0)|(g.c[b]!=0)))
        if count: bad.append((f,count))
    assert bad
    print('PASS D8 negative control: active maps with nonzero short residue',bad)
