#!/usr/bin/env python3
"""Exact F2 checks for three-defect mixed path formula; no external dependencies."""
from itertools import product
from functools import lru_cache
from random import Random

@lru_cache(None)
def matrices(p,q):
    return tuple(product(range(1<<q), repeat=p))

@lru_cache(None)
def rank(rows):
    basis={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j in basis: x^=basis[j]
            else: basis[j]=x;break
    return len(basis)

def xor(A,B): return tuple(x^y for x,y in zip(A,B))
def mul(A,B):
    return tuple(__import__('functools').reduce(int.__xor__,(b for j,b in enumerate(B) if a>>j&1),0) for a in A)

def hstack(A,B,q): return tuple(a|(b<<q) for a,b in zip(A,B))
def score(B,T,q):
    H=xor(B,T)
    # rank B restricted to ker H = rank([H; B]) - rank(H).
    agree=rank(H+B)-rank(H)
    quotient=rank(hstack(B,T,q))-rank(B)
    return agree+quotient

def dr(C,M,q): return rank(xor(C,M))+q-rank(C+M)

def defect(B,T,p,q): return p+q-rank(B)-score(B,T,q)

def ceildiv(x,y): return (x+y-1)//y

def local(A,B,C,p,t,q): return max(p+t-rank(A),p+q-rank(B),t+q-rank(C))

def minrank_formula(A,B,C,p,t,q,a,b,c):
    return max(local(A,B,C,p,t,q),ceildiv(a*p+b*q+(c+1)*t+defect(B,mul(A,C),p,q),a+b+c+1))

def minrank_search(A,B,C,p,t,q,a,b,c):
    # Exhaust every intermediate M. This uses the earlier one-edge theorem,
    # not the new claimed formula or score-improvement lemma.
    best=p+t+q
    for M in matrices(t,q):
        r0=max(local(A,B,M,p,t,q),t+q-rank(C),
               ceildiv(a*p+b*q+t+defect(B,mul(A,M),p,q),a+b+1),
               t+ceildiv(dr(C,M,q),c))
        best=min(best,r0)
    return best

def all_cases(p,t,q):
    for A in matrices(p,t):
        for B in matrices(p,q):
            for C in matrices(t,q): yield A,B,C

def check_score(A,B,C,p,t,q):
    f0=score(B,mul(A,C),q); cap=min(rank(A),q)
    for d in range(q-rank(C),q+1):
        actual=max(score(B,mul(A,M),q) for M in matrices(t,q)
                   if rank(M)>=rank(C) and dr(C,M,q)<=d)
        assert actual==min(cap,f0+d),(p,t,q,A,B,C,d,actual,f0,cap)
        yield 1

def run():
    ns=nf=0
    for p,t,q in product(range(1,3),repeat=3):
        for A,B,C in all_cases(p,t,q):
            ns+=sum(check_score(A,B,C,p,t,q))
            for a,b,c in product(range(1,3),repeat=3):
                x=minrank_formula(A,B,C,p,t,q,a,b,c); y=minrank_search(A,B,C,p,t,q,a,b,c)
                assert x==y,(p,t,q,A,B,C,a,b,c,x,y)
                nf+=1
    rng=Random(471207)
    for _ in range(500):
        p,t,q=(rng.randrange(1,4) for _ in range(3))
        A=tuple(rng.randrange(1<<t) for _ in range(p));B=tuple(rng.randrange(1<<q) for _ in range(p));C=tuple(rng.randrange(1<<q) for _ in range(t))
        ns+=sum(check_score(A,B,C,p,t,q))
        for a,b,c in [(1,1,1),(rng.randrange(1,5),rng.randrange(1,5),rng.randrange(1,5))]:
            x=minrank_formula(A,B,C,p,t,q,a,b,c);y=minrank_search(A,B,C,p,t,q,a,b,c)
            assert x==y,(p,t,q,A,B,C,a,b,c,x,y)
            nf+=1
    print(f'PASS {ns} exact augmented-ball score maxima; {nf} exact three-defect formula comparisons')
if __name__=='__main__': run()
