#!/usr/bin/env python3
"""Exact finite certificate for the alphabet-dependent cycle classification."""
from collections import Counter
from itertools import product


def profiles(n,lo=1):
    if n==0:
        yield ()
    else:
        for c in range(lo,n+1):
            for tail in profiles(n-c,c):yield (c,)+tail


def words(counts):
    """All fixed-symbol words with the prescribed counts, starting at symbol 0."""
    rem=list(counts);rem[0]-=1
    a=[0]
    def walk():
        if not any(rem):yield tuple(a);return
        for i,v in enumerate(rem):
            if v:
                rem[i]-=1;a.append(i)
                yield from walk()
                a.pop();rem[i]+=1
    yield from walk()


def canonical(w):
    n=len(w)
    return min(a[i:]+a[:i] for a in (w,w[::-1]) for i in range(n) if a[i]==0)


def deck(w):
    """Exact sorted tuples of composition codes, no probabilistic hashes.
    Codes use base n+1, so counts never carry. Include total; proper lengths
    above floor(n/2) are complements of the tested lengths.
    """
    n=len(w);x=[(n+1)**a for a in w];p=[0]
    for a in x+x:p.append(p[-1]+a)
    return (p[n],)+tuple(tuple(sorted(p[i+s]-p[i] for i in range(n))) for s in range(1,n//2+1))


def full_deck(w):
    n=len(w);x=[(n+1)**a for a in w];p=[0]
    for a in x+x:p.append(p[-1]+a)
    return (p[n],)+tuple(tuple(sorted(p[i+s]-p[i] for i in range(n))) for s in range(1,n))


def run():
    total=generated=pr=0
    for n in range(3,9):
        ncount=0
        for c in profiles(n):
            pr+=1;seen={}
            for w in words(c):
                generated+=1
                if w!=canonical(w):continue
                d=deck(w)
                assert d not in seen,(n,c,w,seen.get(d))
                seen[d]=w;ncount+=1
        total+=ncount
        print('all alphabets',n,'canonical representatives',ncount)
    # The token color-swap lemma, literal diagnostic over all small token words.
    tokens=0
    for m in range(1,10):
        for t in product((0,1),repeat=m):
            if 0 not in t or 1 not in t:continue
            w=tuple(c for a in t for c in ((0,1) if a==0 else (2,)))
            v=tuple(1-c if c<2 else c for c in w)
            assert full_deck(w)==full_deck(v),(t,w,v)
            tokens+=1
    # Every n>=9 is proved analytically; check all explicit pairs through 100.
    for n in range(9,101):
        a,b=1,n-7
        w=(0,1,0,1)+(2,)*a+(0,1)+(2,)*b
        v=(0,1,0,1)+(2,)*b+(0,1)+(2,)*a
        assert canonical(w)!=canonical(v) and full_deck(w)==full_deck(v),(n,w,v)
    print('PASS',pr,'multiplicity profiles,',generated,'fixed-symbol start-zero words,',total,'dihedral representatives;',tokens,'token-swap tests; 92 explicit ternary collisions.')

if __name__=='__main__':run()
