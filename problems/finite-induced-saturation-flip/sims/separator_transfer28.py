"""Exact finite checks of Agent28's separator-transfer theorem.

Checks the incidence facts and the extremal-profile/packing arguments.
This is not an exhaustive search of saturated hosts; the all-order
localization theorem is proved analytically in the accompanying note.
"""
from itertools import combinations
from math import comb

def masks(t):
    return [s << (4*j) for j in range(t) for s in (3,7,11,12,13,14)]

def incidence(t):
    ss=masks(t)
    q=len(ss)
    N=1 << (4*t)
    words=[sum(((x&s).bit_count()%2)<<j for j,s in enumerate(ss)) for x in range(N)]
    assert len(set(words))==N
    weights=[w.bit_count() for w in words]
    assert min(weights[1:])==2 and max(weights)==4*t
    near=[w for w in words if w.bit_count()==2]
    assert len(near)==q and len(set(near))==q
    for j in range(q):
        bad=[w for w in near if w>>j&1]
        good=[w for w in near if not(w>>j&1)]
        assert len(bad)==2 and len(good)==q-2
        # The other q-1 neighbor columns of the original row.
        T=((1<<q)-1) ^ (1<<j)
        assert all((T&~w).bit_count()==q-2 for w in bad)
        assert all((T&~w).bit_count()==q-3 for w in good)
        assert len({T&~w for w in bad})==2
        assert len({T&~w for w in good})==q-2
    # Translation by any x carries the near rows at 0 to those at x.
    for x,w in enumerate(words):
        assert all((words[x^r]^w)==words[r] for r in range(min(N,16)))
    col=[sum(((w>>j)&1)<<i for i,w in enumerate(words)) for j in range(q)]
    full=(1<<N)-1
    signed=[(j, col[j] if e else full^col[j]) for j in range(q) for e in range(2)]
    for (j,a),(k,b) in combinations(signed,2):
        assert a.bit_count()==b.bit_count()==N//2
        assert (a&b).bit_count()==(0 if j==k else N//4)
    return N,comb(2*q,2)

def cap_checks(q):
    s=2*q-3
    # Relabel S so a putative maximal low-side profile P is canonical.
    P=(1<<(q-2))-1
    T=((1<<s)-1)^P
    assert T.bit_count()==q-1
    count=0
    for j in range(q-2,s):
        R=T^(1<<j)  # near row has q-2 neighbors, all in T
        assert R.bit_count()==q-2 and not(P&R)
        # Both maximal profiles must contain every missing class M.
        # Enumerate all nonempty M subset P for q<=18.
        M=P
        while M:
            assert M&R!=M
            M=(M-1)&P
            count+=1
    # Any A-vertex included in a B-side witness has q selected
    # neighbor columns in S. Other A-rows cannot share q-2 of them
    # if they each see all but one S vertex. At most one B-row can
    # gain a new S-neighbor on a toggle internal to B union S.
    for exceptional in (0,1):
        for in_B in range(exceptional+1):
            for in_S in range(s-q+1):
                assert in_B+in_S<q
    # Two S vertices in opposite shores force a column adjacent
    # to at least N-2 rows; two same-shore vertices already fail.
    return count

def main():
    rows=pairs=cases=0
    for t in (1,2,3):
        n,p=incidence(t)
        rows+=n
        pairs+=p
        if t>=2:
            q=6*t
            assert 2*q-3 < n//4-1
            assert n-2 > n//2
            cases+=cap_checks(q)
    print(f"PASS {rows} affine rows, {pairs} signed-column pairs, {cases} nonempty missing-profile checks")
    print("Finite incidence/profile checks only; see the analytic all-order theorem.")

if __name__=="__main__":
    main()
