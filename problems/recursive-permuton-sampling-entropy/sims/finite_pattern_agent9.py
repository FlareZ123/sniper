#!/usr/bin/env python3
"""Exact pattern probabilities for a deterministic equal-weight recursive skeleton.
Independent recurrence via induced skeletons and positive compositions.
q_n(p)=P_n(p)/n!, stored as integer weights with one common denominator per n.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from functools import lru_cache
from math import factorial, lcm, prod
from fractions import Fraction

def standardize(p):
    ranks={x:i for i,x in enumerate(sorted(p))}
    return tuple(ranks[x] for x in p)

@lru_cache(None)
def compositions(n,k):
    if k==1:return ((n,),) if n>=1 else ()
    return tuple((i,)+p for i in range(1,n-k+2) for p in compositions(n-i,k-1))

def induced(sigma,n):
    return Counter(standardize(p) for p in combinations(sigma,n))

def inflate(sigma,blocks):
    ns=[len(p) for p in blocks];o=[0]*len(ns);off=0
    for i in sorted(range(len(ns)),key=lambda i:sigma[i]):o[i]=off;off+=ns[i]
    return tuple(v+o[i] for i,p in enumerate(blocks) for v in p)

def laws(sigma,N,verbose=False):
    d=len(sigma);assert sorted(sigma)==list(range(d))
    C={k:induced(sigma,k) for k in range(2,min(N,d)+1)}
    D=[1,1];W=[{():1},{(0,):1}]
    for n in range(2,N+1):
        cps=[(k,ns,prod(D[j] for j in ns)) for k in range(2,min(n,d)+1) for ns in compositions(n,k)]
        den=lcm(*(x[2] for x in cps));D.append(den*(d**n-d));w=defaultdict(int)
        for k,ns,cden in cps:
            for al,mul in C[k].items():
                scale=den//cden*mul
                for items in product(*(W[j].items() for j in ns)):
                    p=inflate(al,tuple(x[0] for x in items))
                    w[p]+=scale*prod(x[1] for x in items)
        assert factorial(n)*sum(w.values())==D[n]
        W.append(dict(w))
        if verbose:print(n,len(w),len(set(w.values())),D[n].bit_length(),flush=True)
    return D,W

def verify_rectangular(m,b,N=5):
    from transpose20_agent9 import law,perms
    sigma=tuple(i%b*m+i//b for i in range(m*b));D,W=laws(sigma,N)
    pr=law(m,b)
    for n in range(1,N+1):
        assert all(Fraction(factorial(n)*W[n].get(p,0),D[n])==pr[p] for p in perms(n))
    print('Independent induced-skeleton recurrence matches every exact rectangular pattern probability through n='+str(N))

if __name__=='__main__':
    verify_rectangular(4,5);verify_rectangular(5,4)
