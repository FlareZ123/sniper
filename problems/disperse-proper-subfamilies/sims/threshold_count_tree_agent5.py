#!/usr/bin/env python3
"""Independent exact regression for threshold links in binary count trees."""
from itertools import combinations
from functools import lru_cache
from random import Random

# An internal node is (f,L,R); f is a mask indexed by left count i=1,...,k-1.
@lru_cache(None)
def size(T):
    return 1 if T is None else size(T[1])+size(T[2])

def bit(f,i):
    return (f>>(i-1))&1

def edges(T,k):
    if T is None:
        return set()
    f,L,R=T
    a,b=size(L),size(R)
    E=edges(L,k)|{tuple(x+a for x in e) for e in edges(R,k)}
    for i in range(1,k):
        if bit(f,i):
            E.update(x+y for x in combinations(range(a),i)
                     for y in combinations(range(a,a+b),k-i))
    return E

def predicted(T,k):
    if T is None:
        return True
    f,L,R=T
    a,b=size(L),size(R)
    if not predicted(L,k) or not predicted(R,k):
        return False
    if a>=2 and bit(f,1)!=bit(f,2):
        if any((e in edges(R,k))!=bool(bit(f,1)) for e in combinations(range(b),k)):
            return False
    if b>=2 and bit(f,k-2)!=bit(f,k-1):
        if any((e in edges(L,k))!=bool(bit(f,k-1)) for e in combinations(range(a),k)):
            return False
    for p in range(1,k-2):
        if a>=p+2 and b>=k-p and bit(f,p)==bit(f,p+2)!=bit(f,p+1):
            return False
    return True

def actual(T,k):
    n=size(T); E=edges(T,k)
    for A in combinations(range(n),k-2):
        W=[v for v in range(n) if v not in A]
        for a,b,c,d in combinations(W,4):
            P=[((a,b),(c,d)),((a,c),(b,d)),((a,d),(b,c))]
            bits={tuple(tuple(sorted(A+e)) in E for e in M) for M in P}
            if (True,True) in bits and (False,False) in bits:
                return False
    return True

def hom(T,k):
    n=size(T); E=edges(T,k)
    h=[min(n,k-1)]*2
    for s in range(k,n+1):
        for W in combinations(range(n),s):
            bits={e in E for e in combinations(W,k)}
            if len(bits)==1:
                h[int(bits.pop())]=s
    return h

@lru_cache(None)
def trees(n,k):
    if n==1:
        return (None,)
    return tuple((f,L,R) for a in range(1,n) for f in range(1<<(k-1))
                 for L in trees(a,k) for R in trees(n-a,k))

def randtree(n,k,rng):
    if n==1:
        return None
    a=rng.randrange(1,n)
    return (rng.randrange(1<<(k-1)),randtree(a,k,rng),randtree(n-a,k,rng))

def main():
    total=valid=0
    for k in (3,4):
        for n in range(1,6):
            for T in trees(n,k):
                x,y=predicted(T,k),actual(T,k)
                assert x==y,(T,k,x,y)
                total+=1
                if x:
                    a,b=hom(T,k); assert a*b>=n
                    valid+=1
    rng=Random(20261203)
    random_count=random_valid=0
    for k in range(3,9):
        for n in range(6,13):
            for _ in range(80):
                T=randtree(n,k,rng)
                x,y=predicted(T,k),actual(T,k)
                assert x==y,(T,k,x,y)
                random_count+=1
                if x:
                    if k<=4:
                        a,b=hom(T,k); assert a*b>=n
                    random_valid+=1
    print(f'PASS: {total} exhaustive trees ({valid} threshold-link), {random_count} random trees ({random_valid} threshold-link)')
    # Check all rules at a split with large nonhomogeneous children, by the local criterion.
    checked=0
    for k in range(3,15):
        for f in range(1<<(k-1)):
            w=[bit(f,i) for i in range(1,k)]
            allowed=w[0]==w[1] and w[-1]==w[-2] and all(not(a==c!=b) for a,b,c in zip(w,w[1:],w[2:]))
            lengths=[]
            for b in w:
                if lengths and b==prev: lengths[-1]+=1
                else: lengths.append(1)
                prev=b
            assert allowed==all(x>=2 for x in lengths)
            if allowed and k<=4: assert len(lengths)==1
            if allowed and k in (5,6): assert len(lengths)<=2
            checked+=1
    print(f'PASS: {checked} endpoint/run classifications')

if __name__=='__main__':
    main()
