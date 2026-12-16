#!/usr/bin/env python3
"""Exact finite-kernel classifier and unsigned synthesis semantics for Agent 76.

No dependency beyond Python 3. Run this file for deterministic checks.  The
interval implementation is offline; the manuscript gives its rational/map
realization.  No finite experiment is used as proof of the classification.
"""
from collections import Counter
from itertools import product, combinations_with_replacement
import random


def subsets(k):
    return range(1 << k)


def support(d):
    return sum(1 << i for i, x in enumerate(d) if x)


class Kernel:
    def __init__(self, cutoff, periods, colors, table):
        assert cutoff >= 1 and all(p >= 1 for p in periods)
        self.n, self.p, self.c, self.H = cutoff, tuple(periods), colors, table
        self.k = len(periods)
        self.full = (1 << self.k) - 1
        self.grid = tuple(product(*(range(cutoff+p) for p in periods)))
        assert all(table[d,s,t] >= 0 for d in self.grid
                   for s in range(colors) for t in range(colors))

    def cap(self, d):
        return tuple(x if x < self.n else self.n+(x-self.n)%p
                     for x,p in zip(d,self.p))

    def residue(self, d):
        return tuple(x%p for x,p in zip(d,self.p))

    def eval(self, d, s, t):
        return self.H[self.cap(d),s,t]

    def tail(self, a, r, s, t):
        d = tuple(self.n+(x-self.n)%p if a>>i&1 else 0
                  for i,(x,p) in enumerate(zip(r,self.p)))
        return self.H[d,s,t]

    def classify(self):
        bi = True
        for a in subsets(self.k):
            for r in product(*(range(p) if a>>i&1 else (0,)
                               for i,p in enumerate(self.p))):
                nr = tuple((-x)%p for x,p in zip(r,self.p))
                for s,t in product(range(self.c),repeat=2):
                    bi &= self.tail(a,r,s,t)==self.tail(a,nr,t,s)
        rect, cfp = bi, bi
        for d in self.grid:
            r, b = self.residue(d), support(d)
            for s,t in product(range(self.c),repeat=2):
                h = self.H[d,s,t]
                rect &= all(h >= self.tail(a,r,s,t) for a in subsets(self.k)
                            if a&b==b)
                cfp &= h==self.tail(self.full,r,s,t)
        return bi,rect,cfp

    def baseline(self, d, s, t):
        b,r = support(d),self.residue(d)
        return max(self.tail(a,r,s,t) for a in subsets(self.k) if a&b==b)

    def add(self,*ds):
        return self.cap(tuple(map(sum,zip(*ds)))) if self.k else ()

    def count(self,word):
        d=[0]*self.k
        for x in word:
            if x<0: d[-x-1]+=1
        return tuple(d)

    def phases(self,word):
        d=[0]*self.k
        out={}
        for i,x in enumerate(word):
            if x<0: d[-x-1]+=1
            else: out[i]=(self.residue(d),x)
        return out

    def direct(self,word):
        total=0
        for i,s in enumerate(word):
            if s<0: continue
            for j in range(i+1,len(word)):
                t=word[j]
                if t>=0: total+=self.eval(self.count(word[i+1:j]),s,t)
        return total

    def blocks(self,word,a):
        start=0
        for i,x in enumerate(word):
            if x<0 and not (a>>(-x-1)&1):
                yield start,i
                start=i+1
        yield start,len(word)

    def good(self, a, x, y, level):
        r,s=x; q,t=y
        delta=tuple((v-u)%p for u,v,p in zip(r,q,self.p))
        return all(not z or a>>i&1 for i,z in enumerate(delta)) and \
            self.tail(a,delta,s,t)>=level

    @staticmethod
    def same_selected_overlap(x,y):
        return any(a!=0 and a==b for a,b in zip(x,y))

    def union_count(self,word,phases,x,y,good):
        """Count unordered pairs of types x,y in a common good block.

        Choose only inclusion-maximal blocks (tie by smaller mask); for
        each chosen block count via finite tags for earlier overlapping blocks.
        No signed subtraction or pair enumeration in this counter.
        """
        blocks=[(l,r,a) for a in good for l,r in self.blocks(word,a) if l<r]
        maximal=[]
        for l,r,a in blocks:
            if not any(L<=l and r<=R and ((L,R)!=(l,r) or A<a)
                       for L,R,A in blocks):
                maximal.append((l,r,a))
        total=0
        for l,r,a in maximal:
            earlier=[A for A in good if A<a]
            tag_counts=Counter()
            for i,z in phases.items():
                if not l<=i<r or z not in (x,y): continue
                flags=[]
                for A in earlier:
                    hits=[(L,R) for L,R,B in maximal if B==A and L<=i<R]
                    assert len(hits)<=1
                    if hits:
                        L,R=hits[0]
                        assert (L<l) != (R>r)  # strict noncontainment both ways
                        flags.append(-1 if L<l else 1)
                    else: flags.append(0)
                tag_counts[z,tuple(flags)]+=1
            keys=list(tag_counts)
            for j,k1 in enumerate(keys):
                for k2 in keys[j:]:
                    z1,f1=k1; z2,f2=k2
                    if sorted((z1,z2))!=sorted((x,y)): continue
                    if self.same_selected_overlap(f1,f2): continue
                    a1,a2=tag_counts[k1],tag_counts[k2]
                    total += a1*(a1-1)//2 if k1==k2 else a1*a2
        return total

    def unsigned(self,word):
        """The positive compiler: union level sets + first-low offset residual."""
        assert self.classify()[1]
        phases=self.phases(word)
        types=sorted(set(phases.values()))
        total=0
        for x,y in combinations_with_replacement(types,2):
            for level in range(1,max(self.H.values(),default=0)+1):
                good=[a for a in subsets(self.k) if self.good(a,x,y,level)]
                total+=self.union_count(word,phases,x,y,good)
        # For each possible first positive-low separator alpha, pair its
        # blocks at fixed offset d, using capped endpoint-to-cut summaries.
        for alpha in range(self.k):
            bl=list(self.blocks(word,self.full^(1<<alpha)))
            left=[];right=[]
            for l,r in bl:
                left.append(Counter((s,self.cap(self.count(word[i+1:r])))
                                    for i,s in enumerate(word) if l<=i<r and s>=0))
                right.append(Counter((s,self.cap(self.count(word[l:i])))
                                     for i,s in enumerate(word) if l<=i<r and s>=0))
            for d in range(1,self.n):
                for residue in range(d+1):
                    for i in range(residue,len(bl)-d,d+1):
                        j=i+d
                        mid=self.cap(self.count(word[bl[i][1]:bl[j][0]]))
                        for (s,x),cx in left[i].items():
                            for (t,y),cy in right[j].items():
                                g=self.add(x,mid,y)
                                low=[a for a,z in enumerate(g) if 0<z<self.n]
                                if not low or low[0]!=alpha: continue
                                assert g[alpha]==d
                                weight=self.eval(g,s,t)-self.baseline(g,s,t)
                                assert weight>=0
                                total+=weight*cx*cy
        return total

    def signed(self,word):
        """Signed Möbius support baseline plus first-low offset correction."""
        phases=self.phases(word)
        types=sorted(set(phases.values()))
        total=0
        for x,y in combinations_with_replacement(types,2):
            r,s=x; q,t=y
            delta=tuple((v-u)%p for u,v,p in zip(r,q,self.p))
            c={}
            for a in reversed(list(subsets(self.k))):
                v=self.tail(a,delta,s,t) if all(not z or a>>i&1 for i,z in enumerate(delta)) else 0
                c[a]=v-sum(c[b] for b in c if a&b==a)
            for a,v in c.items():
                total+=v*self.union_count(word,phases,x,y,[a])
        # Signed residual vanishes unless at least one positive-low count.
        for i,s in enumerate(word):
            if s<0: continue
            for j in range(i+1,len(word)):
                t=word[j]
                if t<0: continue
                d=self.count(word[i+1:j]); r=self.residue(d)
                v=self.eval(d,s,t)-self.tail(support(d),r,s,t)
                if v: assert any(0<x<self.n for x in d)
                total+=v
        return total


def make_kernel(n,p,c,fun):
    return Kernel(n,p,c,{(d,s,t):fun(d,s,t) for d in product(*(range(n+x) for x in p))
                         for s,t in product(range(c),repeat=2)})


def random_kernel(rng,n,p,c,positive):
    k=len(p)
    # Build exactly reciprocal tail values for every support, including empty.
    raw={}
    def tail(a,r,s,t):
        nr=tuple((-x)%pp for x,pp in zip(r,p))
        key=(a,min((r,s,t),(nr,t,s)))
        if key not in raw: raw[key]=rng.randrange(4)
        return raw[key]
    # Positivity of the envelope on pure tail points requires monotonicity
    # across inclusion at fixed residues with 0 in newly added coordinates.
    def mono_tail(a,r,s,t):
        r=tuple(z if a>>i&1 else 0 for i,z in enumerate(r))
        if not positive: return tail(a,r,s,t)
        return max(tail(b,tuple(z if b>>i&1 else 0 for i,z in enumerate(r)),s,t)
                   for b in subsets(k) if a&b==a)
    def value(d,s,t):
        a=support(d); r=tuple(z%pp for z,pp in zip(d,p))
        if not any(0<x<n for x in d): return mono_tail(a,r,s,t)
        if positive:
            return max(mono_tail(b,r,s,t) for b in subsets(k) if a&b==a)+rng.randrange(3)
        return rng.randrange(5)
    return make_kernel(n,p,c,value)


def main():
    rng=random.Random(76)
    union=make_kernel(1,(1,1),1,lambda d,s,t:int(0 in d))
    both=make_kernel(1,(1,1),1,lambda d,s,t:int(all(d)))
    assert union.classify()==(True,True,False)
    assert both.classify()==(True,False,False)
    # Negative mixed Moebius coefficient, but actual positive synthesis.
    assert union.tail(0,(0,0),0,0)-union.tail(1,(0,0),0,0)-union.tail(2,(0,0),0,0)+union.tail(3,(0,0),0,0)==-1
    parity=make_kernel(2,(2,1),1,lambda d,s,t:int(d[0]%2==0 and d[1]==0))
    assert parity.classify()==(True,True,False)
    # A finite-positive count can be oriented, despite support-tail symmetry.
    oriented=make_kernel(2,(1,1),2,lambda d,s,t:int(d[0]==1 and s==0 and t==1))
    assert oriented.classify()==(True,True,False)
    # All phase-dependent global count kernels are CFP.
    cfp=make_kernel(2,(2,3),2,lambda d,s,t:int(d[0]%2==0 and d[1]%3==0)*(1+s+t))
    assert cfp.classify()==(True,True,True)
    checks=0
    for K in (union,both,parity,oriented,cfp):
        for m in range(1,8):
            for word in product(range(-K.k,K.c),repeat=m):
                assert K.signed(word)==K.direct(word)
                if K.classify()[1]: assert K.unsigned(word)==K.direct(word)
                checks+=1
            # Bound expensive four-symbol exhaustive cases.
            if K.c>1 and m==5: break
    random_checks=0
    for k in (1,2,3):
        for _ in range(24):
            p=tuple(rng.randrange(1,3) for _ in range(k))
            n=rng.randrange(1,4);c=2
            for positive in (False,True):
                K=random_kernel(rng,n,p,c,positive)
                bi,rect,_=K.classify()
                assert bi and (rect or not positive)
                for _ in range(18):
                    word=tuple(rng.randrange(-k,c) for _ in range(rng.randrange(0,20)))
                    assert K.signed(word)==K.direct(word)
                    if rect: assert K.unsigned(word)==K.direct(word)
                    random_checks+=1
    print(f'PASS: {checks} exhaustive named-case words; {random_checks} random signed/unsigned words')


if __name__=='__main__': main()
