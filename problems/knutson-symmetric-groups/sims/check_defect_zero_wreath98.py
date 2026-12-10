#!/usr/bin/env python3
"""Exact whole-character-table verification of common-envelope closure.

Uses geometric Murnaghan--Nakayama and Jacobi--Trudi from check_knutson98.py.
Checks every p-local irreducible coefficient (not merely supported zeros)
in examples, including two levels of wreath products.  These finite checks
supplement the general cost-filtered tensor proof.
"""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import factorial, prod, lcm
from check_knutson98 import (partitions, border_strips, char, eval_inverse,
    multipartitions, val_p, primes)

class Table:
    def __init__(self, name, order, orders, sizes, chars):
        self.name, self.order = name, order
        self.orders, self.sizes, self.chars = tuple(orders), tuple(sizes), tuple(map(tuple, chars))
        self.degrees = tuple(row[0] for row in self.chars)
        assert self.orders[0] == 1 and self.sizes[0] == 1
        assert sum(self.sizes) == order
        assert len(self.chars) == len(self.sizes)
        assert sum(d*d for d in self.degrees) == order
        assert all(order % d == 0 for d in self.degrees)
        # Full row orthogonality using actual class sizes.
        for i,row in enumerate(self.chars):
            for j in range(i+1):
                assert sum(s*x*y for s,x,y in zip(self.sizes,row,self.chars[j])) == order*(i==j)

    def regular(self,p):
        a=val_p(self.order,p)
        return (Q(p**a),)+(Q(0),)*(len(self.sizes)-1)

    def coeffs(self, values):
        return tuple(sum(s*x*y for s,x,y in zip(self.sizes,row,values))/self.order for row in self.chars)


def symmetric(n):
    cs=sorted(partitions(n)) # identity first
    order=factorial(n)
    z=[prod(r**m*factorial(m) for r,m in Counter(mu).items()) for mu in cs]
    return Table(f'S{n}',order,[lcm(*mu) for mu in cs],[order//x for x in z],
                 [[char(lam,mu) for mu in cs] for lam in partitions(n)]),cs

S3,S3CS=symmetric(3)
Q8=Table('Q8',8,[1,2,4,4,4],[1,1,2,2,2],
         [[1,1,1,1,1],[1,1,1,-1,-1],[1,1,-1,1,-1],
          [1,1,-1,-1,1],[2,-2,0,0,0]])


def check_env(T,p,env):
    a=val_p(T.order,p)
    assert len(env)==a+1
    count=0
    for C,B in enumerate(env):
        assert B[0]==p**C
        coeffs=T.coeffs(B)
        assert all(x.denominator%p!=0 for x in coeffs),(T.name,p,C,coeffs)
        for d,row in zip(T.degrees,T.chars):
            if a-val_p(d,p)>C: continue
            for i,(o,x) in enumerate(zip(T.orders,row)):
                if o>1 and o==p**val_p(o,p) and x:
                    assert B[i]==0,(T.name,p,C,d,i,B[i])
                    count+=1
    return count


def sym_env(T,cs,p):
    return [tuple(eval_inverse(sum(cs[0]),p**h,p,mu) for mu in cs)
            for h in range(val_p(T.order,p)+1)]


def q8_env(p):
    if p!=2:return [Q8.regular(p)]
    return [tuple(Q(1) for _ in Q8.sizes),tuple(Q(2) for _ in Q8.sizes),
            tuple(Q(2+x) for x in Q8.chars[-1]),Q8.regular(p)]


def wreath(A,n):
    @lru_cache(None)
    def classes(k,lower):
        if k==0:return ((),)
        return tuple(((r,c),)+tail for r in range(1,k+1) for c in range(len(A.sizes))
                     if (r,c)>=lower for tail in classes(k-r,(r,c)))
    cs=classes(n,(1,0))
    order=A.order**n*factorial(n)
    z=[prod((r*(A.order//A.sizes[c]))**m*factorial(m)
            for (r,c),m in Counter(mu).items()) for mu in cs]
    assert all(order%v==0 for v in z)
    @lru_cache(None)
    def wchar(lams,mu):
        if not mu:return int(all(not lam for lam in lams))
        r,c=mu[0]
        ans=0
        for i,lam in enumerate(lams):
            x=A.chars[i][c]
            if x:
                for sub,sgn in border_strips(lam,r):
                    ans+=x*sgn*wchar(lams[:i]+(sub,)+lams[i+1:],mu[1:])
        return ans
    ls=multipartitions(n,len(A.chars))
    rows=[tuple(wchar(lams,mu) for mu in cs) for lams in ls]
    T=Table(f'{A.name} wr S{n}',order,[lcm(*(r*A.orders[c] for r,c in mu)) for mu in cs],
            [order//v for v in z],rows)
    return T,cs


def closure(A,n,p,env,cs):
    a=val_p(A.order,p); hmax=val_p(factorial(n),p); bmax=n*a
    Tj=[env[0]]+[tuple(x-p*y for x,y in zip(env[j],env[j-1])) for j in range(1,a+1)]
    vals=[[] for C in range(hmax+bmax+1)]
    for mu in cs:
        perm=tuple(sorted((r for r,c in mu),reverse=True))
        f=[eval_inverse(n,p**h,p,perm)/p**h for h in range(hmax+1)]
        delta=[f[0]]+[f[h]-f[h-1] for h in range(1,hmax+1)]
        # Each fixed color assignment is constant on cycles. Tensor-extension
        # trace on a cycle is T_j(product), NOT T_j(product)^r.
        q=[Q(1)]+[Q(0)]*bmax
        for r,c in mu:
            new=[Q(0)]*(bmax+1)
            for b,x in enumerate(q):
                if not x:continue
                for j in range(a+1):
                    if b+r*j<=bmax:new[b+r*j]+=x*Tj[j][c]/p**(r*j)
            q=new
        total=Q(0)
        for C in range(hmax+bmax+1):
            total+=sum(delta[h]*q[C-h] for h in range(hmax+1) if 0<=C-h<=bmax)
            vals[C].append(p**C*total)
    return list(map(tuple,vals))


def run(A,envfun,nlist,repeat=False):
    total=0; chars=0; coeffs=0
    for n in nlist:
        W,cs=wreath(A,n)
        all_env={}
        for p in primes(max(n,A.order)):
            if W.order%p:continue
            e=envfun(p)
            check_env(A,p,e)
            E=closure(A,n,p,e,cs)
            count=check_env(W,p,E)
            total+=count; coeffs+=len(E)*len(W.chars)
            all_env[p]=E
        chars+=len(W.chars)
        print('PASS',W.name,'classes',len(cs),'order',W.order,flush=True)
        if repeat and n==2:
            WW,cc=wreath(W,2)
            for p,E in all_env.items():
                EE=closure(W,2,p,E,cc)
                total+=check_env(WW,p,EE);coeffs+=len(EE)*len(WW.chars)
            chars+=len(WW.chars)
            print('PASS',WW.name,'classes',len(cc),'order',WW.order,flush=True)
    return total,chars,coeffs


def main():
    S4,S4CS=symmetric(4); S5,S5CS=symmetric(5)
    suites=[(S3,lambda p:sym_env(S3,S3CS,p),range(1,6),True),
            (Q8,q8_env,range(1,4),True),
            (S4,lambda p:sym_env(S4,S4CS,p),range(1,4),False),
            (S5,lambda p:sym_env(S5,S5CS,p),range(1,4),False)]
    ans=[run(*s) for s in suites]
    print('PASS supported nonidentity threshold zeros:',sum(x[0] for x in ans))
    print('PASS full character table rows:',sum(x[1] for x in ans))
    print('PASS exact p-local irreducible coefficients:',sum(x[2] for x in ans))

if __name__=='__main__':main()
