#!/usr/bin/env python3
"""Select an exact consecutive interval of the original ordered slope pairs.
Pair indices are zero-based, end-exclusive. A PASS for disjoint covering
intervals proves PASS for the entire shell, with the same common header.
"""
import sys
fn,q,start,*end=sys.argv[1:];q=int(q);start=int(start)
l=open(fn).readlines();nr,ng,nm=map(int,l[0].split());j=1+nr+ng+nm+1
header=l[:j]
while j<len(l):
    s,np=map(int,l[j].split())
    if not s:break
    state=l[j+1];pairs=l[j+2:j+2+np];assert len(pairs)==np
    if s==q:
        stop=int(end[0]) if end else np
        assert 0<=start<stop<=np
        sys.stdout.writelines(header);print(s,stop-start);sys.stdout.write(state);sys.stdout.writelines(pairs[start:stop]);print(0,0)
        print(f'shell {q} original {np} pairs, covered interval [{start},{stop})',file=sys.stderr);break
    j+=2+np
else:raise ValueError('no matching shell')
assert s==q
