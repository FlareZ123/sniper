"""Exact local certificate for minimum mean fractional overlap 23/5.
Python 3 standard library only. Run with assertions enabled.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product

O = (0, 0)
R = 3
THRESH = F(23, 5)
SCALE = 60
CUT = int(SCALE * THRESH)

def add(a,b):
    return (a[0]+b[0], a[1]+b[1])

def d(a,b):
    return max(abs(a[0]-b[0]), abs(a[1]-b[1]))

def box(r):
    return set(product(range(-r,r+1), repeat=2))

def covers(z,p):
    return z == p or d(z,p) == R

T = sorted({O} | {p for p in box(R) if d(p,O) == R})
H = sorted(box(R-1)-{O})
Z = sorted(box(2*R-1)-{O})
I = [tuple(i for i,p in enumerate(T) if covers(z,p)) for z in Z]
W = [sum(1<<j for j,p in enumerate(H) if covers(z,p)) for z in Z]
L = [[j for j in range(len(Z)) if W[j]>>i&1] for i in range(len(H))]
NEAR = [j for j,z in enumerate(Z) if d(z,O)<=4]
FULL = (1<<len(H))-1
VAL = [SCALE*b//(1+b) for b in range(len(Z)+1)]


def witnesses():
    b = [0]*len(T)
    seen, patterns = set(), set()
    nodes = 0

    def rec(h,cost,selected):
        nonlocal nodes
        nodes += 1
        if cost >= CUT or selected in seen:
            return
        seen.add(selected)
        if h == FULL:
            patterns.add(selected)
            return
        def inc(j):
            return sum(VAL[b[p]+1]-VAL[b[p]] for p in I[j])
        opts = None
        bits = FULL ^ h
        while bits:
            bit = bits & -bits
            bits -= bit
            i = bit.bit_length()-1
            cur = [(j,inc(j)) for j in L[i]]
            cur = [(j,c) for j,c in cur if cost+c<CUT]
            if not cur:
                return
            if opts is None or len(cur)<len(opts):
                opts = cur
        for j,dc in opts:
            assert not (selected>>j&1)
            for p in I[j]:
                b[p] += 1
            rec(h|W[j],cost+dc,selected|(1<<j))
            for p in I[j]:
                b[p] -= 1
    rec(0,0,0)
    return patterns,nodes


def weights(C):
    a = Counter(add(z,p) for z in C for p in T)
    return {z:sum(F(a[add(z,p)]-1,a[add(z,p)]) for p in T) for z in C}


def verify(patterns, inspect=None):
    done = set()
    least = None
    for pat in sorted(patterns):
        b = [sum(pat>>j&1 for j in range(len(Z)) if i in I[j]) for i in range(len(T))]
        val = sum(F(x,x+1) for x in b)
        if val >= THRESH:
            continue
        cand = [j for j in NEAR if not pat>>j&1]
        def dfs(mask,pos,val):
            nonlocal least
            if val >= THRESH:
                return
            if mask not in done:
                done.add(mask)
                C = {O}|{Z[j] for j in range(len(Z)) if mask>>j&1}
                w = weights(C)
                assert val == w[O]
                deg = {v:sum(q!=v and d(q,v)<=2 for q in C) for v in C}
                a = {v:F(1,5+deg[v]) for v in C}
                total = val
                for z in C-{O}:
                    if d(z,O)<=2 and w[z]>THRESH:
                        den = sum(a[v] for v in C if v!=z and d(v,z)<=2 and w[v]<THRESH)
                        assert den>=a[O]>0
                        total += (w[z]-THRESH)*a[O]/den
                assert total>=THRESH,(C,w,total)
                if inspect is not None:
                    inspect(C,w,total)
                least = total if least is None else min(least,total)
            for k in range(pos,len(cand)):
                j = cand[k]
                dv = sum(F(1,(b[p]+1)*(b[p]+2)) for p in I[j])
                if val+dv>=THRESH:
                    continue
                for p in I[j]:
                    b[p]+=1
                dfs(mask|(1<<j),k+1,val+dv)
                for p in I[j]:
                    b[p]-=1
        dfs(pat,0,val)
    return len(done),least


if __name__ == '__main__':
    assert len(T)==25 and len(H)==24 and len(Z)==120
    pats,nodes=witnesses()
    n,least=verify(pats)
    print('witness nodes',nodes,'witness sets',len(pats),'completed partial sets',n,'minimum final credit',least)
    assert least == THRESH
    print('PASS: mean fractional overlap >=',THRESH)
