#!/usr/bin/env python3
"""Exact diagnostics for the endpoint-slack reflection theorem.
All computations are integers; no finite test is a proof premise.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, permutations, product
from math import prod
import argparse


def partitions(n, cap):
    if n == 0:
        yield ()
    else:
        for a in range(min(n, cap), 1-1, -1):
            for b in partitions(n-a, a):
                yield (a,)+b


@lru_cache(None)
def alloc(mu, k):
    if any(v < 0 for v in k) or sum(mu) != sum(k):
        return 0
    k = tuple(sorted(k, reverse=True))
    if not mu:
        return int(not any(k))
    if mu[0] > len(k) or k[0] > len(mu):
        return 0
    total = 0
    for s in combinations(range(len(k)), mu[0]):
        if all(k[i] > 0 for i in s):
            b = tuple(sorted((v-(i in s) for i,v in enumerate(k)), reverse=True))
            total += alloc(mu[1:], b)
    return total


def E(k, j):
    if any(v < 0 for v in k):
        return 0
    return sum(prod(s) for s in combinations(k,j))


def W(k, rho):
    return prod(E(k,j) for j in rho)


def slacks(a, mu):
    return tuple(sum(min(i,x) for x in mu)-sum(a[:i]) for i in range(1,len(a)))


def local(nmax):
    cases = comparisons = 0
    profiles = [()]+[(j,) for j in range(4)]+list(combinations_with_replacement(range(2,4),2))+[(3,)*4,(2,3,2,3)]
    for N in range(3,nmax+1):
        for r in range(1,N//3+1):
            for q in range(r,(N-r)//2+1):
                p=N-q-r; A=(p,q,r)
                E1=(p+1,q-1,r); F=(p,q+1,r-1); B=(p+1,q+1,r-2); C=(p+2,q-1,r-1)
                for mu in partitions(N,3):
                    d=slacks(A,mu)
                    if min(d)<0 or not alloc(mu,A):
                        continue
                    ce,cf,cb,cc=(alloc(mu,k) for k in (E1,F,B,C))
                    if d[1]<=1:
                        cases+=1
                        for rho in profiles:
                            wa,we,wf,wc=map(lambda k:W(k,rho),(A,E1,F,C))
                            t=cc*wc; b=cf*wf
                            assert 0<=t<=cc*we and 0<=b-t<=cf*wa-cc*we,(A,mu,rho,'left')
                            comparisons+=1
                    if d[0]<=1:
                        cases+=1
                        for rho in profiles:
                            wa,we,wf,wb=map(lambda k:W(k,rho),(A,E1,F,B))
                            t=cb*wb; b=ce*we
                            assert 0<=t<=cb*wf and 0<=b-t<=ce*wa-cb*wf,(A,mu,rho,'right')
                            comparisons+=1
    return cases,comparisons


@lru_cache(None)
def perm_data(w):
    out=[]
    for s in permutations(range(w)):
        ds=tuple(s[i]-i for i in range(w))
        D=tuple(sum(ds[:i]) for i in range(1,w))
        sign=(-1)**sum(s[i]>s[j] for i in range(w) for j in range(i+1,w))
        out.append((ds,D,sign))
    return out


def eligible(a,d):
    if min(d,default=0)<0:
        return False
    cuts=[0]+[i+1 for i,x in enumerate(d) if x==0]+[len(a)]
    for l,r in zip(cuts,cuts[1:]):
        b=d[l:r-1]
        if r-l<=3:
            continue
        if any(x>1 for x in b[1:-1]):
            return False
        if r-l==4 and b[0]>1 and b[-1]>1:
            return False
    return True


def global_check(nmax, wmax):
    cases=high=checks=0
    for N in range(4,nmax+1):
        for a in partitions(N,N):
            w=len(a)
            if not 4<=w<=wmax:
                continue
            for mu in partitions(N,w):
                d=slacks(a,mu)
                if not eligible(a,d) or not any(x>1 for x in d):
                    continue
                if not alloc(mu,a):
                    continue
                # Exclude cases that only have high slack in blocks of width <=3.
                cuts=[0]+[i+1 for i,x in enumerate(d) if x==0]+[w]
                if not any(r-l>=4 and max(d[l:r-1])>1 for l,r in zip(cuts,cuts[1:])):
                    continue
                cases+=1
                if len(cuts)==2 and d[0]>1 and d[-1]>1:
                    high+=1
                terms=[]
                for ds,D,sign in perm_data(w):
                    if any(x>y for x,y in zip(D,d)):
                        continue
                    k=tuple(x+y for x,y in zip(a,ds))
                    c=alloc(mu,k)
                    if c:
                        terms.append((sign*c,k))
                profiles=[()]+[(j,) for j in range(2,w+1)]+list(combinations_with_replacement(range(3,w+1),2))+[(w,)*3,(3,w,3)]
                for rho in profiles:
                    z=sum(c*W(k,rho) for c,k in terms)
                    assert z>=0,(a,mu,d,rho,z)
                    checks+=1
    return cases,high,checks


if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--local-max',type=int,default=24); p.add_argument('--global-max',type=int,default=18); p.add_argument('--width-max',type=int,default=7)
    a=p.parse_args()
    print('local endpoint cases, exact mark capacity comparisons:',local(a.local_max),flush=True)
    print('eligible higher-width cases, two-high unsplit cases, exact determinant profiles:',global_check(a.global_max,a.width_max),flush=True)
    print('PASS',flush=True)
