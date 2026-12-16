"""Exact binary common-support tensor ranks for the ordinary prism."""
from itertools import combinations
from functools import lru_cache
import sys

@lru_cache(None)
def nc(S):
    if not S:
        return ((),)
    out = []
    for i in range(1, len(S), 2):
        for l in nc(S[1:i]):
            for r in nc(S[i+1:]):
                out.append(((S[0], S[i]),) + l + r)
    return tuple(out)

def rank(k, r):
    l = (k-r)//2
    ss = list(combinations(range(k), l))
    idx = {sum(1 << i for i in S): j for j, S in enumerate(ss)}
    n = len(ss)
    piv = {}
    def vec(M):
        xs = [0]
        for a,b in M:
            xs = [s | 1 << v for s in xs for v in (a,b)]
        return [idx[s] for s in xs]
    for S in combinations(range(k), 2*l):
        vs = [vec(M) for M in nc(S)]
        for a in vs:
            for b in vs:
                x = sum(1 << (i*n+j) for i in a for j in b)
                while x:
                    t = x.bit_length()-1
                    if t not in piv:
                        piv[t] = x
                        break
                    x ^= piv[t]
    return len(piv)

if __name__ == "__main__":
    for k in range(1, (int(sys.argv[1]) if len(sys.argv)>1 else 10)+1):
        rs = [rank(k,r) for r in range(k%2,k+1,2)]
        print(k, rs, sum(rs), flush=True)
