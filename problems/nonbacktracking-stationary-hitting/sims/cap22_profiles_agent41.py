"""Order-22 degree-eight shore profiles for the minimum two-cut replay."""
from itertools import product
from functools import lru_cache
from fractions import Fraction as F
from cap21_profiles109 import Shore, partitions, graphical

N = 21

@lru_cache(maxsize=None)
def profiles(s, k, K, a):
    m = s - (k > 0)
    out = []
    # Removing a shore vertex from the selected a-shore creates an (a-1)-shore.
    L = 8 if s == 9 else K + 2 if min(s-1, 22-s) == a-1 else K
    bound = (K + 8 - L) // 2
    b0s = range(min(K, k-1, (K+k-L)//2)+1) if k else (0,)
    for b0 in b0s:
        for pp in partitions(K-b0, m, bound):
            bs = pp + (0,)*(m-len(pp))
            groups = tuple((b, bs.count(b)) for b in sorted(set(bs), reverse=True))
            for nn in (product(*(range(c+1) for b,c in groups)) if k else [(0,)*len(groups)]):
                if sum(nn) != (k-b0 if k else 0):
                    continue
                flags = tuple(z for (b,c),t in zip(groups,nn) for z in [1]*t+[0]*(c-t))
                dc = tuple(m-9+b+r for b,r in zip(bs,flags))
                if graphical(dc):
                    out.append(Shore(s,k,bs,flags))
    return tuple(out)

def target3(k):
    return 3*(N*F(1674427,8769900)-F(k,2)*F(4172173,26309700))
