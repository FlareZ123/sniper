#!/usr/bin/env python3
"""Parse disjoint exact C++ replays, verify coverage, emit Lean integer separators."""
from fractions import Fraction as Q
from pathlib import Path
import sys

def collect(paths):
    rows={};count=0
    for p in paths:
        lines=Path(p).read_text().splitlines();assert lines[-1].startswith('PASS ')
        n=int(lines[-1].split()[1]);count+=n;assert len(lines)==n+2
        for l in lines[:-1]:
            r,b,v,nlo,nhi,lo,ld,hi,hd=map(int,l.split(','))
            x=(b,v,nlo,nhi,Q(lo,ld),Q(hi,hd))
            assert r not in rows or rows[r]==x
            assert x[-2]>0 and x[-1]>=x[-2]
            rows[r]=x
    assert set(rows)==set(range(2,1001)) and count==998
    gaps=[(rows[r][-2]-rows[r+1][-1],r) for r in range(2,1000)]
    assert min(gaps)[0]>0
    print('minimum exact gap:',min(gaps),file=sys.stderr)
    D=100000
    bounds=[(D*rows[r][-2]//1,-(-D*rows[r][-1]//1)) for r in range(2,1001)]
    assert all(Q(l,D)<=rows[r][-2] and Q(h,D)>=rows[r][-1] for r,(l,h) in enumerate(bounds,2))
    assert all(a[0]>b[1] for a,b in zip(bounds,bounds[1:]))
    return bounds

if __name__=='__main__':
    bs=collect(sys.argv[1:]);print('def bounds : List (Nat × Nat) := [')
    for i in range(0,len(bs),10):print('  '+', '.join(f'({l},{h})' for l,h in bs[i:i+10])+(',' if i+10<len(bs) else ''))
    print(']')
