"""Generate every rank-sensitive pair for the fixed common transport."""
from collections import Counter
from pathlib import Path
import sys
from invariant_three_transport_agent40 import UB, DB, BB, Wker, mv, rank, ann, transpose


def main(path):
    pairs = []
    critical = []
    E = {0, 4, 11, 15, 16, 20, 27, 31}
    D = ann([10], 4)
    for i in range(1, 1024):
        t = mv(UB, i)
        tc = [t >> (5*j) & 31 for j in range(3)]
        r = rank(tc)
        for w in range(16):
            d = mv(DB, i) ^ mv(BB, w)
            dc = [d >> (3*j) & 7 for j in range(4)]
            s = rank(dc)
            if set(tc) <= E and all(not mv(dc,p) for p in D):
                critical.append((i,w))
            if r+s >= 5 or s == 0:
                continue
            A = sum(1 << x for x in ann(tc,5))
            D0 = sum(1 << x for x in ann(transpose(dc,3),4))
            pairs.append((5-r-s, i+(w<<10), A, D0))
    assert Counter(x[0] for x in pairs) == {1:1764,2:42}
    assert critical == [(2,0),(80,8),(82,8),(572,13),(574,13),(620,5),(622,5)]
    pairs.sort(key=lambda c:-c[0])
    out = [str(len(pairs))] + [' '.join(map(str,p)) for p in pairs]
    out += [' '.join(str(Wker[w]) for w in range(1,16))]
    Path(path).write_text('\n'.join(out)+'\n')


if __name__ == '__main__':
    main(sys.argv[1])
