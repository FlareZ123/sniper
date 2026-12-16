#!/usr/bin/env python3
"""Exact projective-score tables and independent 3-direction cubic replay."""
import itertools as it
from pathlib import Path
import subprocess
import tempfile

P = 5

def points(r):
    return [x for x in it.product(range(P), repeat=r)
            if any(x) and next(t for t in x if t) == 1]

def geometry(k):
    """All labelled annihilation-count tables for k distinct directions,
    rank >=3 in F_5^4. Normalize an ordered independent basis first;
    arbitrary colour permutations restore every original order."""
    tables = set()
    for r in range(3, min(k,4)+1):
        pts = points(r)
        basis = [tuple(int(i==j) for i in range(r)) for j in range(r)]
        rem = [x for x in pts if x not in basis]
        perms = list(it.permutations(range(k)))
        for extras in it.permutations(rem, k-r):
            vs = basis + list(extras)
            counts = [0]*(1<<k)
            for ell in pts:
                mask = sum(1<<j for j,v in enumerate(vs)
                           if sum(a*b for a,b in zip(ell,v))%P == 0)
                counts[mask] += P**(4-r)
            counts[-1] += (P**(4-r)-1)//(P-1)
            assert sum(counts)==156
            nz = [(m,c) for m,c in enumerate(counts) if c]
            for perm in perms:
                out = [0]*(1<<k)
                for m,c in nz:
                    mask = sum(1<<perm[j] for j in range(k) if m>>j&1)
                    out[mask]=c
                tables.add(tuple(out))
    return sorted(tables)

def main():
    here = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        out = Path(td)
        for k, expected in ((3,1),(4,6),(5,47)):
            G = geometry(k)
            assert len(G)==expected, (k,len(G))
            (out/f'geom{k}.txt').write_text('\n'.join(' '.join(map(str,g)) for g in G)+'\n')
            print('geometry',k,len(G),flush=True)
        for src in ('projective_score44.cpp','three_direction44.cpp'):
            exe=out/src.removesuffix('.cpp')
            subprocess.run(['g++','-O3','-std=c++17',str(here/src),'-o',str(exe)],check=True)
            subprocess.run([str(exe),str(out)] if 'score' in src else [str(exe)],check=True)
    print('projective majority certificate PASS')

if __name__=='__main__':
    main()
