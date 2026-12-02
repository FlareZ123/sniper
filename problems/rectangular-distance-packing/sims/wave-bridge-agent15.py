"""Independent exact regression for single-column wave bridges.
No closed wave or erosion formulas are used in transition generation.
Usage: python wave-bridge-agent15.py [maximum a=14].
"""
from functools import lru_cache
from itertools import combinations
import sys


def defect(a, x):
    return sum(1 << j for j in range(x-1, -1, -2)) | sum(1 << j for j in range(x+2, a, 2))


def check(a):
    full = (1 << a)-1
    d, m, delta = a-2, a//2, a%2
    defects = {defect(a, x): x for x in range(a-1)}
    @lru_cache(None)
    def trans(e, old, h):
        free = full ^ e
        result = []
        def visit(i, z):
            if i >= a:
                uncovered = free ^ (z | (z << 1))
                rows = [j for j in range(a) if uncovered >> j & 1]
                for holes in combinations(rows, h):
                    e2 = uncovered ^ sum(1 << j for j in holes)
                    if not e2 & (e2 << 1):
                        result.append((e2, z))
                return
            visit(i+1, z)
            if i+1 < a and (free >> i) & 3 == 3 and not old >> i & 1:
                visit(i+2, z | (1 << i))
        visit(0, 0)
        return tuple(result)
    @lru_cache(None)
    def suffixes(e, old):
        # Every zero-hole suffix, including empty suffix. Positive-vertical
        # runs of length > a-1 are irrelevant by the previously proved bound.
        layer = {(e, old)}
        out = set()
        for R in range(a):
            for v, z in layer:
                if v in defects:
                    out.add((R, defects[v]))
                if v == 0:
                    out.add((R, -1))
            layer = {(v,z) for w,p in layer for v,z in trans(w,p,0) if z}
            if not layer:
                break
        return out
    counts=[0,0,0]
    for x in range(a-1):
        layer={(defect(a,x),0)}
        for L in range(a):
            for e,old in layer:
                for h in range(1, min(4,a)+1):
                    for v,z in trans(e,old,h):
                        if not z:
                            continue
                        for R,y in suffixes(v,z):
                            T=L+1+R
                            if y>=0:
                                assert abs(T-(a-1)) <= h, (a,x,y,L,R,h)
                                assert abs(x+y-d) <= h, (a,x,y,L,R,h)
                                counts[0]+=1
                                if h==1:
                                    assert T in (a-2,a) and abs(x+y-d)==1, (a,x,y,L,R)
                                    counts[1]+=1
                            elif h==1:
                                assert m-(2-delta) <= T <= m+1, (a,x,L,R)
                                assert abs(2*x-d)<=2+delta, (a,x,L,R)
                                counts[2]+=1
            layer={(v,z) for e,old in layer for v,z in trans(e,old,0) if z}
            if not layer:
                break
    return counts


if __name__=='__main__':
    total=[0]*3
    for a in range(3,int(sys.argv[1] if len(sys.argv)>1 else 14)+1):
        counts=check(a)
        print(a,counts,flush=True)
        total=[x+y for x,y in zip(total,counts)]
    print('PASS: general bridge, one-hole bridge, one-hole terminal',total)
