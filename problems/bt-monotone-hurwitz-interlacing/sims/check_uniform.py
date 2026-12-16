"""Exact recurrence and high-genus sign brackets for the b,t-Hurwitz theorem.
A/q is alpha=b+1. N(G,mu)=prod(mu_i) H_{G/2,n}/alpha^(n-1).
scaled(G,mu)=q^G N(G,mu), an integer t-polynomial (ascending coefficients).
The recurrence is Corollary 4.16 of Coulter--Do arXiv:2506.04002v1,
after the normalization proved in the accompanying manuscript.
No floating point root tests are used by this checker.
"""
from functools import lru_cache
from fractions import Fraction as Q
from math import prod, factorial


def partitions(n, m=1):
    if n == 0:
        yield ()
    for i in range(m, n+1):
        for p in partitions(n-i, i):
            yield (i,) + p


def recurrence(A, q):
    @lru_cache(None)
    def scaled(G, mu):
        if G < 0:
            return (0,)
        if mu == (1,) and G == 0:
            return (1,)
        m, *rest = mu
        S = tuple(rest)
        P = [0]*sum(mu)
        def add(B, c=1):
            for i, x in enumerate(B):
                P[i] += c*x
        for i, s in enumerate(S):
            add(scaled(G, tuple(sorted((m+s,)+S[:i]+S[i+1:]))), s)
        for a in range(1, m):
            z = m-a
            if G >= 2:
                add(scaled(G-2, tuple(sorted((a,z)+S))), A*q)
            for mask in range(1<<len(S)):
                L = tuple(s for i,s in enumerate(S) if mask>>i&1)
                R = tuple(s for i,s in enumerate(S) if not mask>>i&1)
                for h in range(G+1):
                    B = scaled(h, tuple(sorted((a,)+L)))
                    C = scaled(G-h, tuple(sorted((z,)+R)))
                    for i,x in enumerate(B):
                        for j,y in enumerate(C):
                            P[i+j] += x*y
        if G and m > 1:
            add(scaled(G-1,mu), (A-q)*(m-1))
        if m > 1:
            B = scaled(G, tuple(sorted((m-1,)+S)))
            add(B,-1)
            add((0,)+B)
        return tuple(P)
    return scaled


def eval_poly(P,x):
    a=0
    for p in reversed(P):
        a=a*x+p
    return a


def leading(alpha,G,d):
    D=d-1
    if alpha == -1:
        # L_G(-1) = (-1)^G [D+G-sum_{j=2}^D (j+1)/(j-1)]/(D-1)!
        return (-1)**G*(D+G-sum((Q(j+1,j-1) for j in range(2,D+1)),Q(0)))/factorial(D-1)
    if alpha == 0:
        return Q((-1)**G, factorial(D))
    return (alpha**(D+G)/prod(1+j*alpha for j in range(1,D+1))
            + (-1)**G/prod(alpha+j for j in range(1,D+1)))


def root_intervals(d,eps):
    D=d-1
    return [(Q(j-D,j)-eps,Q(j-D,j)+eps) for j in range(1,D)]


def leading_poly(d):
    D=d-1
    P=[Q(0),Q(1)]
    for j in range(1,D):
        R=[Q(0)]*(len(P)+1)
        for i,p in enumerate(P):
            R[i]+=p
            R[i+1]+=p*Q(j,D-j)
        P=R
    return P


def main():
    # Adjacent degrees have distinct negative limiting roots. Use one epsilon
    # smaller than one-quarter of every relevant pairwise separation.
    maxd=7
    seps=[]
    for d in range(2,maxd):
        roots=sorted({Q(j-d+1,j) for j in range(1,d)}|{Q(j-d,j) for j in range(1,d+1)})
        seps.extend(y-x for x,y in zip(roots,roots[1:]))
    eps=min(seps)/4
    m=10**30
    params=[(-1,1),(-m+1,m),(-m//2,m),(0,1),(1,m),(1,3),
            (m-1,m),(1,1),(-3,4),(3,4)]
    ncases=0
    for A,q in params:
        F=recurrence(A,q)
        alpha=Q(A,q)
        for G in [64,65]:
            if alpha==1 and G%2:continue
            for d in range(2,maxd+1):
                for mu in partitions(d):
                    P=F(G,mu)
                    assert len(P)==d and P[0]==0 and P[-1]!=0
                    for a,b in root_intervals(d,eps):
                        assert eval_poly(P,a)*eval_poly(P,b)<0,(A,q,G,mu,a,b)
                    # exact dominant amplitude except interior negative rational
                    # values at which the row pole is not separated from a low pole
                    if all(1+j*alpha!=0 for j in range(1,d)) or alpha==-1:
                        L=leading(alpha,G,d)
                        r=d+G-2+len(mu)
                        T=leading_poly(d)
                        scale=q**G*(d-1)**r*L
                        assert L!=0 and max(abs(Q(p)/scale-v) for p,v in zip(P,T))<Q(1,10),(A,q,G,mu)
                    ncases+=1
        F.cache_clear()
    # exact parameter duality, including negative alpha, and small tables
    duals=0
    for A,q in [(2,1),(1,3),(-2,1),(-2,3)]:
        F=recurrence(A,q)
        B,s=(q,A) if A>0 else (-q,-A)
        J=recurrence(B,s)
        for d in range(2,7):
            for mu in partitions(d):
                for G in range(8):
                    P=F(G,mu); R=J(G,mu)
                    assert tuple(Q(v,s**G) for v in R)==tuple((-1)**G*Q(q,A)**G*Q(v,q**G) for v in P)
                    duals+=1
    assert recurrence(2,1)(0,(4,))==(0,1,3,1)
    assert recurrence(2,1)(1,(4,))==(0,6,17,6)
    assert recurrence(2,1)(2,(2,))==(0,3)
    print('PASS exact high-genus root brackets:',ncases,'parameter duality:',duals,'epsilon:',eps)


if __name__=='__main__':main()
