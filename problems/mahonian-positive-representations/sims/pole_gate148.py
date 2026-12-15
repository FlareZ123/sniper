#!/usr/bin/env python3
"""Packed-run pole cuts for the simultaneous narrow MAK correction class.

No third-party packages. 50 integral correction coefficients in the A104
order P,S,T,E,LA,LB,RA,RB (six lexicographic types each), EP(<,>).
The test is necessary, not sufficient, for full Mahonianity.
"""
from itertools import permutations
from math import comb
import argparse, random

TYPES = tuple(permutations((1, 2, 3)))
TYPE = {p: i for i, p in enumerate(TYPES)}
P, S, T, E, LA, LB, RA, RB = range(0, 48, 6)
ORDERS = tuple(permutations(range(4)))


def typ(a, b, c):
    assert len({a, b, c}) == 3
    return TYPE[(1 + (b < a) + (c < a), 1 + (a < b) + (c < b),
                 1 + (a < c) + (b < c))]


def literal(w, W):
    a, b, c, d = w[0], w[1], w[-2], w[-1]
    n = len(w)
    m = sum(1 + sum(y < x for y in w[i+2:]) + sum(y < z for y in w[:i])
            for i, (x, z) in enumerate(zip(w, w[1:])) if x > z)
    h = W[P + typ(*w[:3])] + W[S + typ(*w[-3:])] + W[48 + (a > d)]
    h += sum(W[T + typ(*w[i:i+3])] for i in range(1, n-3))
    h += sum(W[E + typ(a, y, d)] for y in w[1:-1])
    h += sum(W[LA + typ(a, b, y)] for y in w[2:])
    h += sum(W[RA + typ(y, c, d)] for y in w[:-2])
    h += sum(W[LB + typ(a, w[i], w[i+1])] for i in range(1, n-1))
    h += sum(W[RB + typ(w[i], w[i+1], d)] for i in range(n-2))
    return m + h


def gap_data(W, order, gap):
    a, b, c, d = (2 * order.index(i) + 1 for i in range(4))
    y = 2 * gap
    left_asc = TYPE[(1, 2, 3) if a < y else (3, 1, 2)]
    left_desc = TYPE[(1, 3, 2) if a < y else (3, 2, 1)]
    right_asc = TYPE[(2, 3, 1) if d < y else (1, 2, 3)]
    right_desc = TYPE[(3, 2, 1) if d < y else (2, 1, 3)]
    h = (W[T] + W[E + typ(a, y, d)] + W[LA + typ(a, b, y)]
         + W[RA + typ(y, c, d)] + W[LB + left_asc] + W[RB + right_asc])
    B = int(a > b and a > y) + int(c > d and d > y) + int(b > y)
    alpha = (1 + (a < y) + (b < y) + (d < y)
             + W[T + TYPE[(2, 3, 1)]] + W[T + TYPE[(3, 1, 2)]] - 2*W[T]
             + W[LB + left_desc] - W[LB + left_asc]
             + W[RB + right_desc] - W[RB + right_asc])
    return h, B, h+B, alpha


def reversed_negative(W):
    out = [0]*50
    for i, j in ((P,S),(S,P),(T,T),(E,E),(LA,RA),(RA,LA),(LB,RB),(RB,LB)):
        for k, p in enumerate(TYPES):
            out[i+k] = -W[j + TYPE[p[::-1]]]
    out[48], out[49] = -W[49], -W[48]
    return out


def exclusions(W):
    """List exact certificates: sign, chamber, gap, slope, packed slope."""
    out = []
    for sign, V in ((1,W), (-1,reversed_negative(W))):
        for o in ORDERS:
            for g in range(5):
                _, _, t, a = gap_data(V, o, g)
                if t < 0 or (t == 0 and a < 0):
                    out.append((sign, o, g, t, a))
    return out


def standardize(word):
    rank = {x:i+1 for i,x in enumerate(sorted(word))}
    assert len(rank) == len(word)
    return tuple(rank[x] for x in word)


def packed_word(order, gap, r):
    """r new internal length-four runs; optionally join prefix to bulk block."""
    assert r >= 1
    a, b, c, d = ((2 * order.index(i)+1, 0) for i in range(4))
    Y = 2*gap
    prefix, suffix = [a,b], [c,d]
    if c[0] > Y:
        suffix.insert(0, (Y, -1))
    k = 0
    def new():
        nonlocal k
        k += 1
        return (Y, k)
    runs = [[] for _ in range(r)]
    for i in reversed(range(r)):
        runs[i].append(new())
    joined = b[0] < Y
    if joined:
        # If a>b, b is first of the joined run; give it a second mark.
        # If a<b, a,b already are first/second, but d may have crossed the
        # old previous-letter tag: one nonloop bulk event then fixes it.
        if a > b or b < d < (Y, 0):
            prefix.append(new())
    for R in runs:
        R.append(new())
    if joined:
        prefix.extend((new(), new()))
    for R in runs:
        R.extend((new(),new()))
    return standardize(prefix + [x for R in runs for x in R] + suffix), r+int(joined)


def rank_trace(w, W):
    """Independent literal rank-history mex trace of a loop-free base word."""
    runs = [[]]
    for x in w:
        if runs[-1] and x < runs[-1][-1]:
            runs.append([])
        runs[-1].append(x)
    n = len(w); r = len(runs)
    a,b,c,d = w[0],w[1],w[-2],w[-1]
    anchors = (a,b,c,d)
    order = tuple(sorted(range(4), key=anchors.__getitem__))
    loc = {x:(i,j) for i,R in enumerate(runs) for j,x in enumerate(R)}
    sizes = [len(R) for R in runs]
    seen = [0]*r
    prev = [None]*r
    def tag(x):
        return ((x>a)-(x<a), (x>d)-(x<d))
    def gap_tag(g):
        return (1 if order.index(0)<g else -1, 1 if order.index(3)<g else -1)
    mexes = []
    for x in range(1,n+1):
        g = sum(z<x for z in anchors)
        h = gap_data(W, order, g)[0]
        U = sum(k==0 for k in seen)
        active_before = 0
        loops = []
        for i,k in enumerate(seen):
            if sizes[i]>=4 and 2<=k<=sizes[i]-2 and prev[i]==gap_tag(g):
                loops.append(h+U+active_before)
            active_before += int(0<k<sizes[i])
        assert len(set(loops)) == len(loops)
        mex=0
        while mex in loops: mex+=1
        mexes.append(mex)
        i,j=loc[x]
        if sizes[i]>=4 and 2<=j<sizes[i]-2:
            assert prev[i]!=tag(x), ('word not loop-free',w,x)
        assert j==seen[i]
        seen[i]+=1
        prev[i]=tag(x)
    mexes.append(0)
    return mexes


def mak_terminal(r, stagger=False):
    """Explicit MAK critical histories; stagger=True yields max r-1 twice."""
    assert r>=1 and (not stagger or r>=2)
    k=0
    def new():
        nonlocal k
        k+=1
        return k
    R=[[] for _ in range(r)]
    for row in reversed(R):row.append(new())
    for row in R[:r-int(stagger)]:row.append(new())
    if stagger:
        R[0].extend((new(),new()))
        R[-1].append(new())
        rest=R[1:]
    else:rest=R
    for row in rest:row.extend((new(),new()))
    return tuple(x for row in R for x in row)


def separating_stat(w):
    n=len(w); a,d=w[0],w[-1]
    desc=sum(x>y for x,y in zip(w,w[1:]))
    return literal(w,[0]*50)-4*desc+2*(a-1+n-d)+(3 if a<d else -3)


def separating_vector():
    W=[0]*50
    # -4 des: T counts first pair of each triple, P counts first pair,
    # S counts both pairs (overlap is not duplicated).
    for i,(a,b,c) in enumerate(TYPES):
        W[P+i] -=4*(a>b)
        W[T+i] -=4*(a>b)
        W[S+i] -=4*((a>b)+(b>c))
        # 2 count later letters below first, and earlier above last.
        # Use E for interior letters, EP for the two endpoints.
        W[E+i] +=2*((b<a)+(b>c))
    W[48]=3
    W[49]=-3+4
    return W


def selftest():
    rng=random.Random(1484169)
    tests=0
    for o in ORDERS:
        for g in range(5):
            for _ in range(2):
                W=[rng.randrange(-2,3) for _ in range(50)]
                W[T]-=gap_data(W,o,g)[2]
                assert gap_data(W,o,g)[2]==0
                # Explicitly ensure all earlier gaps have positive loops
                # while the r new runs are unstarted, even for random W
                # which need not satisfy the global range assumptions.
                r0=max(4,1-min(gap_data(W,oo,gg)[0] for oo in ORDERS for gg in range(5)))
                vals=[]
                for r in range(r0,r0+3):
                    w,m=packed_word(o,g,r)
                    mex=rank_trace(w,W)
                    assert sum(mex)==m*m and max(mex)==m,(o,g,r,m,mex)
                    vals.append(literal(w,W)-m*(m-1));tests+=1
                alpha=gap_data(W,o,g)[3]
                assert vals[1]-vals[0]==vals[2]-vals[1]==alpha,(o,g,alpha,vals)
    print('packed histories: exact mex and affine cut PASS',tests)
    for p in range(1,31):
        for w,expected in ((mak_terminal(p+1),(3,1)),
                           (mak_terminal(p),(1,0)),
                           (mak_terminal(p+1,True),(2,0))):
            mex=rank_trace(w,[0]*50)
            b=literal(w,[0]*50)
            assert b==sum(mex)-max(mex)
            assert b+p==sum(min(p,v) for v in mex)
            assert (sum(v>=p for v in mex),sum(v>p for v in mex))==expected
    print('MAK three explicit tight histories at each of 30 tiers PASS')
    V=separating_vector()
    count=0
    for n in range(4,9):
        for w in permutations(range(1,n+1)):
            f=separating_stat(w)
            assert f==literal(w,V),(w,f,literal(w,V))
            assert 0<=f<=comb(n,2)
            assert f+separating_stat(w[::-1])==comb(n,2)
            count+=1
    assert all(gap_data(V,o,g)[2]>=0 for o in ORDERS for g in range(5))
    assert all(gap_data(reversed_negative(V),o,g)[2]>=0 for o in ORDERS for g in range(5))
    assert gap_data(V,(0,1,2,3),2)[2:]==(0,-1)
    assert exclusions(V)
    print('range/mean/leading-variance separator literal PASS',count)


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--selftest',action='store_true')
    ap.add_argument('--vector',nargs=50,type=int)
    args=ap.parse_args()
    if args.selftest:selftest()
    if args.vector is not None:
        print(exclusions(args.vector))
