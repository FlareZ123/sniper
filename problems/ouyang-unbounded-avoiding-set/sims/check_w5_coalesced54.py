#!/usr/bin/env python3
"""Exact standard-library replay of the two coalesced W5 anchor-hole duals.

No LP solver, floating point, finite-group census or numerical residual is used.
The compressed payload consists only of signed integer row multipliers and
explicit row descriptions. All rows and the equivalences/zeros are rebuilt.
"""
import base64
import collections
import itertools
import json
import zlib
from fractions import Fraction

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def neg(a):
    return tuple(-x for x in a)

K=12
ZERO=(0,0,0)
FLIP=(0,1,3,2,5,4,7,6,9,8,11,10)
SWAP=(0,1,2,3,4,5,8,9,6,7,10,11)
A={1,2,4,6,8,10}
D={1,3,5,7,9,11}
L=(4,6,8,10)
R=(5,7,9,11)

class Model:
    def __init__(self,mode,radius):
        assert mode in ('C3','C4') and radius==3
        self.t=[(1,0,0),(0,1,0),(0,0,1),
                (2,-2,-2) if mode=='C3' else (1,-2,-2)]
        self.W={ZERO}
        for _ in range(radius):
            self.W |= {add(w,d) for w in self.W for t in self.t
                       for d in (t,neg(t))}
        self.ws=sorted(w for w in self.W if w<ZERO)
        self.wi={w:i for i,w in enumerate(self.ws)}
        self.n=K+len(self.ws)*K*K
        # The extra element is the zero class.
        self.z=self.n
        self.parent=list(range(self.n+1))
        # Translation reversal is built into pair-index P. Reflection swaps
        # L/R and reverses the order of the two sites.
        for a in range(K):
            self.union(a,FLIP[a])
            self.union(a,SWAP[a])
        for w in self.ws:
            v=(w[0],w[2],w[1])
            for a,b in itertools.product(range(K),repeat=2):
                k=self.P(a,b,w)
                self.union(k,self.P(FLIP[b],FLIP[a],w))
                self.union(k,self.P(SWAP[a],SWAP[b],v))
                if not self.legal(a,b,w):
                    self.union(k,self.z)
        # Exact deterministic partners: L_i(x) iff R_i(x-t_i).
        for i,t in enumerate(self.t):
            l,r=L[i],R[i]
            self.union(l,r)
            for w in sorted(self.W):
                v=add(w,t)
                if v not in self.W:continue
                for a in range(K):
                    self.union(self.P(l,a,w),self.P(r,a,v))
    def P(self,a,b,w):
        w=tuple(w)
        assert 0<=a<K and 0<=b<K and w in self.W
        if w==ZERO:return a if a==b else self.z
        if w>ZERO:w=neg(w);a,b=b,a
        return K+self.wi[w]*K*K+a*K+b
    def legal(self,a,b,w):
        if w in self.t:
            i=self.t.index(w)
            l,r=L[i],R[i]
            # Every occupied t_i-edge is precisely its two matched states,
            # and each matched state forces its partner at that displacement.
            return ((a==r)==(b==l) and
                    (a in D and b in A)==(a==r and b==l))
        if neg(w) in self.t:return self.legal(b,a,neg(w))
        return True
    def root(self,k):
        while self.parent[k]!=k:
            self.parent[k]=self.parent[self.parent[k]]
            k=self.parent[k]
        return k
    def union(self,a,b):
        self.parent[self.root(a)]=self.root(b)
    def iszero(self,k):
        return self.root(k)==self.root(self.z)
    def beta(self,X,w):
        return [(a,1) for a in X]+[(self.P(a,b,w),-1)
                                    for a in X for b in X]
    def row(self,desc,is_eq):
        typ,*args=desc
        if typ=='surplus':
            assert is_eq and not args
            return [(1,1),(0,-1)],1
        if typ in ('row','col'):
            assert is_eq
            w,a=args
            return ([(self.P(a,b,w) if typ=='row' else self.P(b,a,w),1)
                     for b in range(K)]+[(a,-1)],0)
        if typ=='hall':
            assert not is_eq
            w,v,a,bm,cm=args
            w,v=tuple(w),tuple(v)
            u=add(v,w)
            assert all(x in self.W for x in (w,v,u))
            assert 0<=a<K and 0<bm<(1<<K) and 0<=cm<(1<<K)
            B=[b for b in range(K) if (bm>>b)&1]
            C=[c for c in range(K) if (cm>>c)&1]
            # If x+v has a state in B, x+v+w must have a state
            # in C: every forbidden B-to-complement(C) pair is zero.
            assert all(self.iszero(self.P(b,c,w))
                       for b in B for c in range(K) if c not in C)
            return ([(self.P(a,b,v),1) for b in B]+
                    [(self.P(a,c,u),-1) for c in C],0)
        if typ=='beta':
            assert not is_eq
            X,a,b=args
            a,b=tuple(a),tuple(b)
            assert len(X)==len(set(X)) and all(0<=s<K for s in X)
            return (self.beta(X,add(a,b))+
                    [(i,-v) for w in (a,b) for i,v in self.beta(X,w)],0)
        raise AssertionError(('unknown row',desc))

def verify(cert):
    M=Model(cert['mode'],cert['radius'])
    scale=cert['scale']
    assert isinstance(scale,int) and scale>0
    coeff=collections.Counter()
    rhs=0
    for is_eq,key in ((True,'eq'),(False,'ub')):
        for weight,desc in cert[key]:
            assert isinstance(weight,int) and (is_eq or weight<=0)
            row,b=M.row(desc,is_eq)
            rhs+=weight*b
            for i,v in row:
                if not M.iszero(i):
                    coeff[M.root(i)]+=weight*v
    # Weighted combination gives coeff . nonnegative_counts >= rhs*delta.
    # Subtract from scale*h and check a nonnegative coefficient vector.
    residual=collections.Counter({k:-v for k,v in coeff.items()})
    assert not M.iszero(0)
    residual[M.root(0)]+=scale
    assert all(v>=0 for v in residual.values())
    assert rhs==cert['rhs'] and 2*rhs>scale
    print(cert['mode'], 'states',K,'shifts',len(M.W),
          'dual rows',len(cert['eq']),len(cert['ub']),
          'h/delta >=',Fraction(rhs,scale),
          'nonnegative residual classes',sum(v>0 for v in residual.values()))
    return Fraction(rhs,scale)

PACKED = 'eNqVWcmOJCkM/Zc8R0leWPs6n1HKQ/Ui9Ug16pleNIdR//sQQJCATWSm1FJHYWOMsf0e5Ot/l7++ff5y+XD5gy/b5fvb5z9//bh84O3y49PbexqPafBrGnHb5cs/lw+vr257vfz49f3v96R3vW6vL5QGvn/795I/ccPrZvbxaZjkMG4vWd1lM6YXwAbX9C+Ny2HUh2mhDZp1rNZJDGNT//TtvRunea+HPkgBNvt5vBnC9QTqJ4zjIY9jG4ctR05OyIISt+t2+fVxP6087+vb+3s5B9oNpl1XC3Zjkw6HnW2mqu5hq7ntkxrc090X2M9/rdt84C19vnCKB953gjao/t43fNM9NZs00kc2j5vFOw7A3SBMwSW5MbPYGJzuq6nicWiPOIHNiXMf8Djh3XDY9dzGgeNJIPIJ24d8KAfhRheCurf8/0M5hsUDnnTN+tTsA6qtWzzmAmou0MLuCyqGT5ygZ+w+kzn4TPr29XP9vd1wwqg4gUAcoIJFhED+AIzyxwQaCMGbHiGgAccLBe908EjTwPci6kRsLYwybt3WGwy9jNOkQ8bkB5npZD6wmwALmpvWepZCV4UOdUBjMpZ1UNNFNASsQ6UGegQsF8t+pOMmu8JEtiGyjouMhnCBjc4EIaGymJeSEivrXVhBp+EJVelYKcVDSCoaOmVOxUNAtCs0Di4KUVmLfJQYXkNv0MppdWM2GCHKoUcD0mD1MUawK2KQvJccoPiInonHeVSdJAPRi2mmZpXOKebkxj6KzrjJHh9RRAxjClCjL7qoJreXEuorsG3rJorWezEp7woZkYSoRB49TEu1TuBiGPbMXZMwPsSeTFHug3XPFJ2UOZncRXZknC6qHDOCkbISkQjavLI7S64FaxQtTIYTmVKDWdbotyIo7geaXWzND21K/gVfRWcVUTaJ3o4uYrc1DxiNRnXn8z5ExWQqeDnrKGsHQyRvMt1i6Hk1m7zFj19+viUVt/nrrbHtiJvD23Wxqhi2eL0V22G69FVrnaJIQpESoM5Lt5RMX7sPZWUP53pU9Cxzt/JOVfDaHcC4eCCavewI100RcwQ1m0Izgc2pKrRY+p6y4EB2JeUPNu9fZZAk2VDKrwyHunnJpYnohMsKrhUwI/GDhNoRgKrNu08zUUZgghOW6GZnEqDZJy57lT7NkWldxE+RqcxINX/cNIbdhrByP2nH2XvyOHgD9S5VU3uPpYVOvzKCx7k5hKAs0PLMTQuUJrk4WRSZMORNC2Zzf743Jlpt/OO3m9SY+vDcu8IysPUP341r917Ynnc6xKWFESpdm4JYkbnXxuOQqnp/OU1EQ40KNkScN1rJ9YNX8Ar4y5Sfek1FV9k7SoqZ6UjJrMqDZHVwQD3oJTJzeRR+LpO3eBKnsFccWxzSrD02AuWGKe7Pd2pvfiq607ONyF5Su2pfTFN0vNf3i8fL1dA6IgCeYcKUBtYusqYy/DMEOYhq35eSso+FbyUqHFRP6tPJmGD1/vbwswH4fDNS4l4Z8jTBmpPKhimKSIW7LYEbRXmopbp4JhpTWHvXcmYjT7FWk6dFAoDiO7MPi+aulOrYNQQUnPVHUddzR7Jo4aT5zq9RYz+d2ZR4ZFpgXg0LPQmpJAhKeb1QWx4oT2lofXz8haxS51XXcMKbcmvXsUOZUF+klm3PPAke/BR40KR9mjXiXdSonPl2ARyN15cJRb1W6qR/XPWWXEn0AjPgtpwwt2B0id0+86rJ3kFcNGGQTXhZJ+UFSCTmifI5mEmiyvNWIehZbFpbHY7WGtKJpIpNwbF+Unjwn8GX+ta0DLuIDNsF5BwPIvMEY1c/ypQa7Ls2eWZcNwRhOxqNTEL9pW2zCXgNRF7QVBz9HrXLK5FWrNmRsTyC9wv+wNqPI/UVUjKCPei887EbHb/+vv4P8uYhWA=='

if __name__=='__main__':
    certs=json.loads(zlib.decompress(base64.b64decode(PACKED)))
    assert [verify(c) for c in certs]==[Fraction(2,3),Fraction(90827,102380)]
    print("PASS: both coalesced light-anchor seeds are impossible")
