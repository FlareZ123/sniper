#!/usr/bin/env python3
"""Exact diagnostics and face-capacity DP for the isolated-leaf valuation theorem.
No sampling or diagnostic is a premise of the analytic proof.
"""
from fractions import Fraction
from math import gcd
from random import Random
import argparse


def graph(n, edges):
    adj = [[] for _ in range(n)]
    for a, b in edges:
        adj[a].append(b)
        adj[b].append(a)
    return adj


def exponents(weights, edges, rank):
    out = [0]*len(weights)
    for a, b in edges:
        out[a] += 1
    M = sum(weights)
    return [w+M*(rank-1)*(1-d) for w, d in zip(weights, out)]


def face_max(E, edges, R, internal_only=False):
    """Max #good nonzero blocks (or #such blocks meeting original interior).
    Sparse residue DP, worst case O(N R^2) arithmetic operations.
    A zero state is separate from the open positive-component residue.
    """
    adj = graph(len(E), edges)
    arrows = set(edges)
    def visit(v, parent):
        zero = 0
        pos = {(E[v] % R, int(not internal_only or len(adj[v]) > 1)): 0}
        for w in adj[v]:
            if w == parent:
                continue
            wz, wp = visit(w, v)
            closed = max((val+flag for (res, flag), val in wp.items() if res == 0), default=None)
            forward = (v, w) in arrows
            zopts = [wz]
            if not forward and closed is not None:
                zopts.append(closed)
            zero += max(zopts)
            new = {}
            def put(key, val):
                new[key] = max(new.get(key, -1), val)
            for (res, flag), val in pos.items():
                if forward:
                    put((res, flag), val+wz)
                if closed is not None:
                    put((res, flag), val+closed)
                for (cres, cflag), cv in wp.items():
                    put(((res+cres) % R, flag | cflag), val+cv)
            pos = new
        return zero, pos
    zero, pos = visit(0, -1)
    return max([zero]+[val+flag for (res, flag), val in pos.items() if res == 0])


def brute_faces(E, edges, R):
    n = len(E); adj = graph(n, edges); best = best_i = 0
    for mask in range(1 << n):
        if any((mask >> b & 1) and not (mask >> a & 1) for a,b in edges):
            continue
        active = [(a,b) for a,b in edges if (mask >> a & 1) and (mask >> b & 1)]
        for join in range(1 << len(active)):
            parent = list(range(n))
            def root(v):
                while parent[v] != v:
                    v = parent[v]
                return v
            for i,(a,b) in enumerate(active):
                if join >> i & 1:
                    parent[root(a)] = root(b)
            sums = {}; inside = set()
            for v in range(n):
                if mask >> v & 1:
                    q = root(v); sums[q] = sums.get(q, 0)+E[v]
                    if len(adj[v]) > 1:
                        inside.add(q)
            if all(x % R == 0 for x in sums.values()):
                best = max(best, len(sums)); best_i = max(best_i, len(inside))
    return best,best_i


def residue_exponents(E, edges, removed):
    """Cut exponents in T\\removed, plus the removed leaf exponents."""
    adj = graph(len(E), edges); Q = set(removed); exps = [E[v] for v in Q]
    for a,b in edges:
        if a in Q or b in Q:
            continue
        seen={b}|Q; stack=[a]; total=0
        while stack:
            v=stack.pop()
            if v in seen:
                continue
            seen.add(v); total += E[v]; stack += adj[v]
        exps.append(total)
    return exps


def random_tree(rng,n):
    und=[(i,rng.randrange(i)) for i in range(1,n)]
    adj=graph(n,und)
    return [(b,a) if len(adj[a])==1 else (a,b) if len(adj[b])==1 else
            (a,b) if rng.randrange(2) else (b,a) for a,b in und]


def scalar_checks(rng, trials=100000):
    import sympy as sp
    tested=high=three=0
    for _ in range(trials):
        r=rng.randint(1,8); c=rng.randint(3,10); B=r*(c-1)-1
        L=rng.randint(c,1+2*B//r); v=rng.randint(2,30)
        sig=rng.randrange(1,v)
        if gcd(v,sig)!=1:
            continue
        t=B*v+sig
        ell=t+1
        while not sp.isprime(ell):
            ell+=t
        U=ell**rng.randint(1,2)
        qmax=(L-2)//(c-2); q=rng.randrange(qmax+1)
        s=rng.randrange(U//r+1); g1=rng.randrange(min(10,U)+1)
        cap=(v*U-1-r*v*s)//t-g1+q
        if cap<0:
            continue
        g0=max(0, cap-rng.randrange(0,5)) if rng.randrange(2) else rng.randrange(cap+1)
        g2=g0+s-(c-1)*q
        if g2<0:
            continue
        g=g0+g1+g2+q
        mass=r*v*s+t*(g0+g1-q)
        assert 0<=mass<v*U
        if g0+g1<q and mass+U*sig>v*U:
            continue  # geometric lower bound on zero mass excludes this profile
        if c>=4:
            assert r*g<U, (r,c,L,v,sig,ell,U,q,g0,g1,s,g)
            high+=1
        else:
            assert t*(g-1)<=2*v*(U-1)+t*(qmax-1)
            three+=1
        # All scalar half-rounding cases also apply independently of c.
        if t<=2*r*v:
            N=v*(U-1)//t
            assert t*N==v*(U-1)
            assert 2*(g0+g1-q)+s<=2*N
        tested+=1
    return tested,high,three


def exact_H(E, edges):
    """Literal all-order-ideal chain sum, independent of connected families."""
    from sympy.polys.fields import field
    from sympy import QQ, Poly, Symbol
    F,X=field('X',QQ); n=len(E); vals={}; H=F.one
    for mask in range(1,(1<<n)-1):
        if any((mask>>b&1) and not(mask>>a&1) for a,b in edges):
            continue
        e=sum(E[v] for v in range(n) if mask>>v&1)
        if e==0:  # disconnected proper ideals also have nonzero E in this application
            raise AssertionError('zero exponent')
        geom=F.one/(X**e-F.one) if e>0 else X**(-e)/(F.one-X**(-e))
        val=geom*(F.one+sum((vv for mm,vv in vals.items() if mm&mask==mm), F.zero))
        vals[mask]=val; H+=val
    x=Symbol('X')
    P=Poly(H.numer.as_expr(),x,domain=QQ); D=Poly(H.denom.as_expr(),x,domain=QQ)
    lc=D.LC(); P=P.mul_ground(1/lc); D=D.mul_ground(1/lc)
    return P.set_domain('ZZ'),D.set_domain('ZZ')


def valuation(n,ell):
    assert n!=0
    n=abs(int(n)); v=0
    while n%ell==0:
        n//=ell; v+=1
    return v


def multiplicity(P,C):
    d=0
    while True:
        q,r=P.div(C)
        if not r.is_zero:
            return d
        d+=1; P=q


def norm_check(weights,edges,rank,c,ell):
    import sympy as sp
    M=sum(weights); n=len(weights); adj=graph(n,edges)
    leaves=sorted((v for v in range(n) if len(adj[v])==1),key=lambda v:weights[v])
    assert c==len(leaves) or weights[leaves[c-1]]<weights[leaves[c]]
    Q=leaves[:c]; B=(rank-1)*(c-1)-1; K=B*M+sum(weights[v] for v in Q)
    assert 2*B>=(rank-1)*(len(leaves)-1)
    u=valuation(K,ell); assert u>0 and valuation(M,ell)==u
    E=exponents(weights,edges,rank); P,D=exact_H(E,edges)
    x=P.gens[0]; CK=sp.Poly(sp.cyclotomic_poly(K,x),x,domain='ZZ')
    assert multiplicity(D,CK)==1
    res_exps=residue_exponents(E,edges,Q)
    expected=Fraction(0)
    for j in range(1,u+1):
        R=K//ell**j; CR=sp.Poly(sp.cyclotomic_poly(R,x),x,domain='ZZ')
        d=multiplicity(D,CR); e=sum(z%R==0 for z in res_exps)
        w=Fraction(1,ell**j) if j<u else Fraction(1,(ell-1)*ell**(u-1))
        expected+=w*(d-1-e)
        assert d<=face_max(E,edges,R)
        inner=face_max(E,edges,R,True)
        e_leaves=sum(E[v]%R==0 for v in leaves)
        assert e>=e_leaves and d-1-e<=inner-1-(e-e_leaves)
    norm=CK.resultant(P)
    actual=Fraction(valuation(norm,ell),CK.degree())
    assert actual==expected,(weights,edges,rank,c,ell,actual,expected)
    return u


def run(trials, norms):
    rng=Random(75); faces=0
    for _ in range(160):
        n=rng.randint(4,8); edges=random_tree(rng,n); w=[rng.randint(1,10) for _ in range(n)]
        E=exponents(w,edges,rng.randint(2,5)); R=rng.randint(1,20)
        assert brute_faces(E,edges,R)==(face_max(E,edges,R),face_max(E,edges,R,True))
        faces+=1
    tested,high,three=scalar_checks(rng,trials)
    ncount=scales=0
    if norms:
        cases=[
            ([7,2,2,3],[(0,1),(0,2),(0,3)],2,3,7),
            ([4,3,2,2,3],[(0,1),(1,2),(0,3),(0,4)],2,3,7),
            ([3,4,2,2,3],[(1,0),(1,2),(0,3),(0,4)],2,3,7),
            ([11,2,3,3,3],[(0,1),(0,2),(0,3),(0,4)],2,4,11),
            ([6,5,2,3,3,3],[(1,0),(0,2),(0,3),(1,4),(1,5)],2,4,11),
            ([27,2,3,4],[(0,1),(0,2),(0,3)],2,3,3),
            ([1,1,1,1,2],[(0,1),(0,2),(0,3),(0,4)],3,3,3), # strict-gap partial deletion
        ]
        for w,e,r,c,l in cases:
            scales+=norm_check(w,e,r,c,l); ncount+=1
    print(f'PASS face DP/brute={faces} scalar profiles={tested} c>=4={high} c=3={three} literal chain norm={ncount} scales={scales}')

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--trials',type=int,default=100000);ap.add_argument('--skip-norms',action='store_true'); a=ap.parse_args()
    run(a.trials,not a.skip_norms)
