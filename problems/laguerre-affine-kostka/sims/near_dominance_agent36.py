#!/usr/bin/env python3
"""Finite diagnostics for the near-dominance reflection proof; not proof premises."""
from functools import lru_cache
from itertools import combinations, permutations
from math import prod

def partitions(n, cap=None):
    if n == 0:
        yield ()
        return
    for i in range(min(n, n if cap is None else cap), 0, -1):
        for p in partitions(n-i, i):
            yield (i,)+p

def slacks(a, mu):
    return tuple(sum(min(p, r) for r in mu)-sum(a[:p]) for p in range(1,len(a)+1))

@lru_cache(maxsize=200000)
def count(mu, a):
    if not mu:
        return int(not any(a))
    if min(a,default=0)<0 or mu[0]>sum(v>0 for v in a):
        return 0
    return sum(count(mu[1:],tuple(sorted((v-(j in S) for j,v in enumerate(a)),reverse=True)))
               for S in combinations(range(len(a)),mu[0]) if all(a[j]>0 for j in S))

def allocations(mu,a):
    if not mu:
        if not any(a): yield ()
        return
    for S in combinations(range(len(a)),mu[0]):
        if not all(a[j]>0 for j in S): continue
        for tail in allocations(mu[1:],tuple(v-(j in S) for j,v in enumerate(a))):
            yield (frozenset(S),)+tail

def bad(A,i):
    s=0
    for p,row in enumerate(A):
        s += int(i in row)-int(i+1 in row)
        if s<0: return p
    return None

def reflected(A,i,p):
    both={i,i+1}
    return tuple(frozenset(row^both) if j<=p and len(row&both)==1 else row for j,row in enumerate(A))

def e(a,r): return sum(prod(t) for t in combinations(a,r))

def check(nmax=11):
    profiles=0; supports=0; matrices=0; swaps=0; splits=0
    for n in range(1,nmax+1):
        ps=list(partitions(n))
        for a in ps:
            if len(a)>7:continue
            w=len(a)
            if w<=1:continue
            ts=[]
            for sig in permutations(range(w)):
                k=tuple(a[i]+sig[i]-i for i in range(w))
                if min(k)<0:continue
                sign=(-1)**sum(sig[i]>sig[j] for i in range(w) for j in range(i+1,w))
                ds=tuple(sum(sig[i]-i for i in range(p)) for p in range(1,w+1))
                ts.append((sig,k,sign,ds))
            for mu in ps:
                if mu[0]>w:continue
                ds=slacks(a,mu)
                if min(ds)<0:continue
                if max(ds)<=1:
                    supports+=1
                    feasible=[(sig,k,sign) for sig,k,sign,sd in ts if all(x<=y for x,y in zip(sd,ds))]
                    for sig,k,sgn in feasible:
                        assert all(abs(i-j)<=1 for i,j in enumerate(sig))
                        assert sgn==(-1)**sum(j==i+1 for i,j in enumerate(sig))
                    for A in allocations(mu,a):
                        matrices+=1
                        bs=[i for i in range(w-1) if bad(A,i) is not None]
                        assert not any(i+1 in bs for i in bs)
                        for i in bs:
                            swaps+=1
                            R=reflected(A,i,bad(A,i))
                            kk=tuple(sum(j in row for row in R) for j in range(w))
                            assert kk==tuple(v+int(j==i)-int(j==i+1) for j,v in enumerate(a))
                            d=0
                            for p,row in enumerate(R):
                                d+=int(i in row)-int(i+1 in row)
                                if d==1:break
                            else:raise AssertionError('missing inverse')
                            assert reflected(R,i,p)==A
                    coeff=[(count(mu,tuple(sorted(k,reverse=True)))*sign,k) for _,k,sign in feasible]
                    for rs in [(),(2,),(3,3),(3,4),(w,w,w),(2,3,w)]:
                        q=sum(c*prod(e(k,r) for r in rs) for c,k in coeff)
                        assert q>=0,(a,mu,rs,q)
                        profiles+=1
                for p in range(1,w):
                    if ds[p-1]!=0:continue
                    splits+=1
                    full=sum(sign*count(mu,tuple(sorted(k,reverse=True)))*prod(1+2*x for x in k) for _,k,sign,_ in ts)
                    def det(b,nu):
                        m=len(b)
                        return sum((-1)**sum(s[i]>s[j] for i in range(m) for j in range(i+1,m))*count(nu,tuple(sorted(k,reverse=True)))*prod(1+2*x for x in k)
                                   for s in permutations(range(m))
                                   for k in [tuple(b[i]+s[i]-i for i in range(m))] if min(k)>=0)
                    assert full==det(a[:p],tuple(min(x,p) for x in mu))*det(a[p:],tuple(x-p for x in mu if x>p))
        print(n,supports,matrices,swaps,profiles,splits,flush=True)
    print('PASS',supports,matrices,swaps,profiles,splits)

if __name__=='__main__':
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 11)
