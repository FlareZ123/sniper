"""Exact small-order checks of labelled partition description counting."""
from itertools import combinations
from collections import Counter
from math import factorial,prod,comb

def compositions(n,r):
    if r==1:yield (n,);return
    for k in range(n+1):
        for tail in compositions(n-k,r-1):yield (k,)+tail

def description_count(n,r):
    N=n-r
    if N<0:return 0
    return factorial(n)//factorial(N)*sum(factorial(N)//prod(factorial(m) for m in M)*2**sum(M[i]*M[j] for i in range(r) for j in range(i)) for M in compositions(N,r))

for n in range(1,7):
    edges=list(combinations(range(n),2));alln=Counter();part=Counter();desc=Counter();unique=Counter();overlap=Counter()
    for mask in range(1<<len(edges)):
        N=[1<<i for i in range(n)]
        for k,(i,j) in enumerate(edges):
            if mask>>k&1:N[i]|=1<<j;N[j]|=1<<i
        uniq=set(N);E=[x for x in uniq if not any(y!=x and y&x==y for y in uniq)]
        r=len(E);alln[r]+=1
        assert prod(1 for _ in E)==1
        if any(E[i]&E[j] for i in range(r) for j in range(i)):
            overlap[r]+=1
        else:
            assert sum(x.bit_count() for x in E)==n
            ts=[N.count(e) for e in E];part[r]+=1
            desc[r]+=factorial(r)*prod(ts)
            if all(t==1 for t in ts):unique[r]+=1
    for r in range(1,n+1):
        assert desc[r]==description_count(n,r),(n,r,desc[r],description_count(n,r))
        assert alln[r]==part[r]+overlap[r]
    print(n, 'graphs',sum(alln.values()),'partition',sum(part.values()),'overlap',sum(overlap.values()),'unique-center partition',sum(unique.values()),'description identity exact')
