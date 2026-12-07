#!/usr/bin/env python3
"""Exact finite diagnostics for three-run first-coefficient height crossings.
No external dependencies. The analytic compact-split theorem is independent
of the finite scan; this script does not extrapolate its finite outcomes.
"""
from argparse import ArgumentParser
from math import comb
from itertools import combinations


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def height_cut(s):
    # A53's explicit sufficient region: (h-1)^2 >= 3(s+h) ln(s+1).
    # ln(s+1) <= bit_length(s+1), and the ratio increases with h.
    # h=s is separately covered by the exact central-binomial product.
    k = (s + 1).bit_length()
    lo, hi = 2, s
    while lo < hi:
        h = (lo + hi) // 2
        if (h - 1)**2 >= 3*(s+h)*k:
            hi = h
        else:
            lo = h+1
    return lo


def h_columns(s, cs, f, g, stop):
    # H_1=C(2s,s), then subtract the exact positive increment.
    out = [[] for _ in range(stop+1)]
    for a in range(1, s//2+1):
        b=s-a; z=cs[s]
        for h in range(1, stop+1):
            out[h].append(z)
            if h != stop:
                if h<=a:
                    z -= f[a][h]*(g[b][h]-cs[b])
                if h<=b:
                    z -= f[b][h]*(g[a][h]-cs[a])
        if stop==s:
            assert z == cs[a]*cs[b]
    return out


def tables(N):
    cs=[comb(2*t,t) for t in range(N+1)]
    f=[[] for _ in cs]; g=[[] for _ in cs]
    maxh=max(height_cut(s) for s in range(4,N+1))
    for t in range(1,N+1):
        f[t]=[0]
        if t:
            v=cs[t]*t//(2*(2*t-1))
            for i in range(1,min(t,maxh)+1):
                f[t].append(v)
                if i<t:
                    v=v*(t-i)//(2*t-i-1)
        g[t]=[cs[t]]
        v=cs[t]
        for i in range(1,min(N-t,maxh)+1):
            v=v*(2*t+i)//(t+i)
            g[t].append(v)
    return cs,f,g


def P(s,t,h):
    # Positions of the t-th marked element in a size-s subset of [2s].
    return sum(C(j-1,t-1)*C(2*s-j,s-t) for j in range(t,2*t-h+1))


def P_boundary(s,t,h):
    # Difference P(s,t,h)-P(s,t+1,h) by inspecting two new positions.
    a=t; b=s-t
    return C(2*a-h,a)*C(2*b+h-2,b)-C(2*a-h,a-1)*C(2*b+h-2,b-1)


def verify_boundary(s, cols):
    count=0
    for h in range(2,len(cols)):
        for a in range(1,s//2+1):
            b=s-a
            B=comb(2*a,a)*comb(2*b,b)
            S=comb(2*b,b)*C(2*a-h,a)+comb(2*a,a)*C(2*b-h,b)
            assert cols[h][a-1]==B+P(s,a,h)+P(s,b,h)-S
            if a==s//2:
                continue
            d=b-a-1
            pos=P_boundary(s,a,h)-P_boundary(s,b-1,h)
            assert pos==P(s,a,h)-P(s,a+1,h)+P(s,b,h)-P(s,b-1,h)
            # Exact two-boundary product expression, no rational arithmetic.
            l=C(2*a-h,a-1)*C(2*b+h-2,b-1)
            m=C(2*b-h-2,b-2)*C(2*a+h,a)
            ab=a*b; ap=(a+1)*(b-1)
            assert pos*ab*ap==(h-1)*((h-d)*m*ab-(h+d)*l*ap)
            B2=comb(2*a+2,a+1)*comb(2*b-2,b-1)
            S2=comb(2*b-2,b-1)*C(2*a+2-h,a+1)+comb(2*a+2,a+1)*C(2*b-2-h,b-1)
            assert cols[h][a-1]-cols[h][a]==B-B2+pos-S+S2
            count+=1
    return count


def literal_words():
    n=0
    for s in range(2,9):
        words=list(combinations(range(1,2*s+1),s))
        for t in range(1,s):
            for h in range(1,s+1):
                assert P(s,t,h)==sum(w[t-1]<=2*t-h for w in words)
                n+=1
    return n


def scan(N, boundary_n):
    cs,f,g=tables(N)
    pairs=height_columns=boundary_checks=0
    for s in range(4,N+1):
        m=s//2; stop=height_cut(s)
        cols=h_columns(s,cs,f,g,stop)
        if s<=boundary_n:
            boundary_checks+=verify_boundary(s,cols)
        assert all(cols[2][a]<cols[2][a+1] for a in range(m-1)), (s,2)
        prior=[0]*m
        allmask=(1<<m)-1
        for h in range(2,stop+1):
            order=sorted(range(m),key=cols[h].__getitem__)
            assert all(cols[h][x]<cols[h][y] for x,y in zip(order,order[1:])), ('collision',s,h)
            seen=0
            for a in order:
                larger=allmask ^ ((1<<(a+1))-1)
                now=seen & larger  # exactly c>a with H(a)>H(c)
                assert prior[a]&~now==0, ('sign reversal',s,h,a+1)
                prior[a]=now
                seen|=1<<a
            height_columns+=1
        assert all(prior[a]==(allmask ^ ((1<<(a+1))-1)) for a in range(m)), (s,stop)
        pairs+=m*(m-1)//2
        if s%100==0:print('checked through',s,flush=True)
    print('PASS',N,'outer totals;',pairs,'unordered split pairs;',height_columns,'exact height columns;',boundary_checks,'boundary identities;',literal_words(),'literal subset comparisons')


if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--max-s',type=int,default=300);p.add_argument('--boundary-s',type=int,default=40)
    args=p.parse_args();assert args.max_s>=4
    scan(args.max_s,args.boundary_s)
