"""Exact small-instance checks of the Evans--Lanoue auxiliary identities.
No external libraries.  All random choices have a fixed seed.
"""
from collections import Counter
from functools import lru_cache
from itertools import permutations, combinations
from fractions import Fraction
from math import comb, factorial
import random

@lru_cache(None)
def shuffle_words(a,b):
    if not a: return Counter({b:1})
    if not b: return Counter({a:1})
    c=Counter()
    for w,n in shuffle_words(a[1:],b).items(): c[(a[0],)+w]+=n
    for w,n in shuffle_words(a,b[1:]).items(): c[(b[0],)+w]+=n
    return c

def mul(A,B):
    c=Counter()
    for a,x in A.items():
        for b,y in B.items():
            for w,n in shuffle_words(a,b).items(): c[w]+=x*y*n
    return c

def product(factors):
    r=Counter({():1})
    for f in factors:r=mul(r,f)
    return r

def zeros(c):return Counter({(0,)*c:factorial(c)})

def paths(G,root):
    P={root:frozenset()};stack=[root]
    while stack:
        v=stack.pop()
        for u,w in G[v]:
            if u not in P:
                P[u]=P[v]|{(min(u,v),max(u,v),w)};stack.append(u)
    return P

def length(E):return sum(e[2] for e in E)

def grow(P,marks,seed=frozenset()):
    out=Counter()
    for order in permutations(range(len(marks))):
        seen=set(seed);word=[]
        for i in order:
            new=P[marks[i]]-seen;word.append(length(new));seen|=new
        out[tuple(word)]+=1
    return out

def branch(G,c,v,parent,a):
    children=[branch(G,c,u,v,w) for u,w in G[v] if u!=parent]
    X=product([zeros(c[v]),*children]);B=Counter({(w[0]+a,)+w[1:]:q for w,q in X.items()})
    n=len(next(iter(B)))
    # Reduced marked trees: no unmarked unary vertices.
    if n==1 and not children: assert next(iter(B))==(a,)
    elif n>1 and c[v]+len(children)>=2:
        h=max(w[0] for w in B);j=max(max(w[1:]) for w in B)
        assert h-j==a
    return B

def random_tree(rng,m):
    G=[[] for _ in range(m)]
    for i in range(1,m):
        j=rng.randrange(i);w=rng.randint(1,8)
        G[i].append((j,w));G[j].append((i,w))
    return G

def choose_marks(rng,G):
    c=[int(len(x)==1) for x in G]
    for _ in range(rng.randrange(max(1,8-sum(c)))):c[rng.randrange(len(G))]+=1
    return c

def unrooted(G,marks):
    paths_all=[paths(G,v) for v in range(len(G))];U=Counter()
    for order in permutations(range(len(marks))):
        r=marks[order[0]];P=paths_all[r];seen=set();word=[]
        for j in order[1:]:
            new=P[marks[j]]-seen;word.append(length(new));seen|=new
        U[tuple(word)]+=1
    return U

def invert(mu,n):
    m=n//2;L=[0]*(m+1)
    for j in range(1,m):
        L[j]=comb(n,j)*(mu[n]-mu[n-j])-sum(L[a]*comb(n-a,j-a) for a in range(1,j))
    L[m]=mu[n]-sum(L[1:m]);return L

def main():
    rng=random.Random(20261203);bchecks=0;ec=0;prefix=0
    for case in range(36):
        G=random_tree(rng,rng.randint(2,7));c=choose_marks(rng,G)
        marks=[v for v,a in enumerate(c) for _ in range(a)];n=len(marks)
        F={}
        for v in range(len(G)):
            factors=[]
            for u,a in G[v]:
                B=branch(G,c,u,v,a);factors.append(B)
                # Independently enumerate just the marks on that component.
                P=paths(G,v)
                edge=(min(u,v),max(u,v),a)
                local=[x for x in marks if edge in P[x]]
                assert B==grow(P,local)
                bchecks+=1
            F[v]=product(factors)
        U=unrooted(G,marks)
        for k in range(1,n+1):
            R=Counter({w[k-1:]:q for w,q in U.items() if w[:k-1]==(0,)*(k-1)})
            # Removing a fixed zero prefix is injective on its domain.
            rhs=Counter()
            for v,cv in enumerate(c):
                if cv>=k:
                    p=mul(zeros(cv-k),F[v]);f=factorial(cv)//factorial(cv-k)
                    for w,q in p.items():rhs[w]+=f*q
            assert R==rhs
            prefix+=1
        # Mean split spectrum on a tree with one new unit pendant per mark.
        H=[a[:] for a in G]
        for v in marks:
            j=len(H);H.append([(v,1)]);H[v].append((j,1))
        leaves=list(range(len(G),len(H)))
        P={v:paths(H,v) for v in leaves}
        mu={}
        for k in range(2,n+1):
            z=0
            for s in combinations(leaves,k):
                E=set().union(*(P[s[0]][x] for x in s[1:]));z+=length(E)
            mu[k]=Fraction(z,comb(n,k))
        L=[0]*(n//2+1)
        for v in range(len(H)):
            for u,a in H[v]:
                if u>v:
                    e=(v,u,a);Q=paths(H,v);b=sum(e in Q[x] for x in leaves)
                    L[min(b,n-b)]+=a
        assert L==invert(mu,n)
        for k in range(2,n+1):
            def C(a,b):return comb(a,b) if 0<=b<=a else 0
            assert mu[k]==sum(Fraction(L[a]*(comb(n,k)-C(a,k)-C(n-a,k)),comb(n,k)) for a in range(1,len(L)))
            ec+=1
    print(f'PASS: {bchecks} direct branch laws, {prefix} zero-prefix identities, {ec} exact mean coordinates across 36 decorated weighted cores.')
    A=[(1,4,4),(2,2,5),(3,3,3)];B=[(1,3,5),(2,3,4),(2,3,4)]
    assert Counter(sum(A,()))==Counter(sum(B,()))
    print('PASS: 3-leaf random-tree mixture identity, common total length 9.')

if __name__=='__main__':main()
