#!/usr/bin/env python3
"""Finite diagnostics for the regular-m cut bound and mixed-core comparison."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import permutations, combinations
from random import Random
from math import comb, factorial, prod


def avoid(w):
    first, last = {}, {}
    for i, a in enumerate(w):
        first.setdefault(a, i)
        last[a] = i
    return all(not any(v > a and c >= 2 for v,c in Counter(w[first[a]+1:last[a]]).items()) for a in first)


def multiset_words(r, p):
    counts = [p]*r
    w = []
    def go():
        if len(w) == r*p:
            yield tuple(w)
            return
        for i in range(r):
            if counts[i]:
                counts[i] -= 1
                w.append(i)
                yield from go()
                w.pop()
                counts[i] += 1
    yield from go()


@lru_cache(None)
def H(p, r):
    if r == 0:
        return 1
    return sum(comb(r-1,i)*(p*j+1)*H(p,i)*H(p,j) for i in range(r) for j in [r-1-i])


def cut_tests():
    checked = 0
    for p in range(1,5):
        for q in range(1,5):
            if p+q < 3:
                continue
            for r in range(1,5):
                total = factorial(p*r)*factorial(q*r)//(factorial(p)*factorial(q))**r
                if total > 350000:
                    continue
                count = 0
                rights = list(multiset_words(r,q))
                for left in multiset_words(r,p):
                    for right in rights:
                        if not avoid(left+right):
                            continue
                        count += 1
                        if p >= 2 and q >= 2:
                            L = [list(i for i,a in enumerate(left) if a==b) for b in range(r)]
                            R = [list(i for i,a in enumerate(right) if a==b) for b in range(r)]
                            assert all(L[b][-2]<L[b-1][0] and R[b][1]>R[b-1][-1] for b in range(1,r))
                            # Remove one potentially free token per label.
                            free_left, free_right = set(), set()
                            for b in range(r):
                                if b==0 or R[b][0]>R[b-1][-1]:
                                    free_left.add(L[b][-1])
                                else:
                                    assert L[b][-1]<L[b-1][0]
                                    free_right.add(R[b][0])
                            ll=[a for i,a in enumerate(left) if i not in free_left]
                            rr=[a for i,a in enumerate(right) if i not in free_right]
                            assert ll==sorted(ll,reverse=True) and rr==sorted(rr)
                if q==1:
                    assert count==H(p,r), (p,q,r,count,H(p,r))
                elif p==1:
                    assert count==H(q,r), (p,q,r,count,H(q,r))
                else:
                    assert count==prod(1+(p+q)*j for j in range(1,r)), (p,q,r,count)
                assert count<=2**((p+q+1)*r)*factorial(r)
                checked += total
    return checked


def cayley(n):
    if n==0:
        yield ()
        return
    # Restricted-growth set partitions followed by arbitrary rank permutations.
    a=[0]
    def part(k):
        if len(a)==n:
            for p in permutations(range(k)):
                yield tuple(p[i] for i in a)
            return
        for i in range(k+1):
            a.append(i)
            yield from part(max(k,i+1))
            a.pop()
    yield from part(1)


def std(w):
    d={a:i for i,a in enumerate(sorted(set(w)))}
    return tuple(d[a] for a in w)


def split(w,m):
    c=Counter(w)
    alpha=std(tuple(a for a in w if 2<=c[a]<m))
    beta=std(tuple(a for a in w if c[a]>=m))
    return alpha,beta


def mixed_tests():
    words=[]
    for n in range(8):
        words.append([w for w in cayley(n) if avoid(w)])
    heavy={}
    for m in (3,4,5):
        for L in range(8):
            h=Counter(len(set(w)) for w in words[L] if w and min(Counter(w).values())>=m)
            for q,v in h.items():
                heavy[m,L,q]=v
    groups_checked=0
    for n in range(1,8):
        for primitive in (False,True):
            eligible=[w for w in words[n] if not primitive or all(a!=b for a,b in zip(w,w[1:]))]
            for m in (3,4,5):
                groups=Counter()
                base=Counter()
                for w in eligible:
                    alpha,beta=split(w,m)
                    q=len(set(beta)); L=len(beta)
                    if q: groups[alpha,L,q]+=1
                    else: base[alpha]+=1
                for alpha,count in base.items():
                    ell=len(alpha); r=len(set(alpha)); a=sum(x==y for x,y in zip(alpha,alpha[1:])) if primitive else 0
                    assert count==comb(n-a,ell)*comb(r+n-ell,r)*factorial(n-ell)
                for (alpha,L,q),count in groups.items():
                    ell=len(alpha); r=len(set(alpha)); s=n-ell-L
                    a=sum(x==y for x,y in zip(alpha,alpha[1:])) if primitive else 0
                    upp=comb(n-a,ell)*comb(s+L,L)*factorial(s)*comb(r+s+q,q)*comb(r+s,r)*heavy[m,L,q]
                    assert count<=upp
                    # Exact ratio with fixed alpha base, cleared denominators.
                    assert upp*factorial(q)*factorial(L)<=base[alpha]*n**q*heavy[m,L,q]
                    groups_checked+=1
            # For each eligible word and designated heavy label, check marked-deletion bound.
            for m in (3,4,5):
                marked=sum(sum(v>=m for v in Counter(w).values()) for w in eligible)
                from fractions import Fraction
                assert marked<=len(eligible)*n*sum((Fraction(1,factorial(L)) for L in range(m,n+1)),Fraction(0))
    return sum(len(x) for x in words),groups_checked


@lru_cache(None)
def reg(m,r):
    return tuple(w for w in multiset_words(r,m) if avoid(w))


def interleave(a,b,slots):
    slots=set(slots); i=j=0; w=[]
    for t in range(len(a)+len(b)):
        if t in slots:
            w.append(b[j]); j+=1
        else:
            w.append(a[i]); i+=1
    return tuple(w)


def shuffle_tests():
    checked=0
    for m in range(3,8):
        for l,s,r in [(1,1,1),(1,1,2),(1,2,1)]:
            k=l+s+r; top=tuple(range(l+s,k))
            prefix=tuple(b for b in reversed(top) for _ in range(m-2))
            seen=set()
            for I in combinations(range(l+s),l):
                J=tuple(j for j in range(l+s) if j not in I)
                for a in reg(m,l):
                    for b in reg(m,s):
                        aa=tuple(I[v] for v in a); bb=tuple(J[v] for v in b)
                        for perm in permutations(top):
                            for u in combinations(range(m*l+r),r):
                                x=interleave(aa,perm,u)
                                for v in combinations(range(m*s+r),r):
                                    w=prefix+x+interleave(bb,top,v)
                                    assert avoid(w) and w not in seen
                                    seen.add(w)
            assert len(seen)==comb(l+s,l)*len(reg(m,l))*len(reg(m,s))*factorial(r)*comb(m*l+r,r)*comb(m*s+r,r)
            checked+=len(seen)
    rng=Random(3412234)
    def build(m,k):
        if k<=2:
            return rng.choice(reg(m,k))
        r=rng.randint(1,k-2); l=rng.randint(1,k-r-1); s=k-r-l
        I=sorted(rng.sample(range(l+s),l)); J=[j for j in range(l+s) if j not in I]
        a=tuple(I[v] for v in build(m,l)); b=tuple(J[v] for v in build(m,s))
        top=list(range(l+s,k)); perm=top[:]; rng.shuffle(perm)
        pref=tuple(j for j in reversed(top) for _ in range(m-2))
        return pref+interleave(a,perm,rng.sample(range(len(a)+r),r))+interleave(b,top,rng.sample(range(len(b)+r),r))
    for _ in range(500):
        m=rng.randint(3,8); k=rng.randint(3,60); w=build(m,k)
        assert len(w)==m*k and set(Counter(w).values())=={m} and len(set(w))==k and avoid(w)
    return checked


if __name__=='__main__':
    print('common-cut arrangements checked:',cut_tests(),flush=True)
    print('literal Cayley avoiders and mixed groups checked:',mixed_tests(),flush=True)
    print('two-block shuffle words checked:',shuffle_tests(),'+ 500 recursive samples',flush=True)
    print('PASS')
