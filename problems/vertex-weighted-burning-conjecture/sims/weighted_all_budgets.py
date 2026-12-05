#!/usr/bin/env python3
"""Independent constructive diagnostic for the all-large-budget theorem.
Uses literal signed path coordinates and checks every slot, vertex and next-size obstruction.
The proof, not this finite range, establishes the general result.
"""
from collections import Counter


def slot_counts(W, B):
    return Counter(t // W for t in range(B))


def capacity(k, W, B):
    assert k >= 2 and W >= 1 and B >= k * W
    H = B - k * W
    q, u = divmod(H, W)
    C = W * q * q + (2 * q + 1) * u
    return C + min(k * W // 2, H + (2 * k - 1) * W // 4)


def center_pair(k, i, a, b):
    return [(i, k-a, a), (i, -(k-b), b)]


def positive_pairs(k, W, x):
    """Use W each of positive radii, except x removed from k-1."""
    if k == 2:
        return [(1, 1)] * ((W-x)//2), []
    R = Counter({r: W for r in range(1, k)})
    R[k-1] -= x
    ordinary, deficient = [], []
    for r in range(1, (k+1)//2):
        s = k-r
        n = min(R[r], R[s])
        ordinary.extend([(r, s)]*n)
        R[r] -= n
        R[s] -= n
    # Only radius one may be unmatched, plus the middle radius for even k.
    a = R[1]
    deficient.extend([(1, 1)]*(a//2))
    if k % 2 == 0:
        b = R[k//2]
        if a % 2 and b % 2:
            deficient.append((1, k//2))
        else:
            assert a % 2 == 0
        ordinary.extend([(k//2, k//2)]*(b//2))
    else:
        assert a % 2 == 0
    return ordinary, deficient


def construct(k, W, B):
    H = B-k*W
    m = capacity(k, W, B)
    F = k*W//2
    out = []
    i = 0
    if 4*H < W:
        # H radius-k triples with four terminal singleton repairs each.
        for _ in range(H):
            out += [(i+1, 0, k)]
            out += [(j, d, 0) for j in (i, i+2) for d in (-k,k)]
            i += 3
        M = m-i
        x = max(0, 2*M-(k-1)*W)
        ordinary, deficient = positive_pairs(k,W,x)
        assert len(deficient) <= x
        for j in range(x):
            out += [(i,0,k-1),(i,-k,0),(i,k,0)]
            i += 1
            if j < len(deficient):
                out += center_pair(k,i,*deficient[j]);i+=1
        need=m-i
        assert 0 <= need <= len(ordinary)
        for a,b in ordinary[:need]:
            out += center_pair(k,i,a,b);i+=1
    else:
        # Full high-radius blocks, each with a repair position on either side.
        high = [r for r,c in slot_counts(W,B).items() if r>=k for _ in range(c)]
        ordinary, bad = positive_pairs(k,W,0)
        assert not bad
        deficient = [(0,0)]*(W//2)
        if W%2 and k%2==0:
            deficient.append((0,k//2))
        assert len(ordinary)+len(deficient)==F
        for j,r in enumerate(high):
            if 2*j < len(deficient):
                out += center_pair(k,i,*deficient[2*j]);i+=1
            t=r-k
            out += [(i+t,0,r)]
            i+=2*t+1
            if 2*j+1 < len(deficient):
                out += center_pair(k,i,*deficient[2*j+1]);i+=1
        for a,b in ordinary:
            out += center_pair(k,i,a,b);i+=1
    assert i==m
    return m,out


def distance(i,d,j,e):
    return abs(d-e) if i==j else abs(i-j)+abs(d)+abs(e)


def check(k,W,B):
    m,balls=construct(k,W,B)
    slots=slot_counts(W,B)
    used=Counter(r for _,_,r in balls)
    assert all(used[r]<=slots[r] for r in used)
    assert all(0<=i<m and -k<=d<=k for i,d,r in balls)
    # Use literal graph-distance coordinates; no capacity formula in coverage test.
    covered=set()
    for i,d,r in balls:
        for j in range(max(0,i-r),min(m,i+r+1)):
            for e in range(-k,k+1):
                if distance(i,d,j,e)<=r:covered.add((j,e))
    assert len(covered)==m*(2*k+1)
    # For one more module, independent exact per-ball maximum over its vertices.
    if m<25:
        V=[(j,d) for j in range(m+1) for d in range(-k,k+1)]
        marks=[(j,d) for j,d in V if abs(d)>=k-1]
        leaves=[(j,d) for j,d in V if abs(d)==k]
        def cap(X):
            return sum(c*max(sum(distance(i,d,j,e)<=r for j,e in X) for i,d in V) for r,c in slots.items())
        assert cap(marks)<4*(m+1) or cap(leaves)<2*(m+1)
    return m


def main():
    count=0; total=0
    for k in range(2,9):
        for W in range(1,13):
            for H in range(0,4*W+1):
                total+=check(k,W,k*W+H);count+=1
    print(f'PASS {count} budgets, {total} covered core modules; independent literal obstruction checked at small next sizes')


if __name__=='__main__':main()
