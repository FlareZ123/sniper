#!/usr/bin/env python3
"""Exact small enumeration and critical-window numerical diagnostics.

Uses the same plane-forest/mark conventions as sparse_marked_skeleton_agent3.
No external dependencies. Numeric diagnostics do not replace the proof.
"""
from collections import Counter
from itertools import combinations
from fractions import Fraction
from math import comb, factorial, fsum, log, log1p, exp, sqrt
from sparse_marked_skeleton_agent3 import forests, W


def generic_count(k, a, c):
    """Unlabelled plane shapes with marked leaves and marked unary vertices."""
    b = k-a
    n2 = b-1-2*c
    e = 2*k-1-a-c
    if b < 1 or min(a,c,n2) < 0:
        return 0
    numerator = factorial(e-1)
    denominator = factorial(b)*factorial(a)*factorial(n2)*factorial(c)
    assert numerator % denominator == 0
    return numerator // denominator


def flatten(f):
    parents = [-1]
    ancestors = [1]
    outdegrees = [len(f)]
    def visit(t,p):
        u=len(parents)
        parents.append(p)
        ancestors.append(ancestors[p] | (1 << u))
        outdegrees.append(len(t))
        for child in t:
            visit(child,u)
    for t in f:
        visit(t,0)
    return parents, ancestors, outdegrees


def indices(mask):
    while mask:
        x=mask & -mask
        yield x.bit_length()-1
        mask ^= x


def replay(max_m=8):
    counts = Counter()
    nforests = nmarksets = 0
    for m in range(1,max_m+1):
        for f in forests(m):
            parents, anc, deg = flatten(f)
            l=deg[1:].count(0)
            nforests += 1
            for markmask in range(2,1 << (m+1),2):
                k=markmask.bit_count()
                keep=1
                for u in indices(markmask): keep |= anc[u]
                nmarksets += 1
                s=keep.bit_count()-1
                child=[0]*(m+1)
                for u in indices(keep ^ 1): child[parents[u]] += 1
                if child[0] != 1: continue
                a=c=0
                ok=True
                for u in indices(keep ^ 1):
                    if markmask & (1<<u):
                        if child[u] == 1: a += 1
                        elif child[u] != 0: ok=False; break
                    else:
                        if child[u] == 3: c += 1
                        elif child[u] not in (1,2): ok=False; break
                if ok: counts[m,l,k,s,a,c] += 1
    checks=0
    for m in range(1,max_m+1):
        for l in range(1,m+1):
            for k in range(1,m+1):
                for a in range(k):
                    b=k-a
                    for c in range((b-1)//2+1):
                        e=2*k-1-a-c
                        shape=generic_count(k,a,c)
                        for s in range(e,m+1):
                            pred=shape*comb(s-1,e-1)*W(m,l,s,b)
                            obs=counts[m,l,k,s,a,c]
                            assert pred==obs, (m,l,k,s,a,c,pred,obs)
                            checks += 1
    print(dict(forests=nforests,mark_sets=nmarksets,exact_generic_coefficients=checks))


def log_w_ratio(m,l,s,b):
    """Log (W_b/W_1)/(l/r)^(b-1) from stable binomial products."""
    r=m-l
    ans=log((m-s+1)/(m-s+b))+log((2*s-2*b+1)/(2*s-1))
    ans+=fsum(log1p(-(s-1-j)/m)-log1p(-(s-1-j)/r)
              for j in range(1,b))
    ans+=fsum(log1p(-(2+i)/l)-log1p((s-1-i)/m) for i in range(b-1))
    rb=b*(m+s-b+1)/((2*s-2*b+1)*(l-b))
    r1=(m+s)/((2*s-1)*(l-1))
    return ans+log1p(rb)-log1p(r1)


def critical_ratio(m,l,k):
    r=m-l
    H=sqrt(m*r/l)
    A=k**1.5/H
    B=k**1.5*H/m
    s=round(H*sqrt(k)); t=s-1; x=s/H
    assert 2*k-1 <= s <= r+1 and k < l
    def delta(i): return (m+l+(2*l-1)*i)/((m-i)*(r+i+2))
    log_R=fsum(log1p(-delta(i)) for i in range(t))
    log_length=fsum(log1p(-j/s) for j in range(1,2*k-1))
    log_mark=-fsum(log1p(-j/m) for j in range(1,k))
    log_ratio=(log_R+x*x+log(H*delta(t)/(2*x))
               +log_w_ratio(m,l,s,k)+log_length+log_mark)
    return A,B,exp(log_ratio),exp(-A-B),log_ratio+A+B


def diagnostics():
    # Near the critical window, vary both boundary directions.
    for ratio in (1/16,1,16):
        for k in (10,30,80,160):
            # r/l approx ratio, k^(3/2)*sqrt(1/l+1/r) approx 1.
            l=round(k**3*(1+1/ratio)); r=round(ratio*l)
            A,B,obs,pred,resid=critical_ratio(l+r,l,k)
            print(f"r/l={ratio:6g} k={k:3d} A={A:.6f} B={B:.6f} "
                  f"central_mass_ratio={obs:.9f} limit={pred:.9f} log_residual={resid:+.6g}")


if __name__ == '__main__':
    replay()
    diagnostics()
