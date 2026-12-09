#!/usr/bin/env python3
"""Exact off-axis histograms for two quadratic cyclotomic pieces.

No third-party packages. Independent direct graph-line census versus
one-character-sum formula, including non-prime finite fields.
"""
from collections import Counter
from itertools import product
from math import isqrt


def prime(p):
    return p >= 2 and all(p%d for d in range(2,isqrt(p)+1))


def digits(a,p,n):
    v=[]
    for _ in range(n):
        a,r=divmod(a,p); v.append(r)
    return v


def encode(v,p):
    return sum(a*p**i for i,a in enumerate(v))


def divisible(f,g,p):
    v=list(f); k=len(g)-1
    for j in range(len(f)-1,k-1,-1):
        a=v[j]
        if a:
            for i in range(k+1):
                v[j-k+i]=(v[j-k+i]-a*g[i])%p
    return not any(v[:k])


def irreducible(p,n):
    if n==1: return (0,1)
    for coeff in product(range(p),repeat=n):
        if not coeff[0]: continue
        f=coeff+(1,)
        if all(not divisible(f,g+(1,),p)
               for k in range(1,n//2+1)
               for g in product(range(p),repeat=k)):
            return f
    raise AssertionError((p,n))


class Field:
    def __init__(self,p,n=1):
        self.p=p; self.n=n; self.q=q=p**n
        self.mod=mod=irreducible(p,n)
        if n==1:
            self.add=[[ (x+y)%p for y in range(q)] for x in range(q)]
            self.mul=[[ x*y%p for y in range(q)] for x in range(q)]
        else:
            D=[digits(x,p,n) for x in range(q)]
            self.add=[[encode([(a+b)%p for a,b in zip(u,v)],p) for v in D] for u in D]
            def mul(u,v):
                w=[0]*(2*n-1)
                for i,a in enumerate(u):
                    for j,b in enumerate(v): w[i+j]=(w[i+j]+a*b)%p
                for j in range(2*n-2,n-1,-1):
                    a=w[j]
                    for i in range(n): w[j-n+i]=(w[j-n+i]-a*mod[i])%p
                return encode(w[:n],p)
            self.mul=[[mul(u,v) for v in D] for u in D]
        self.neg=[next(y for y in range(q) if self.add[x][y]==0) for x in range(q)]
        self.inv=[0]+[next(y for y in range(1,q) if self.mul[x][y]==1) for x in range(1,q)]
        self.ch=[0]+[-1]*(q-1)
        for x in range(1,q): self.ch[self.mul[x][x]]=1
        self.fourth={self.mul[self.mul[x][x]][self.mul[x][x]] for x in range(1,q)}
        self.sub=[[self.add[x][self.neg[y]] for y in range(q)] for x in range(q)]

    def census(self,c):
        q=self.q; M=self.mul; sub=self.sub; ch=self.ch
        f=[0]+[M[x][x] if ch[x]==1 else M[c][M[x][x]] for x in range(1,q)]
        h=Counter()
        for a in range(1,q):
            fibers=[0]*q
            for x in range(1,q): fibers[sub[f[x]][M[a][x]]]+=1
            h.update(fibers[1:])
        return tuple(h[i] for i in range(5))

    def formula(self,c):
        q=self.q; M=self.mul; add=self.add; sub=self.sub; ch=self.ch
        e=(q-1)//2; eps=ch[self.neg[1]]; delta=ch[c]
        ci=self.inv[c]
        def A(d):
            return sum(ch[r]==-1 and add[sub[M[d][M[r][r]]][add[r][r]]][1]==0
                       for r in range(1,q))
        def C(d):
            return sum(ch[M[M[r][sub[1][r]]][sub[1][M[d][r]]]] for r in range(q))
        a=A(c); ai=A(ci); s=C(c)
        assert C(ci)==delta*s
        assert s*s<=4*q
        k=(q-1+2*delta+s)//4
        raw=sum(ch[r]==-1 and ch[M[sub[1][r]][sub[1][M[c][r]]]]==-1 for r in range(q))
        assert (q-1+2*delta+s)%4==0 and raw==k
        b=sum(eps==1 and ch[r]==-1 and M[c][M[r][r]]==1 for r in range(1,q))
        if delta==1:
            assert (e*(k-a-ai-b))%4==0 and (e*(a+ai))%2==0
            h4=e*(k-a-ai-b)//4; h3=e*(a+ai)//2
        else:
            assert b==0 and (e*(q-3-2*(a+ai)))%4==0
            assert a+ai == (1 if eps==1 else 1+ch[sub[1][c]])
            h4=0; h3=e*(q-3-2*(a+ai))//4
        d=2 if eps==1 else 1
        Ih=(delta==1 and c not in self.fourth) if eps==1 else delta==1
        Iv=delta==-1
        m0=(q-1)**2; m1=(q-1)*(q-2)
        m2=e*(q-1-d-d*Ih-Iv)
        h2=m2-3*h3-6*h4; h1=m1-2*h2-3*h3-4*h4
        h0=m0-h1-h2-h3-h4
        h=(h0,h1,h2,h3,h4)
        assert min(h)>=0
        return h,(s,a,ai,b)


def main():
    count=0; exceptions=[]; mono=[]
    for p in range(3,102,2):
        if not prime(p): continue
        n=1
        while p**n<=101:
            F=Field(p,n); q=F.q
            for c in range(2,q):
                predicted,params=F.formula(c); direct=F.census(c)
                assert predicted==direct,(p,n,F.mod,c,predicted,direct,params)
                count+=1
                if F.ch[c]==1 and predicted[4]==0: exceptions.append((p,n,F.mod,c,predicted,params))
                if c==F.neg[1]: mono.append((q,predicted,params))
            n+=1
    print('PASS',count,'exact full off-axis histograms')
    print('square-leading-ratio exceptions (all q<=101):')
    for x in exceptions: print(x)
    print('monomial small fields:')
    for x in sorted(mono):
        if x[0]<=37: print(x)

if __name__=='__main__': main()
