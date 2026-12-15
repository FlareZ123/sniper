#!/usr/bin/env python3
"""Check exact normalized histograms and persistence on their common domain."""
import argparse
from pathlib import Path


def load(path):
    rows = [list(map(int, line.split())) for line in Path(path).read_text().splitlines() if line.strip()]
    assert rows and all(row[0] == m for m, row in enumerate(rows))
    cap = len(rows[0])-2
    assert cap >= 1 and all(len(row) == cap+2 for row in rows)
    H = [row[1:] for row in rows]
    assert H[0] == [1]+[0]*cap
    for m in range(1,len(H)):
        assert H[m][0] == 0 and sum(H[m]) <= 2**(m-1)
        assert all(x >= 0 for x in H[m])
        assert all(H[m][d] == 0 for d in range(m+1,cap+1))
        assert all(H[m][d] >= 1 for d in range(1,min(cap,m)+1) if m % d == 0)
        if m <= cap:
            assert sum(H[m]) == 2**(m-1)
    return H


def examine(H):
    cap = len(H[0])-1
    cumulative = [0]*(cap+1)
    counts = [0]*(cap+1)
    seen = set()
    onsets = {}
    failures = []
    for n,row in enumerate(H,1):
        cumulative = [x+y for x,y in zip(cumulative,row)]
        counts = [x+y for x,y in zip(counts,cumulative)]
        divots = {h for h in range(1,min(cap,n-1)) if counts[h-1] > counts[h] < counts[h+1]}
        failures.extend((n,2*h+1,tuple(counts[h-1:h+2])) for h in sorted(seen-divots))
        for h in sorted(divots-seen):
            onsets[2*h+1] = (n,tuple(counts[h-1:h+2]))
        seen |= divots
    return onsets, failures


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('histogram',nargs='+')
    args = ap.parse_args()
    histograms = [load(p) for p in args.histogram]
    for i,H in enumerate(histograms):
        for G in histograms[:i]:
            common = min(len(H[0]),len(G[0]))
            assert all(a[:common] == b[:common] for a,b in zip(H,G))
        onsets, failures = examine(H)
        print(f'n <= {len(H)}, h <= {len(H[0])-2}: {len(failures)} disappearance witnesses')
        for k, (n, counts) in sorted(onsets.items()):
            print('onset',k,n,*counts)
        for f in failures[:100]:
            print('failure',*f)
        expected = {5:(4,(6,2,3)),9:(7,(31,17,25)),15:(12,(409,402,629)),
                    23:(48,(1360093,1357608,2453349)),33:(80,(238507023,236482712,591528834))}
        for k,v in expected.items():
            if v[0] <= len(H) and (k-1)//2 <= len(H[0])-2:
                assert onsets[k] == v
        # Any newly discovered disappearance is evidence, not a failed computation.

if __name__ == '__main__':
    main()
