#!/usr/bin/env python3
"""Independent exact regressions for the repaired arbitrary-pure-axis theorem.

This is a finite diagnostic, not a proof of the analytic norm or uniform
cardinality estimate. No imports from the author or first review.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb
from bisect import bisect_left

P = Fraction(2, 3)
Q = Fraction(1, 3)


def ud(C):
    """Sardinas-Patterson, with the empty residual as failure."""
    C = frozenset(C)
    S = {v[len(u):] for u in C for v in C if u != v and v.startswith(u)}
    seen = set()
    while S:
        if "" in S:
            return False
        key = frozenset(S)
        if key in seen:
            return True
        seen.add(key)
        S = ({s[len(w):] for s in S for w in C if s.startswith(w)}
             | {w[len(s):] for s in S for w in C if w.startswith(s)})
    return True


def wt(w):
    return 1 << w.count("a")


def expand(R):
    return {w+x for w in R for x in "ab"}


def greedy(pool, amount):
    picked = set()
    for w in sorted(pool, key=lambda x: (-wt(x), x)):
        if wt(w) <= amount:
            picked.add(w)
            amount -= wt(w)
    assert amount == 0, (pool, amount)
    return picked


def check(C):
    C = set(C)
    K = max(map(len, C))
    h = next((len(w) for w in C if set(w) == {"a"}), K+20)
    m = next((len(w) for w in C if set(w) == {"b"}), 0)
    if m not in (1, 2, 3):
        return None
    d = Counter(w.count("a") for w in C if w.count("b") == 1)
    v = Counter(w.count("a") for w in C if w.count("b") == 2)
    W = Counter()
    for w in C:
        W[len(w)] += wt(w)
    H, J, f, u1, u2, c, dp = {}, {}, {}, {}, {}, {}, {}
    lim = K+5
    H[-1] = J[-1] = u1[-1] = u2[-1] = 0
    for s in range(lim+1):
        a = int(s < h)
        H[s] = H[s-1]+a-d[s]
        J[s] = J[s-1]+H[s]-v[s]
        f[s] = H[s]-v[s] if m <= 2 else J[s]-int(s == 0)
        c[s] = max(0, d[s]-a-u1[s-1])
        u1[s] = u1[s-1]+a-d[s]+c[s]
        dp[s] = max(0, v[s]-u1[s]-u2[s-1])
        u2[s] = u2[s-1]+u1[s]-v[s]+dp[s]
        assert c[s]+dp[s] <= max(0,v[s]-H[s])
        assert u2[s] == J[s]+sum((s-j+1)*c[j]+dp[j] for j in range(s+1))
        if m == 3 and s <= 1:
            assert c[s] == dp[s] == 0
        if m == 3 and s >= 2:
            assert c[s]+dp[s] <= abs(f[s])+abs(f[s-1])
    e = next((s for s in range(K+1) if f[s]), None)
    if e is None:
        assert all(x == 0 for x in f.values())
        e = K+1
        complete = True
    else:
        assert e >= 1 and f[e] > 0
        complete = False
    assert all(c[s] == dp[s] == 0 for s in range(e))
    R = H[e-1]
    assert R >= 0 and R*(R+1)//2 <= len(C)

    # Construct independent literal reflected baseline. Every free rank-two
    # prefix produces one third-b cylinder, except the literal bbb leaf.
    baseline = set()
    available = {""}
    free = {0: set(available)}
    by_depth = {}
    for k in range(1, K+4):
        available = expand(available)
        chosen = set()
        if k == h:
            assert "a"*k in available
            chosen.add("a"*k)
        if k == 3 and m == 3:
            assert "bbb" in available
            chosen.add("bbb")
        for b, hist, deleted in [(1,d,c),(2,v,dp)]:
            s = k-b
            if s >= 0:
                opts = sorted(w for w in available if w.count("b") == b)
                cnt = hist[s]-deleted[s]
                assert 0 <= cnt <= len(opts)
                chosen.update(opts[:cnt])
        by_depth[k] = chosen
        baseline.update(chosen)
        available -= chosen
        free[k] = set(available)
        if k <= e:
            assert sum(map(wt,chosen)) == W[k]
        if k >= 2:
            assert sum(w.count("b")==2 for w in available) == u2[k-2]

    if complete:
        assert len(baseline) == len(C)
        assert Counter((len(w),w.count("b")) for w in baseline) == Counter((len(w),w.count("b")) for w in C)
        return ("complete", 0, 0, 0, e)
    assert free[e] == (set(["a"*e]) if e<h else set()) | {w for w in free[e] if w.count("b")==1} | ({"bb"} if m==3 and e==2 else set())
    assert sum(w.count("b")==1 for w in free[e]) == R
    special = m==3 and e==2 and R==0 and "aa" in free[e]
    if special:
        assert free[e]=={"aa","bb"}
        assert f[2]==1 and h>2 and d[2]==v[2]==0 and v[1]==1

    # Execute independent five-skip exact payment on the literal forest.
    actual = {w for w in baseline if len(w)<=e}
    residual = set(free[e])
    skips = set()
    exact_so_far = True
    maxskip = 0
    high = []
    for k in range(e+1, K+2):
        before = set(residual)
        inventory = expand(residual)
        initial = set(inventory)
        chosen = set()
        remaining = W[k]
        if m==3 and k==3:
            assert "bbb" in inventory
            inventory.remove("bbb")
            chosen.add("bbb")
            remaining -= 1
        unit = 1 << (k-2)
        assert remaining % unit == 0
        F = {w for w in by_depth[k] & inventory if w.count("b")<=2 and w.count("b")>=1}
        fixed = set(F)
        axis = "a"*k
        if special and k==3:
            chosen |= {"bba"} | ({"aaa"} if h==3 else set())
            assert chosen <= initial
        elif before == {"a"*(k-1)}:
            # Sole-axis all-bias case must be exact.
            assert exact_so_far
            assert remaining in (0, 2*unit, 4*unit)
            if remaining == 2*unit:
                chosen.add("a"*(k-1)+"b")
            elif remaining == 4*unit:
                chosen.add(axis)
        else:
            if axis in inventory:
                inventory.remove(axis)
                if remaining >= 4*unit:
                    chosen.add(axis)
                    remaining -= 4*unit
                    while sum(map(wt,fixed)) > remaining:
                        fixed.remove(sorted(fixed)[0])
            r = remaining-sum(map(wt,fixed))
            pool = inventory-fixed
            assert r >= 0
            small = sum(wt(w) for w in pool if wt(w)<=unit)
            if r//unit % 2 and small<unit and any(wt(w)==2*unit for w in pool):
                release = next((w for w in fixed if wt(w)==unit),None)
                assert release is not None, (C,k,F,remaining)
                fixed.remove(release)
                pool.add(release)
                r += unit
            assert r <= sum(map(wt,pool))
            chosen |= fixed | greedy(pool,r)
        assert chosen <= initial and sum(map(wt,chosen)) == W[k]
        assert all(not w.startswith(z) for w in chosen for z in actual)
        skipped = F-chosen
        assert len(skipped)<=5, (C,k,skipped)
        maxskip = max(maxskip,len(skipped))
        skips |= skipped
        residual = initial-chosen
        actual |= chosen
        exact_so_far &= Counter(w.count("b") for w in chosen)==Counter(w.count("b") for w in C if len(w)==k)
        if axis in residual:
            assert (residual=={axis} and exact_so_far) or any(w.count("b")==1 for w in residual)
        for w in chosen:
            if w.count("b")<3 or w=="bbb":
                continue
            ancestors = [z for z in baseline if w.startswith(z)]
            if ancestors:
                assert len(ancestors)==1 and ancestors[0] in skips
                origin = ancestors[0]
            else:
                j = [i for i,x in enumerate(w) if x=="b"][2]+1
                origin = w[:j]
                s = origin.count("a")
                assert origin[:-1] in free[s+2] and origin!="bbb"
                assert s>=e
            high.append((w,origin))
    # Count the actual cylinders by padding to a common depth, not entropy.
    S = K+2
    padded = {w+"a"*(S-len(w)) for w,o in high}
    assert len(padded)==len(high)
    origins = {o for w,o in high}
    assert all(any(w.startswith(o) for o in origins) for w in padded)
    assert len(high)<=sum(2**(S-len(o)) for o in origins)
    assert all(sum(wt(w) for w in actual if len(w)==k)==W[k] for k in range(1,K+2))
    assert "b"*m in actual
    return ("incomplete",int(special),maxskip,len(high),e)


def exact_capacity():
    # Norm constants directly from the separator/island inequality.
    def K(D,m):
        lam=Q**(2*D+1)
        alpha=m*P*Q**(m-1)/(1-Q**m)
        return 128*D*P*(1+P)**D*(1+Q**(-D))/(lam**2*alpha**2*Q**(2*D-1))
    c=min(1/K(D,m) for D,m in [(2,1),(2,2),(3,3)])
    L=1
    while P**L > c/(64*(L+3)):
        L+=1
    kap=Fraction(1,16*(L+3))
    # N(s) <= 12[(s+2)^2+Y(s+2)]; includes the one extra marker.
    A=12*2**(L+4)*(1/c+1)/kap
    B=12*2**(L+12)*(1/c+1)/kap
    C0=4096
    def V(t):
        return (12*t+6)//7+C0
    def lhs(t):
        v=V(t)
        return Fraction(3**v,2**v*(v+1))
    def rhs(t):
        v=V(t)
        return A*2**t*(L+v+4)**2
    while any(lhs(t)<rhs(t) for t in range(1,8)):
        C0*=2
    v=C0
    assert Fraction(3**12,2**19)*Fraction(v+1,v+13)*Fraction((L+v+4)**2,(L+v+16)**2)>1
    for t in range(1,71):
        v=V(t)
        r=(v+1)//3
        assert Fraction(comb(v,r),2**r)>=lhs(t)>=rhs(t)
        assert r>=3
        for step in (0,1,7,30):
            s=L+2+v+step
            assert Fraction(comb(s-L-2,r),2**r)>=A*2**t*(s+2)**2
    M=2*(L+10)
    while B*(Fraction(4,M**7)+Fraction(2,M**8))>Fraction(1,18**9):
        M*=2
    # Exact power comparisons establish the improved amortization.
    assert 3**12>2**19
    assert Fraction(12,7)-1==Fraction(5,7)
    assert Fraction(4,7)+Fraction(1,8)<Fraction(5,7)
    assert Fraction(4,7)+Fraction(1,4)<1
    assert (1+Fraction(5,7))/2==Fraction(6,7)
    assert Fraction(3,4)/(1-Fraction(3,4))**2+2/(1-Fraction(3,4))==20
    print("capacity: 70 exact log classes, 280 propagated inequalities; L=%d C0=%d M=%d"%(L,C0,M))


def main():
    words=["".join(w) for k in range(1,5) for w in product("ab",repeat=k)
           if w.count("b")<=2 or "a" not in w]
    short=[w for w in words if len(w)<=3]
    samples=set()
    for j in range(1,len(short)+1):
        samples.update(combinations(short,j))
    # Include longer pure axes and all mixed short profiles of size <=4.
    for j in range(1,5):
        samples.update(combinations(words,j))
    # A106's genuine exceptional code and explicit arbitrary pure-a variant.
    samples.add(tuple(sorted({"ab","ba","bbb","abb"})))
    stats=Counter()
    for C in sorted(samples):
        if not ud(C):
            continue
        ans=check(C)
        if ans is None:
            continue
        kind,special,skips,high,e=ans
        stats[kind]+=1
        stats["special"]+=special
        stats["high"]+=high
        stats["maxskip"]=max(stats["maxskip"],skips)
        stats["maxe"]=max(stats["maxe"],e)
    assert stats["special"]>0 and stats["complete"]>0 and stats["incomplete"]>0
    print("literal UD exact checks:",dict(stats))
    exact_capacity()
    print("PASS independent repaired head, baseline origins, and stronger capacity bounds")


if __name__=="__main__":
    main()
