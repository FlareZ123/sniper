#!/usr/bin/env python3
"""Exact lex rank/unrank: all subsets of S_3, plus fixed subclasses of Av(231).

Arithmetic bounds: O(n^2) precomputation, O(n log n) query, O(n) stored integers
for the unweighted algorithm. Optional fixed nonnegative integer cell weights
for the pivot grammar: O(n^4) preprocessing, O(n^3) space, O(n log n) query.
Run this file for independent brute-force tests (stdlib only).
"""
from collections import defaultdict
from itertools import combinations, permutations
from math import comb, factorial

S3 = tuple(permutations(range(1,4)))
P123,P132,P213,P231,P312,P321 = S3

def std(word):
    z = {v:i+1 for i,v in enumerate(sorted(word))}
    return tuple(z[v] for v in word)

def complement(word, n):
    return tuple(n+1-v for v in word)

def comp_basis(B):
    return frozenset(complement(p,len(p)) for p in B)

class Pivot231:
    """Fixed B containing 231. Count states by a unique first-entry grammar.

    Weighted words are repeated according to their nonnegative cell product.
    rank returns the first offset of the word; unrank accepts any copy index.
    All coordinates i,j are zero-based, but words store actual one-based values.
    """
    def __init__(self,n,B,W=None):
        self.n=n; self.B=frozenset(B); self.W=W
        assert P231 in self.B and () not in self.B
        if W is not None:
            assert len(W)==n and all(len(row)==n and all(isinstance(v,int) and v>=0 for v in row) for row in W)
        self.P=frozenset(
            {()} | {std(tuple(p[i] for i in inds)) for p in self.B
                   for k in range(len(p)+1) for inds in combinations(range(len(p)),k)})
        self.empty=frozenset({()})
        self.trans_cache={}
        if W is None:
            self.A=[{self.empty:1}]
            for m in range(1,n+1):
                self.A.append(self._build(0,0,m))
        else:
            self.A={}
            for m in range(1,n+1):
                for i in range(n-m+1):
                    for j in range(n-m+1):
                        self.A[i,j,m]=self._build(i,j,m)

    def delta(self,a,b):
        key=(a,b)
        if key in self.trans_cache: return self.trans_cache[key]
        P=set()
        for p in a:
            for q in b:
                right=tuple(len(p)+1+x for x in q)
                for word in (p+right,(len(p)+1,)+p+right):
                    s=std(word)
                    if s in self.P: P.add(s)
        phi=frozenset(P)
        result=None if self.B & phi else phi
        self.trans_cache[key]=result
        return result

    def table(self,i,j,m):
        if m==0: return {self.empty:1}
        return self.A[m] if self.W is None else self.A[i,j,m]

    def cell(self,i,j): return 1 if self.W is None else self.W[i][j]

    def split(self,i,j,m,k):
        return (i+1,j,k),(i+1+k,j+k+1,m-1-k)

    def _build(self,i,j,m):
        out=defaultdict(int)
        for k in range(m):
            c=self.cell(i,j+k)
            if not c: continue
            L,R=self.split(i,j,m,k)
            for a,x in self.table(*L).items():
                for b,y in self.table(*R).items():
                    p=self.delta(a,b)
                    if p is not None: out[p]+=c*x*y
        return dict(out)

    def total(self): return sum(self.table(0,0,self.n).values())

    def branch(self,i,j,m,k,w):
        c=self.cell(i,j+k)
        L,R=self.split(i,j,m,k)
        lt,rt=self.table(*L),self.table(*R)
        wl={a:c*sum(y*w.get(self.delta(a,b),0) for b,y in rt.items()) for a in lt}
        count=sum(x*wl[a] for a,x in lt.items())
        return count,wl,L,R,rt,c

    def mass(self,i,j,m,w):
        return sum(x*w.get(a,0) for a,x in self.table(i,j,m).items())

    def unrank(self,q):
        if not 0<=q<self.total(): raise ValueError('invalid rank')
        word=[]
        def go(i,j,m,w,q):
            if m==0:
                assert 0<=q<w.get(self.empty,0)
                return self.empty,q,1
            lo,hi=0,m-1; total=self.mass(i,j,m,w)
            while lo<=hi:
                # Probe alternating endpoints; the selected pivot is reached
                # after at most twice its distance from the nearer endpoint.
                k=lo
                count,wl,L,R,rt,c=self.branch(i,j,m,k,w)
                if q<count: break
                q-=count; total-=count; lo+=1
                if lo>hi: raise AssertionError('unrank fell through')
                k=hi
                count,wl,L,R,rt,c=self.branch(i,j,m,k,w)
                if q>=total-count: q-=total-count; break
                total-=count; hi-=1
            else: raise AssertionError('unrank fell through')
            word.append(j+k+1)
            a,q,x=go(*L,wl,q)
            wr={b:c*x*w.get(self.delta(a,b),0) for b in rt}
            b,q,y=go(*R,wr,q)
            return self.delta(a,b),q,c*x*y
        _,_,_=go(0,0,self.n,{p:1 for p in self.table(0,0,self.n)},q)
        return tuple(word)

    def rank(self,word):
        if len(word)!=self.n or sorted(word)!=list(range(1,self.n+1)):
            raise ValueError('not a permutation')
        def go(i,j,m,w):
            if m==0:
                if not w.get(self.empty,0): raise ValueError('not in class/mask')
                return 0,self.empty,1
            k=word[i]-j-1
            if not 0<=k<m: raise ValueError('not in class/mask')
            count,wl,L,R,rt,c=self.branch(i,j,m,k,w)
            if k<=m-1-k:
                rank=sum(self.branch(i,j,m,h,w)[0] for h in range(k))
            else:
                rank=self.mass(i,j,m,w)-count-sum(self.branch(i,j,m,h,w)[0] for h in range(k+1,m))
            if not count: raise ValueError('not in class/mask')
            u,a,x=go(*L,wl)
            wr={b:c*x*w.get(self.delta(a,b),0) for b in rt}
            v,b,y=go(*R,wr)
            p=self.delta(a,b)
            if p is None: raise ValueError('not in class/mask')
            return rank+u+v,p,c*x*y
        return go(0,0,self.n,{p:1 for p in self.table(0,0,self.n)})[0]

class Remaining:
    """Fenwick order statistics on {1,...,n}, with deletions."""
    def __init__(self,n):
        self.n=n; self.bit=[0]+[i&-i for i in range(1,n+1)]
    def before(self,x):
        s=0; i=x-1
        while i: s+=self.bit[i]; i-=i&-i
        return s
    def select(self,k):
        i=0; step=1<<self.n.bit_length()
        while step:
            j=i+step
            if j<=self.n and self.bit[j]<=k: i=j; k-=self.bit[j]
            step//=2
        if i>=self.n: raise ValueError('bad order statistic')
        return i+1
    def pop(self,k):
        x=self.select(k); i=x
        while i<=self.n: self.bit[i]-=1; i+=i&-i
        return x

class Residual:
    """Single 132 or 321, dual ballot recurrences, amortized endpoint scans."""
    def __init__(self,n,mode): self.n=n; self.mode=mode
    def total(self): return comb(2*self.n,self.n)//(self.n+1)
    def options(self,L,H,T):
        # Descending lex for 132; ascending lex for 321. In both cases
        # the ballot index j starts at the largest feasible value and decreases.
        m=L+H; z=L if self.mode==P132 else H; M=m-1
        if z<m:
            j=z; c=T*(m-z)*(m+1)//((m+z)*(m-z+1))
        else:
            j=z-1; c=T*(m+1)//(2*(2*m-1))
        while j>=0:
            if self.mode==P132: yield j,j,M-j,c
            elif j==z: yield 0,L-1,H,c
            else: yield m-1-j,M-j,j,c
            if j==0: break
            c=c*j*(M-j+2)//((M+j)*(M-j+1)); j-=1
    def process(self,q=None,word=None):
        T=self.total()
        if q is not None and not 0<=q<T: raise ValueError('invalid rank')
        U=Remaining(self.n); out=[]; rank=0
        L,H=(self.n,0) if self.mode==P132 else (0,self.n)
        descending=self.mode==P132
        while L+H:
            wanted=None if word is None else U.before(word[len(out)])
            mass=T
            for j,l,h,c in self.options(L,H,T):
                offset=mass-c if descending else T-mass
                if word is None:
                    if descending and q<mass-c or not descending and q>=c:
                        if not descending: q-=c
                        mass-=c; continue
                    if descending: q-=offset
                else:
                    if j!=wanted: mass-=c; continue
                    rank+=offset
                x=U.pop(j)
                if word is not None and x!=word[len(out)]: raise ValueError('not in class')
                out.append(x); L,H=l,h; T=c; break
            else: raise ValueError('not in class')
        return tuple(out) if word is None else rank
    def rank(self,word): return self.process(word=word)
    def unrank(self,q): return self.process(q=q)

class IntervalGrowth:
    """Avoid 132,312 and optional monotone patterns."""
    def __init__(self,n,B): self.n=n; self.B=B
    def first(self):
        n=self.n
        c=1
        for a in range(1,n+1):
            l,h=a-1,n-a
            if not (P123 in self.B and h>1 or P321 in self.B and l>1):
                yield a,c
            c=c*h//(l+1)
    def total(self): return sum(c for a,c in self.first()) if self.n else 1
    def process(self,q=None,word=None):
        if q is not None and not 0<=q<self.total(): raise ValueError('invalid rank')
        if not self.n: return () if word is None else 0
        rank=0
        for a,c in self.first():
            if word is None:
                if q>=c: q-=c; continue
            else:
                if a<word[0]: rank+=c; continue
                if a!=word[0]: raise ValueError('not in class')
            break
        else: raise ValueError('not in class')
        lo=hi=a; out=[a]
        while len(out)<self.n:
            l,h=lo-1,self.n-hi
            down=c*l//(l+h)
            if word is None:
                take_down=q<down
                if not take_down: q-=down
            else:
                take_down=word[len(out)]==lo-1 and l>0
                if not take_down:
                    if h==0 or word[len(out)]!=hi+1: raise ValueError('not in class')
                    rank+=down
            if take_down: lo-=1; out.append(lo); c=down
            else: hi+=1; out.append(hi); c-=down
        return tuple(out) if word is None else rank
    def rank(self,w): return self.process(word=w)
    def unrank(self,q): return self.process(q=q)

class LargestTwo:
    """Avoid 123,132: every value is one of the largest two remaining."""
    def __init__(self,n): self.n=n
    def total(self): return 1<<max(self.n-1,0)
    def process(self,q=None,word=None):
        if q is not None and not 0<=q<self.total(): raise ValueError('invalid rank')
        U=list(range(1,self.n+1)); out=[]; rank=0
        while U:
            m=len(U)
            if m==1: j=0
            else:
                c=1<<(m-2)
                if word is None:
                    j=m-2 if q<c else m-1
                    if j==m-1: q-=c
                else:
                    if word[len(out)]==U[-2]: j=m-2
                    elif word[len(out)]==U[-1]: j=m-1; rank+=c
                    else: raise ValueError('not in class')
            out.append(U.pop(j))
        if word is not None and tuple(out)!=tuple(word): raise ValueError('not in class')
        return tuple(out) if word is None else rank
    def rank(self,w): return self.process(word=w)
    def unrank(self,q): return self.process(q=q)

class IncreasingThenOne:
    """Avoid 132,321: a..b,1, sorted complement, plus the identity."""
    def __init__(self,n): self.n=n
    def total(self): return 1+comb(self.n,2)
    def unrank(self,q):
        if not 0<=q<self.total(): raise ValueError('invalid rank')
        n=self.n
        if q==0: return tuple(range(1,n+1))
        q-=1
        for a in range(2,n+1):
            if q>=n-a+1: q-=n-a+1; continue
            b=a+q
            return tuple(range(a,b+1))+(1,)+tuple(range(2,a))+tuple(range(b+1,n+1))
        raise AssertionError
    def rank(self,w):
        if tuple(w)==tuple(range(1,self.n+1)): return 0
        a=w[0]; b=a+w.index(1)-1
        q=1+sum(self.n-x+1 for x in range(2,a))+b-a
        if not 0<=q<self.total() or self.unrank(q)!=tuple(w): raise ValueError('not in class')
        return q

class Finite:
    def __init__(self,n,B): self.words=tuple(p for p in permutations(range(1,n+1)) if avoids(p,B)) if n<=4 else ()
    def total(self): return len(self.words)
    def rank(self,w): return self.words.index(tuple(w))
    def unrank(self,q):
        if not 0<=q<self.total(): raise ValueError('invalid rank')
        return self.words[q]

class Factorial:
    def __init__(self,n): self.n=n
    def total(self): return factorial(self.n)
    def rank(self,w):
        U=Remaining(self.n); q=0
        for m,v in zip(range(self.n,0,-1),w):
            j=U.before(v); q=q*m+j
            if U.pop(j)!=v: raise ValueError('not a permutation')
        return q
    def unrank(self,q):
        T=self.total()
        if not 0<=q<T: raise ValueError('invalid rank')
        U=Remaining(self.n); out=[]
        for m in range(self.n,0,-1):
            T//=m; j,q=divmod(q,T); out.append(U.pop(j))
        return tuple(out)

class Complemented:
    def __init__(self,n,base): self.n=n; self.base=base
    def total(self): return self.base.total()
    def rank(self,w): return self.total()-1-self.base.rank(complement(w,self.n))
    def unrank(self,q): return complement(self.base.unrank(self.total()-1-q),self.n)

def algorithm(n,B):
    B=frozenset(B); assert B<=set(S3)
    if P231 in B: return Pivot231(n,B)
    if P213 in B: return Complemented(n,Pivot231(n,comp_basis(B)))
    if P123 in B and P321 in B: return Finite(n,B)
    if P132 in B and P312 in B: return IntervalGrowth(n,B)
    if P312 in B: return Complemented(n,algorithm(n,comp_basis(B)))
    if P132 in B:
        if P123 in B: return LargestTwo(n)
        if P321 in B: return IncreasingThenOne(n)
        return Residual(n,P132)
    if P321 in B: return Residual(n,P321)
    if P123 in B: return Complemented(n,Residual(n,P321))
    return Factorial(n)

def avoids(p,B):
    return not any(std(tuple(p[i] for i in inds))==b for b in B for inds in combinations(range(len(p)),len(b)))

def check():
    cases=words=0
    for n in range(9):
        buckets=[[] for _ in range(64)]
        for p in permutations(range(1,n+1)):
            mask=0
            for inds in combinations(range(n),3): mask|=1<<S3.index(std(tuple(p[i] for i in inds)))
            for b in range(64):
                if not b&mask: buckets[b].append(p)
        for b,truth in enumerate(buckets):
            B={S3[i] for i in range(6) if b>>i&1}
            alg=algorithm(n,B)
            assert alg.total()==len(truth),(n,B,alg.total(),len(truth))
            for q,p in enumerate(truth):
                assert alg.unrank(q)==p,(n,B,q,p,alg.unrank(q))
                assert alg.rank(p)==q,(n,B,q,p,alg.rank(p))
            cases+=1; words+=len(truth)
        print('n',n,'all 64 pass',flush=True)
    print('unweighted:',cases,'class/size cases;',words,'exact rank/unrank pairs')
    # Nonnegative arbitrary integer weights, including zeros, and longer bases.
    from random import Random
    rng=Random(12028); wc=queries=0
    for n in range(7):
        for B in ({P231},{P231,P123},{P231,P321},{P231,(3,1,4,2)},{P231,(4,3,2,1)},{P231,(1,4,3,2)}):
            for trial in range(3):
                W=[[rng.randrange(4) for j in range(n)] for i in range(n)]
                a=Pivot231(n,B,W); q=0
                for p in permutations(range(1,n+1)):
                    if not avoids(p,B): continue
                    weight=1
                    for i,j in enumerate(p): weight*=W[i][j-1]
                    if weight:
                        assert a.rank(p)==q,(n,B,W,p,q,a.rank(p))
                        for k in {q,q+weight-1,q+weight//2}:
                            assert a.unrank(k)==p,(n,B,W,p,k,a.unrank(k))
                            queries+=1
                        q+=weight
                assert a.total()==q,(n,B,W,a.total(),q)
                wc+=1
    print('weighted:',wc,'matrices;',queries,'copy-offset queries')

if __name__=='__main__': check()
