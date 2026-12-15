"""Exact low-modulus set census after the one-omission theorem."""
from itertools import combinations
from four_nine_fixed_cardinality61 import prices, knots
from four_nine_omission61 import KNOTS, row_maxima, top

def mid(V,h,m):
    base,t,diffs = 0,2000-36-4*h,[]
    for d in range(223,501):
        if d == m:
            continue
        ks = sorted(V[d])
        assert len(ks) in (1,2)
        base += V[d][ks[0]]
        t -= ks[0]
        if len(ks) == 2:
            assert ks[1] == ks[0]+1
            diffs.append(V[d][ks[1]]-V[d][ks[0]])
    assert 0 <= t <= len(diffs)
    return base+top(diffs,t)

def main():
    ws = [prices(knots["MIN_KNOTS"],20),prices(knots["MAX_KNOTS"],10),prices(KNOTS,5)]
    V = [row_maxima(w) for w in ws]
    B = [{d:max(v.values()) for d,v in vs.items()} for vs in V]
    sets = list(combinations(range(201,223),4))
    scores = [[sum(b[d] for d in s) for b in B] for s in sets]
    assert len(sets) == 7315
    def allowed(h,m):
        need = []
        for w,v,b in zip(ws,V,B):
            if h == 93:
                T = top([b[d] for d in range(501,630)],93)
            else:
                T = sum(b[d] for d in range(501,551))+top([b[d] for d in range(551,618)],44)
            need.append(sum(w)-T-mid(v,h,m))
        return [s for s,q in zip(sets,scores) if all(x >= y for x,y in zip(q,need))]
    a = allowed(93,0)
    assert len(a) == 3791 and max(map(sum,a)) == 847
    assert len(allowed(94,0)) == 7315
    cases = [allowed(94,m) for m in range(400,501)]
    assert sum(map(len,cases)) == 24441 and max(map(len,cases)) == 864
    assert max(sum(s) for case in cases for s in case) == 832
    assert all(case == [(201,202,203,204)] for case in cases[:4])
    b = B[2]
    L = sum(b[d] for d in (201,202,203,204))
    T = sum(b[d] for d in range(501,595))
    assert T == sum(b[d] for d in range(501,551))+top([b[d] for d in range(551,618)],44)
    G = L+T+mid(V[2],94,400)-sum(ws[2])
    assert G == 7246
    assert min(b[d]-b[595] for d in range(551,594)) > G
    assert max(b[d] for d in range(595,618)) == b[595]
    assert min(b[594]-b[d] for d in range(596,618)) > G
    print("H93: 3791 low sets; H94 unique omission: 24441 pairs; m400..403 force low 201..204")
    print("m400: high set is 501..594 or 501..593 plus 595")

if __name__ == "__main__":
    main()
