#!/usr/bin/env python3
"""Closed integer box covers for least counterexamples to strict 1/18.
Run without arguments: all high-excess and disjoint non-index-two cases.
The manuscript states the necessary conditions and outward rounding.
"""
from collections import Counter
from functools import lru_cache


def run(mode):
    high = mode == 'high'
    D = 1 << (24 if high else 27)
    Q0 = 90 if high else 529
    E = (D + Q0 - 1) // Q0
    GAM = (D + 22) // 23
    ERR = GAM * GAM // 4 + 1
    CAP = D // 2
    TAIL = (D + 120) // 121
    IND = tuple(m for m in range(23, 121) if m % 4 and
                all(m % p for p in range(3, 23, 2)))
    N = Counter()

    @lru_cache(maxsize=200000)
    def kn(x, y, avoid=False):
        if min(x, y) <= 0:
            return max(0, x, y)
        ans = min(D if avoid else CAP, max(0, x + y - TAIL))
        for m in IND:
            r = (m * x + D - 1) // D
            z = (m * y + D - 1) // D
            ans = min(ans, (r + z - 1) * D // m)
        return max(x, y, ans)

    def close(box):
        b, B, c, C, s, S = box
        U = D - s
        if 2*b + c - E > S:
            return 'Kneser'
        T = s*D//(18*B)
        if high:
            if T > min(C, U, S-2*b+E):
                return 'degree'
            if c > max(S-3*b+2*E, S-2*b-T+2*E):
                return 'excess'
            L = max(c, min(CAP, 2*c-GAM))
            if max(0, L-E)*max(0, 2*T-U) > C*C:
                return 'difference'
            if 18*B*min(C,U) < D*s:
                return 'ratio'
            return None
        hi = min(C, U, S-2*b)
        if T > hi:
            return 'degree'
        if s-2*B-C >= min(B, hi):
            return 'excess'
        G = C-T
        avoid = 2*T-U > G
        L = kn(c,c,True)
        if kn(b,b,True)+b+c-E > S:
            return 'component'
        Lmix = kn(b,c)
        if avoid and L+Lmix > D:
            return 'mixed-support'
        for k in {min(c,(2*c-U)//2), *[i*c//12 for i in range(1,13)]}:
            if E < k <= c:
                lower = max((k-E)*min(CAP,2*c-k)-ERR,(k-E)*c)
                if lower-k*U > C*G:
                    return 'CC'
        if max(0,L-E)*max(0,2*T-U) > C*C:
            return 'difference'
        if avoid:
            for k in {max(2*E,2*G+E),min(b,c),*[i*min(b,c)//8 for i in range(1,8)]}:
                lo=k-E
                if lo <= 0 or lo < 2*G or k > min(b,c):
                    continue
                lower=max(b,c,min(CAP,b+c-k)-(ERR+lo-1)//lo)
                if 2*lower > D-L:
                    return 'BP'
        return None

    def visit(box, depth=0):
        N['nodes'] += 1
        reason = close(box)
        if reason:
            N[reason] += 1
            return
        if depth >= 45:
            raise AssertionError(('unclosed', box))
        widths = [box[1]-box[0], box[3]-box[2], box[5]-box[4]]
        i = 2*max(range(3),key=widths.__getitem__)
        m = (box[i]+box[i+1])//2
        assert box[i] < m < box[i+1]
        left,right=list(box),list(box)
        left[i+1]=m
        right[i]=m
        visit(tuple(left),depth+1)
        visit(tuple(right),depth+1)

    visit((D//14,D//2,0,D,0,D))
    assert N['nodes'] == 2*sum(v for k,v in N.items() if k != 'nodes')-1
    print(mode, dict(N), 'bad 0')
    return N


if __name__ == '__main__':
    assert run('high')['nodes']==3729
    assert run('disjoint')['nodes']==1157
