#!/usr/bin/env python3
"""Independent exact diagnostics for insertion/deletion and entropy bounds.
All arithmetic exact. The finite family is a diagnostic, not a census of all
integral tables or a substitute for the analytic proof.
"""
from bisect import bisect_right
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import comb


def table(weights):
    w = (0,) + tuple(weights)
    return tuple(tuple(bisect_right(w, x+y)-1 for y in w) for x in w)


def associative(t):
    return all(t[t[a][b]][c] == t[a][t[b][c]]
               for a in range(1,len(t)) for b in range(1,len(t))
               for c in range(1,len(t)))


def strict_outputs(t):
    return {t[i][j] for i in range(1,len(t)) for j in range(1,len(t))
            if t[i][j] > max(i,j)}


def delete(t, r):
    indices = [i for i in range(len(t)) if i != r]
    return tuple(tuple(t[i][j] - (t[i][j] >= r) for j in indices)
                 for i in indices)


def generic(a):
    n = len(a)
    B = 16
    D = 1000*B**n
    return tuple(x*D + D//100 + B**i for i,x in enumerate(a))


def criticals(w):
    n = len(w)
    # Doubled critical values; this avoids rational arithmetic in the replay.
    c = [2*x for x in w] + [x for x in w]
    c += [2*(x+y) for x,y in combinations_with_replacement(w,2)]
    c += [2*(y-x) for x,y in combinations(w,2)]
    assert len(c) == n*n+2*n == len(set(c))
    return sorted(c)


def insertion_check(base, rep):
    w = generic(rep)
    assert table(w) == base
    c = criticals(w)
    ds = strict_outputs(base)
    # All good pairs of strict output ranks, not merely the close pairs.
    good = {2*(w[k-1]-w[j-1]) for j,k in combinations(sorted(ds),2)
            if not (2*w[j-1] < w[k-1] < 3*w[j-1])}
    assert len(good) >= comb(len(ds),2) - len(ds)**2//4
    # Midpoints of critical intervals represented at scale 4.
    endpoints = [0]+c+[c[-1]+4]
    records = []
    for a,b in zip(endpoints,endpoints[1:]):
        x = a+b
        values = sorted([4*y for y in w]+[x])
        r = values.index(x)+1
        t = table(values)
        assert delete(t,r) == base
        records.append((t,r,associative(t)))
    assert len({(t,r) for t,r,_ in records}) == len(records)
    for k,e in enumerate(c):
        if e in good:
            assert not (records[k][2] and records[k+1][2])
    bad = {(t,r) for t,r,ok in records if not ok}
    assert 2*len(bad) >= len(good)
    return bad, len(good), len(records)


def plane_partition_counts():
    # Independent recursive enumeration of monotone triangular arrays.
    def tri(g,d):
        cells = [(i,j) for i in range(g) for j in range(i,g)]
        vals = {}
        def visit(p):
            if p==len(cells): return 1
            i,j=cells[p]
            lo=max(vals.get((i-1,j),0), vals.get((i,j-1),0) if j>i else vals.get((i-1,i),0))
            ans=0
            for v in range(lo,d+1):
                vals[i,j]=v
                ans+=visit(p+1)
            del vals[i,j]
            return ans
        return visit(0)
    def stair(d,g):
        # g rows, d columns with row/column increasing and value <= j+1.
        rows = [r for r in combinations_with_replacement(range(d+1),d)
                if all(v<=j+1 for j,v in enumerate(r))]
        dp = {r:1 for r in rows}
        if g==0: return 1
        for _ in range(g-1):
            dp={r:sum(v for q,v in dp.items() if all(a<=b for a,b in zip(q,r))) for r in rows}
        return sum(dp.values())
    for g in range(5):
        for d in range(5):
            p=q=F(1)
            for i in range(1,g+1):
                for j in range(i,g+1): p*=F(i+j+d-1,i+j-1)
            for i in range(1,d+1):
                for j in range(i,d+1): q*=F(2*g+i+j,i+j)
            assert tri(g,d)==p and stair(d,g)==q
    return 50


def log_interval(t):
    t=F(t); r=(t-1)/(t+1)
    s=2*sum((r**(2*k+1)/ (2*k+1) for k in range(21)),F(0))
    e=2*abs(r)**43/(43*(1-r*r))
    return (s-e,s+e)


def linear_interval(terms):
    lo=hi=F(0)
    for coeff,arg in terms:
        a,b=log_interval(arg)
        lo+=min(coeff*a,coeff*b); hi+=max(coeff*a,coeff*b)
    return lo,hi


def entropy_check():
    x=F(7,16)
    C=linear_interval([(2*x-x*x,2),(-(1+x)**2/4,1+x),
                       (x*x/2,x), (-(1-x)**2/4,1-x)])
    Cp=linear_interval([(2*(1-x),2),(x,x),((1-x)/2,1-x), (-(1+x)/2,1+x)])
    R=linear_interval([(F(3,2),3),(-2,2)])
    assert C[1]<F(253,1000) and -F(5,1000)<Cp[0]<=Cp[1]<0
    assert R[0]>F(261,1000)


def main():
    entropy_check()
    print('PASS rational entropy separation and',plane_partition_counts(),'small plane-partition formula checks')
    for n in range(1,7):
        reps={}
        for a in combinations(range(1,19),n):
            t=table(a)
            if t not in reps and associative(t): reps[t]=a
        images=defaultdict(set)
        good=intervals=0
        for base,rep in reps.items():
            records,g,i=insertion_check(base,rep)
            good+=g; intervals+=i
            for t,r in records:
                assert not associative(t)
                images[t].add(r)
        pairs=sum(map(len,images.values()))
        assert 2*pairs>=good
        max_fiber=0
        for t,rs in images.items():
            repair={r for r in range(1,len(t)) if associative(delete(t,r))}
            assert rs<=repair and len(repair)<=7
            max_fiber=max(max_fiber,len(repair))
        assert 14*len(images)>=good
        print(n,len(reps),intervals,good,pairs,len(images),max_fiber,flush=True)
    print('PASS all exact insertion/deletion diagnostics')

if __name__=='__main__': main()
