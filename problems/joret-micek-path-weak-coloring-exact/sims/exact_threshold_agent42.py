"""Reproduce the finite-length threshold; no dependencies beyond Python."""
from functools import lru_cache
from itertools import permutations
import math

def transitions(r, q, S):
    m = 1 << (q - 2)
    weight = 0
    for L in range(1, m + 1):
        if L > 1:
            weight += 1 << sum(d + L - 1 <= r for d in S)
        if weight >= m:
            break
        nxt = (L,) + tuple(d + L for d in S if d + L <= r)
        if len(nxt) < q:
            yield L, nxt

def greedy(r, q):
    m = 1 << (q - 2)
    assert r > m
    S, gaps, span = (), [], 0
    while True:
        moves = list(transitions(r, q, S))
        if not moves:
            break
        L, S = moves[-1]
        assert not gaps or L <= gaps[-1]
        gaps.append(L)
        span += L
        assert span <= m*r, (r, q, gaps)
    return gaps

def exact_spine(r, q):
    # Independent exhaustive optimization over every feasible spine move.
    # Check the weighted capacity criterion against recursive tree feasibility.
    m = 1 << (q - 2)
    @lru_cache(None)
    def tree(caps):
        if not caps:
            return True
        if min(caps) <= 0:
            return False
        rest = tuple(c - 1 for c in caps)
        return any(tree(rest[:j]) and tree(rest[j+1:]) for j in range(len(caps)))
    active = set()
    @lru_cache(None)
    def best(S):
        assert S not in active, (r, q, S)
        active.add(S)
        maximum = 0
        allowed = dict(transitions(r, q, S))
        for L in range(1, m + 1):
            nxt = (L,) + tuple(d + L for d in S if d + L <= r)
            caps = tuple(q-2-sum(d+i<=r for d in S) for i in range(1,L))
            feasible = len(nxt)<q and tree(caps)
            assert feasible == (L in allowed), (r,q,S,L,caps)
            if feasible:
                maximum = max(maximum, L+best(nxt))
        active.remove(S)
        return maximum
    out = best(())
    return out, best.cache_info().currsize

def interval_oracle(r, q, n):
    # Exact general Cartesian-tree feasibility, NOT restricted to spine gaps.
    # L/R are distances of external ancestors from the near interval endpoints.
    @lru_cache(None)
    def rec(k, L, R):
        if not k:
            return True
        roots = sorted(range(k), key=lambda j: abs(2*j-k+1))
        for j in roots:
            if 1+sum(d+j<=r for d in L)+sum(d+k-1-j<=r for d in R)>q:
                continue
            Rleft = (1,) + tuple(d+k-j for d in R if d+k-j<=r)
            Lright = (1,) + tuple(d+j+1 for d in L if d+j+1<=r)
            if rec(j,L,Rleft) and rec(k-j-1,Lright,R):
                return True
        return False
    result = rec(n,(),())
    return result, rec.cache_info().currsize

def build_tree(caps, positions):
    # Construct the weighted-median tree, returning its preorder.
    if not caps:
        return []
    h = max(caps)
    weights = [1 << (h-c) for c in caps]
    assert sum(weights) < (1 << h)
    p = 0
    for j,w in enumerate(weights):
        p += w
        if 2*p >= (1 << h):
            break
    else:
        j = 0
    reduced = [x-1 for x in caps]
    return [positions[j]]+build_tree(reduced[:j],positions[:j])+build_tree(reduced[j+1:],positions[j+1:])

def witness(r, q, gaps):
    T = sum(gaps)
    S, x = (), 0
    spine, inner = [], []
    for L in gaps:
        caps = [q-2-sum(d+i<=r for d in S) for i in range(1,L)]
        inner += build_tree(caps,list(range(x+1,x+L)))
        x += L
        spine.append(x)
        S = (L,) + tuple(d+L for d in S if d+L<=r)
    order = [T]+[T+x for x in spine]+[T-x for x in spine]+[T+x for x in inner]+[T-x for x in inner]
    assert len(order)==2*T+1 and len(set(order))==len(order)
    return order

def measured_width(r, order):
    n = len(order)
    ranks = [0]*n
    for k,i in enumerate(order):
        ranks[i] = k
    best = 1
    for i in range(n):
        size = 1
        for direction in [-1,1]:
            low = ranks[i]
            for j in range(i+direction, i+direction*(min(r,i if direction<0 else n-1-i)+1), direction):
                if ranks[j] < low:
                    size += 1
                    low = ranks[j]
        best = max(best,size)
    return best

def main():
    for r in range(1,8):
        for n in range(1,8):
            exact = min(measured_width(r,p) for p in permutations(range(n)))
            for q in range(1,5):
                assert interval_oracle(r,q,n)[0] == (exact<=q), (r,q,n,exact)
    print("Independent all-permutation and general interval oracle agree for n,r<=7.",flush=True)
    for r in range(2,32):
        q = (r-1).bit_length()+1
        gaps = greedy(r,q)
        T = sum(gaps)
        optimum,states = exact_spine(r,q)
        assert T==optimum
        assert measured_width(r,witness(r,q,gaps))<=q
        if r<=7:
            yes,sy = interval_oracle(r,q,2*T+1)
            no,sn = interval_oracle(r,q,2*T+2)
            assert yes and not no
            print(f"radius={r}, bound={q}, last_n={2*T+1}, exact_general_states={sy}/{sn}",flush=True)
        print(f"radius={r}, bound={q}, threshold={2*T+2}, exhaustive_spine_states={states}, gaps={gaps}",flush=True)
    for r in list(range(2,101)) + [127,128,129,255,256]:
        q = (r-1).bit_length()+1
        gaps = greedy(r,q)
        assert measured_width(r,witness(r,q,gaps))<=q
        if r&(r-1)==0:
            assert sum(gaps)==r-1
    print("Direct reachability witness checks passed through radius 100 and selected larger radii.",flush=True)

if __name__=="__main__":
    main()
