#!/usr/bin/env python3
"""Exact degree-four block-graph potential certificate and recurrence tests."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product

# Lambda^14=160; each potential is (rational coefficient, exponent of Lambda).
C = [(Fraction(1), -1), (Fraction(1,5), 3), (Fraction(2), -3), (Fraction(1,5), 4)]
C2_OTHER=(Fraction(4),-5)

def mul(*terms):
    p,e=Fraction(1),0
    for a,b in terms:p*=a;e+=b
    return p,e

def le(a,b):
    p,e=a[0]/b[0],a[1]-b[1]
    return p**14 * Fraction(160)**e <= 1

def partitions(seq):
    if not seq:
        yield ()
    else:
        a,*rest=seq
        for p in partitions(rest):
            yield ((a,),)+p
            for i,g in enumerate(p):
                yield p[:i]+((a,)+g,)+p[i+1:]

def local_factor(ch):
    """Partition orbit count under permutations of leaf children only."""
    k=ch.count(0)
    return len({tuple(sorted(tuple(sorted(-1 if i<k else i for i in g)) for g in p))
                for p in partitions(list(range(len(ch))))
                if all(len(g)+max(ch[i] for i in g)<=4 for g in p)})

def guards():
    for c in C:
        yield ('unary',mul(c,(Fraction(1),-1)),C[1])
    yield ('binary refined < binary',C2_OTHER,C[2])
    yield ('cherry',(Fraction(2),-3),C[2])
    for ch in combinations_with_replacement(range(4),2):
        if ch!=(0,0):
            yield (f'binary {ch}',mul((Fraction(local_factor(ch)),-1),*(C[d] for d in ch)),C2_OTHER)
    for ch in combinations_with_replacement(range(4),3):
        if ch==(0,2,2):continue
        yield (f'ternary {ch}',mul((Fraction(local_factor(ch)),-1),*(C[d] for d in ch)),C[3])
    yield ('two cherries',(Fraction(10),-8),C[3])
    yield ('one noncherry',mul((Fraction(4),-1),C[0],C[2],C2_OTHER),C[3])

def lean_guard(g):
    name,a,b=g;p=a[0]/b[0];e=a[1]-b[1]
    lhs=p.numerator**14 *160**max(e,0);rhs=p.denominator**14 *160**max(-e,0)
    return f'example : {lhs} <= {rhs} := by decide -- {name}'

# Exact rooted realization counts by canonical multiset of clique groups.
# For a tree T represented by sorted tuple of its child trees, each graph
# representation is a sorted tuple of groups, each group a sorted tuple
# of child graph representations. These recursively encode rooted block graphs.
@lru_cache(None)
def size(T):return 1+sum(map(size,T))
@lru_cache(None)
def realizations(T):
    d=len(T); out=set()
    for p in partitions(list(range(d))):
        if any(len(g)+max(len(T[i]) for i in g)>4 for g in p):continue
        for vals in product(*(realizations(c) for c in T)):
            out.add(tuple(sorted(tuple(sorted(vals[i] for i in g)) for g in p)))
    return frozenset(out)

@lru_cache(None)
def trees(n):
    if n==1:return ((),)
    prev=sorted(t for j in range(1,n) for t in trees(j))
    out=[]
    for d in range(1,4):
        # avoid enumerating every triple of previous trees: recurse by sizes
        for ns in combinations_with_replacement(range(1,n),d):
            if sum(ns)!=n-1:continue
            for ts in product(*(trees(k) for k in ns)):
                out.append(tuple(sorted(ts)))
    return tuple(sorted(set(out)))

def comb(j):return ((),()) if j==1 else ((),comb(j-1))
def grow(T):return tuple(sorted(((),(seed,), (T,))))
seed=tuple(sorted(((),comb(1),comb(2))))

def count_exact(T):
    """Closed forms for child multiplicity, at most three children."""
    ch=tuple(sorted(T)); d=len(ch); a=[count_exact(c) for c in ch]
    if d<2:return a[0] if d else 1
    if d==2:
        k=1+int(max(map(len,ch))<=2)
        return k*(a[0]*(a[0]+1)//2 if ch[0]==ch[1] else a[0]*a[1])
    if len(set(ch))==3:
        k=1+sum(len(ch[i])<=2 and len(ch[j])<=2 for i,j in combinations(range(3),2))+int(max(map(len,ch))<=1)
        return k*a[0]*a[1]*a[2]
    if len(set(ch))==1:
        x=a[0];b=x*(x+1)*(x+2)//6
        return b+int(len(ch[0])<=2)*x*x*(x+1)//2+int(len(ch[0])<=1)*b
    dup=next(t for t,k in Counter(ch).items() if k==2);other=next(t for t in ch if t!=dup)
    x,y=count_exact(dup),count_exact(other);b=x*(x+1)//2
    return y*((1+int(len(dup)<=2)+int(max(len(dup),len(other))<=1))*b+int(max(len(dup),len(other))<=2)*x*x)
count_exact=lru_cache(None)(count_exact)

def main():
    gs=list(guards())
    assert all(le(a,b) for _,a,b in gs)
    print('exact potential guards:',len(gs))
    N=0;max_real=0
    for n in range(1,10):
        for T in trees(n):
            a=count_exact(T);literal=len(realizations(T))
            assert a==literal,(T,a,literal)
            c=C2_OTHER if len(T)==2 and T!=((),()) else C[len(T)]
            assert le((Fraction(a),-n),c)
            N+=1;max_real=max(max_real,a)
    print('literal recursive realization counts:',N,'max',max_real)
    assert size(seed)==10 and count_exact(seed)==32
    T=((),(),())
    for t in range(20):
        assert size(T)==4+14*t and count_exact(T)==3*160**t
        T=grow(T)
    print('asymmetric amplification: 20 steps PASS')
    import sys
    if '--lean' in sys.argv:
        print('import Std\n')
        for g in gs:print(lean_guard(g))
if __name__=='__main__':main()
