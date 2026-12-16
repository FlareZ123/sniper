#!/usr/bin/env python3
"""Exact diagnostic for the Fourier formulas. Requires sympy for Phi_d only."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb, prod
import sympy as sp

class Ring:
    def __init__(self,d):
        self.d=d
        x=sp.Symbol('x')
        self.phi=tuple(map(int,reversed(sp.Poly(sp.cyclotomic_poly(d,x),x).all_coeffs())))
        self.n=len(self.phi)-1
        self.zero=(0,)*self.n
        self.one=(1,)+(0,)*(self.n-1)
        self.roots=[self.reduce([0]*i+[1]) for i in range(d)]
    def reduce(self,c):
        c=list(c)+[0]*max(0,self.n-len(c))
        for k in range(len(c)-1,self.n-1,-1):
            v=c[k]
            for i,a in enumerate(self.phi[:-1]):
                c[k-self.n+i]-=v*a
        return tuple(c[:self.n])
    def add(self,a,b):return tuple(x+y for x,y in zip(a,b))
    def scale(self,a,k):return tuple(x*k for x in a)
    def mul(self,a,b):
        c=[0]*(2*self.n-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):c[i+j]+=x*y
        return self.reduce(c)
    @lru_cache(None)
    def power(self,a,m):
        if m==0:return self.one
        v=self.power(a,m//2);v=self.mul(v,v)
        return self.mul(v,a) if m%2 else v
    def conj(self,a):
        z=self.zero
        for i,v in enumerate(a):z=self.add(z,self.scale(self.roots[-i%self.d],v))
        return z

def intervals(d,q):
    sizes={d//2,(d+1)//2}
    return {frozenset((i+k)%d for k in range(s)) for i in range(d) for s in sizes}

def palette_terms(h,d):
    R=Ring(d);q=h//d; terms=Counter(); largest=Counter(); full=intervals(d,q)
    opts=[(a,b,q-a-b,comb(q,a)*comb(q-a,b)) for a in range(q+1) for b in range(q-a+1)]
    for pat in product(opts,repeat=d):
        A=R.zero; B=R.zero; c=0; mult=1
        for i,(a,b,u,w) in enumerate(pat):
            A=R.add(A,R.scale(R.roots[i],a));B=R.add(B,R.scale(R.roots[-i%d],b));c+=u;mult*=w
        base=R.mul(A,B)
        terms[base,c]+=mult
        if all(a in (0,q) and b in (0,q) for a,b,_,_ in pat):
            s=frozenset(i for i,(a,b,_,_) in enumerate(pat) if a)
            t=frozenset(i for i,(a,b,_,_) in enumerate(pat) if b)
            if s in full and t in full:largest[base,c]+=mult
    # Independent formula for maximal pair spectrum (no floating point).
    v=R.zero
    for k in range(d//2):v=R.add(v,R.scale(R.roots[k],q))
    r2=R.mul(v,R.conj(v)); minus=R.scale(r2,-1)
    expected=Counter({(minus,0):d if d%2==0 else 2*d})
    if d%2:
        # exp(i*pi/d)=-zeta^((d+1)/2)
        for s in (1,-1):
            rot=R.scale(R.roots[(s*((d+1)//2))%d],-1)
            expected[R.mul(minus,rot),q]+=d
    assert largest==expected,(h,d,largest,expected)
    return R,terms,largest

def eval_terms(R,terms,m,crown):
    ans=R.zero
    for (a,c),w in terms.items():
        ks=range(min(c,m)+1) if crown else (0,)
        for k in ks:
            falling=prod(range(m-k+1,m+1))
            scalar=w*comb(c,k)*falling*(-1)**(c-k)
            ans=R.add(ans,R.scale(R.power(a,m-k),scalar))
    return ans

def direct(h,d,m,crown,R):
    # Count literal proper vertex weightings via all ordered color tuples.
    count=[0]*d
    for left in product(range(h),repeat=m):
        for right in product(range(h),repeat=m):
            if all(left[i]!=right[j] for i in range(m) for j in range(m) if not crown or i!=j):
                count[(sum(left)-sum(right))%d]+=1
    ans=R.zero
    for i,c in enumerate(count):ans=R.add(ans,R.scale(R.roots[i],c))
    return ans

def main():
    pairs=0;literal=0;evals=0
    for h in range(2,13):
        for d in range(2,h+1):
            if h%d:continue
            R,terms,largest=palette_terms(h,d);pairs+=1
            for m in range(1,5):
                for crown in (False,True):
                    a=eval_terms(R,terms,m,crown);evals+=1
                    if h**(2*m)<=300000:
                        assert a==direct(h,d,m,crown,R),(h,d,m,crown,a)
                        literal+=1
            R.power.cache_clear()
    print(f'PASS {pairs} exact maximal-pair spectra, {evals} formula evaluations, {literal} literal complete/crown comparisons')
    R,A,_=palette_terms(9,3);S,B,_=palette_terms(9,9)
    # Both resulting character sums are rational integers (Galois invariant).
    for m in (3,4,5,6,9,12,18,24,36,54,72,90,108,180):
        a=eval_terms(R,A,m,False);b=eval_terms(S,B,m,False)
        assert not any(a[1:]) and not any(b[1:])
        assert (a[0]==b[0])==(m in (3,4))
    print('PASS 14 C9 versus C3^2 exact complete-bipartite evaluations; equality only m=3,4 in tested list')

if __name__=='__main__':main()
