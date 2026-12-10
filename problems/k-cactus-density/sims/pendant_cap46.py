#!/usr/bin/env python3
"""Exact anchored path counts for clique-plus-pendant and disjoint matching caps.
No external dependencies.  Counts include the empty anchored word until -1.
"""
from functools import lru_cache
from math import comb, factorial, prod
import argparse
import sys


def fall(n, k):
    if n < k or k < 0: return 0
    return prod(range(n-k+1,n+1))


def u_sequence(k, bmax):
    """U_k(b) = sum_j C(k,j)(b)_j, b >= 0."""
    seq=[1]
    prev=0
    for b in range(bmax):
        prev, cur = seq[-1], (k+1-b)*seq[-1] + b*prev
        seq.append(cur)
    return seq


def pendant_forced(h, A, eps, eta, j):
    """Paths in base independent-clique graph containing j fixed internal
    pendant pairs, and the indicated forced boundary pairs.  Internal core h,
    internal outside A, original boundary types C,O.  eps forces x-W, eta Z-y.
    """
    K=h-eta; V=A-eps; a=1-eps+eta
    if not (0 <= j <= min(K,V)): return 0
    bmax=V+1-a-j
    if bmax<0: return 0
    U=u_sequence(K-j,bmax)
    ans=0; falling=1
    for l in range(j,V+1):
        g=l+1-a-j
        if g>=0:
            ans += falling*fall(2*l+1-a-j,j)*U[g]
        if l<V: falling *= V-l
    return ans


def pendant_signed(h,A,m):
    assert 2<=m<=h and A>=m-1
    ans=0
    for eps in range(2):
        for eta in range(2):
            for j in range(m-1):
                ans += (-1)**(eps+eta+j)*comb(m-2,j)*pendant_forced(h,A,eps,eta,j)
    return ans-1


def pendant_positive(h,A,m):
    """Positive deletion recurrence by paired endpoint state.  A matched
    label can be untouched, only core remaining, only outside remaining,
    or both removed. Last type 0=start, 1=core, 2=outside, 3=core with
    remaining mate, 4=outside with remaining mate, 5=distinguished core Z.
    """
    assert 2<=m<=h and A>=m-1
    @lru_cache(None)
    def go(i,c,o,u,v,w,z,last):
        # Stop exactly when the last vertex is not the forbidden mate of y.
        ans=int(last!=5)
        if last in (2,4):
            if i: ans+=i*go(i-1,c,o+1,u,v,w,z,3)
            if c>int(last==4): ans+=(c-int(last==4))*go(i,c-1,o,u,v,w,z,1)
            if u: ans+=u*go(i,c,o,u-1,v,w,z,1)
            if z: ans+=go(i,c,o,u,v,w,0,5)
        if i: ans+=i*go(i-1,c+1,o,u,v,w,z,4)
        if o>int(last==3): ans+=(o-int(last==3))*go(i,c,o-1,u,v,w,z,2)
        if v: ans+=v*go(i,c,o,u,v-1,w,z,2)
        if w and last!=0: ans+=go(i,c,o,u,v,0,z,2)
        return ans
    return go(m-2,0,0,h-m+1,A-m+1,1,1,0)-1


def disjoint_count(h,A,m):
    """A18 positive coefficient formula for core--matched endpoint anchor."""
    assert 1<=m<=h and A>=2*m-1
    u=A-2*m+1; v=m-1
    U=u_sequence(h,A)
    # Coefficients q_j of (1+x)^u(1+x^2)^v. Multiplication by x.
    qm2=qm1=0; q=1; fac=1; ans=0
    for j in range(A):
        fac*=j+1
        ans+=q*fac*U[j+1]
        if j==A-1: break
        numerator=(u-j)*q+(2*v-j+1)*qm1+(u+2*v-j+2)*qm2
        assert numerator%(j+1)==0
        qm2,qm1,q=qm1,q,numerator//(j+1)
        assert q>=0
    return ans-1


def literal(n, deleted, x, y):
    banned={tuple(sorted(e)) for e in deleted}
    assert tuple(sorted((x,y))) not in banned
    adj=[sum(1<<j for j in range(n) if i!=j and tuple(sorted((i,j))) not in banned) for i in range(n)]
    @lru_cache(None)
    def go(last, left):
        ans=int(bool(adj[last] & (1<<y)))
        avail=adj[last] & left
        while avail:
            bit=avail&-avail; avail-=bit
            ans+=go(bit.bit_length()-1,left^bit)
        return ans
    return go(x,((1<<n)-1) ^ (1<<x) ^ (1<<y))-1


def test():
    count=0
    for h in range(2,7):
        for m in range(2,h+1):
            for A in range(m-1, min(13-h,2*m+3)):
                n=h+A+2; t=h+1
                clique=[(i,j) for i in range(t) for j in range(i+1,t)]
                pendant=clique+[(i,t+i) for i in range(m)]
                # anchor marked core 0, leaf of marked core 1
                brute=literal(n,pendant,0,t+1)
                pp=pendant_positive(h,A,m); ps=pendant_signed(h,A,m)
                assert brute==pp==ps,(h,A,m,brute,pp,ps)
                if A>=2*m-1:
                    disjoint=clique+[(t+2*i,t+2*i+1) for i in range(m)]
                    brute_d=literal(n,disjoint,0,t)
                    dc=disjoint_count(h,A,m)
                    assert brute_d==dc,(h,A,m,brute_d,dc)
                count+=1
    print('literal pendant / positive / sieve and feasible disjoint cases:',count,'PASS')
    # U recurrence independently against defining sum.
    for K in range(20):
        U=u_sequence(K,100)
        assert all(v==sum(comb(K,j)*fall(b,j) for j in range(K+1)) for b,v in enumerate(U))
    print('U recurrence: 2020 exact checks PASS')


def compare(h,m,n):
    A=n-h-2
    p=pendant_signed(h,A,m); d=disjoint_count(h,A,m)
    sign=(p>d)-(p<d)
    K=n-(2*h-1)*m
    print('h,m,n,K,exact P-D sign,predicted',h,m,n,K,sign,1 if K>=4 else -1)
    return sign


def cutoff_test():
    count=0
    for h in range(5,31):
        for m in range(2,h+1):
            for k in (3,4):
                n=(2*h-1)*m+k
                r=h*(h+1)//2+m
                if n< h+1+2*m or not (0<2*r-n<=6*h): continue
                p=pendant_signed(h,n-h-2,m)
                d=disjoint_count(h,n-h-2,m)
                assert ((p>d)-(p<d)) == (1 if k==4 else -1),(h,m,n,k)
                count+=1
    print('cutoff-neighbor below-barrier cases:',count,'PASS')


if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--test',action='store_true'); ap.add_argument('--compare',nargs=3,type=int,metavar=('H','M','N'))
    ap.add_argument('--cutoff-test',action='store_true')
    args=ap.parse_args()
    if args.test: test()
    elif args.cutoff_test: cutoff_test()
    elif args.compare: compare(*args.compare)
    else: ap.print_help()
