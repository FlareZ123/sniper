"""Exact forward marker automaton for minimal indexed Naples strategies.
Sites 1..n; marker 0 denotes no surviving single-unit decrement in that gap.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
import random

@lru_cache(maxsize=300000)
def transitions(H,D,a):
    """H sorted holes, D maximal extra holes indexed by H."""
    if a in H: zs=(a,)
    else:
        left=[x for x in H if x<a]; right=[x for x in H if x>a]
        zs=tuple(([left[-1]] if left else [])+([right[0]] if right else []))
    out=[]
    for z in zs:
        i=H.index(z);b=min(a,z);x=D[i]
        if x and x>=b:continue # a decrement coalesces, so no minimal completion
        E=list(D);E.pop(i)
        if i<len(E):
            v=E[i]
            if v and v<=a:v=z
            E[i]=max(v,x,z if z<a else 0)
        out.append((H[:i]+H[i+1:],tuple(E),max(0,a-z)))
    return tuple(out)

def minimal_count(word):
    n=len(word);D=Counter({(tuple(range(1,n+1)),(0,)*n):1})
    for a in word:
        E=Counter()
        for (H,M),w in D.items():
            for G,N,c in transitions(H,M,a):E[G,N]+=w
        D=E
    return sum(D.values())

def minimal_vectors(word):
    n=len(word)
    def walk(H,D,c):
        if not H:yield c;return
        for G,N,b in transitions(H,D,word[len(c)]):yield from walk(G,N,c+(b,))
    return set(walk(tuple(range(1,n+1)),(0,)*n,()))

def literal(word):
    n=len(word)
    def success(c):
        H=set(range(1,n+1))
        for a,b in zip(word,c):
            left=[p for p in H if a-b<=p<=a]
            right=[p for p in H if p>a]
            if left:H.remove(max(left))
            elif right:H.remove(min(right))
            else:return False
        return True
    def walk(H,c):
        if not H:
            if all(not success(c[:i]+(b-1,)+c[i+1:]) for i,b in enumerate(c) if b):yield c
            return
        a=word[len(c)]
        if a in H:yield from walk(H-{a},c+(0,));return
        left=[p for p in H if p<a];right=[p for p in H if p>a]
        if left:
            z=max(left);yield from walk(H-{z},c+(a-z,))
        if right:
            z=min(right);yield from walk(H-{z},c+(0,))
    return set(walk(set(range(1,n+1)),()))

def check():
    N=M=0
    for n in range(1,7):
        for word in product(range(1,n+1),repeat=n):
            a=minimal_vectors(word);b=literal(word)
            assert a==b,(word,a,b)
            assert minimal_count(word)==len(a)
            N+=1;M+=len(a)
        print(n,N,M,flush=True)
    rng=random.Random(100)
    for _ in range(1000):
        n=rng.randrange(7,15);word=tuple(rng.randrange(1,n+1) for _ in range(n))
        a=minimal_vectors(word);b=literal(word)
        assert a==b and minimal_count(word)==len(a)
        N+=1;M+=len(a)
    print('PASS',N,M)

if __name__=='__main__':check()
