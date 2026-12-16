#!/usr/bin/env python3
"""Independent exhaustive-length-11 *driver* for the shared pattern checker.

Run python3 census_length11.py two 3 8 0 3
    python3 census_length11.py two 4 7 0 13
    python3 census_length11.py two 5 6 0 71
    python3 census_length11.py multi 0 57
Split large ranges into contiguous chunks; a failure exits nonzero.
Reverse-complement symmetry covers the swapped two-block sizes.
The short-extreme-block analytic theorem covers all other top families.
"""
import itertools
import sys
from balanced_diminution import indecomp, direct, counterexample, patterns, standard, blocks

def compositions(n, prefix=()):
    if n == 0:
        if len(prefix) >= 3 and prefix[0] >= 3 and prefix[-1] >= 3:
            yield prefix
        return
    for k in range(1, n + 1):
        yield from compositions(n-k, prefix+(k,))

def run_top(t):
    bad = counterexample(t)
    if bad is not None:
        print("COUNTEREXAMPLE",bad,flush=True)
        return False
    return True

def run_two(a,b,start,end):
    left,right=indecomp(a),indecomp(b)
    assert a+b==11 and a>=3 and b>=3 and 0<=start<=end<=len(left)
    count=0
    for u in left[start:end]:
        for v in right:
            if not run_top(direct((u,v))):
                return 1
            count+=1
        patterns.cache_clear()
        standard.cache_clear()
        blocks.cache_clear()
    print("PASS TWO",a,b,start,end,count,flush=True)
    return 0

def run_multi(start,end):
    comps=sorted(compositions(11))
    assert len(comps)==57 and 0<=start<=end<=57
    pool={}
    count=0
    for j in range(start,end):
        sizes=comps[j]
        for k in sizes:
            if k not in pool:
                pool[k]=indecomp(k)
        pools=[pool[k] for k in sizes]
        this_count=0
        for parts in itertools.product(*pools):
            if not run_top(direct(parts)):
                print("FAILED COMPOSITION",j,sizes,flush=True)
                return 1
            this_count+=1
            count+=1
            patterns.cache_clear()
            standard.cache_clear()
            blocks.cache_clear()
        print("PASS MULTI",j,sizes,this_count,flush=True)
    print("PASS MULTI TOTAL",start,end,count,flush=True)
    return 0

if __name__ == "__main__":
    if len(sys.argv)==6 and sys.argv[1]=="two":
        sys.exit(run_two(*map(int,sys.argv[2:])))
    if len(sys.argv)==4 and sys.argv[1]=="multi":
        sys.exit(run_multi(*map(int,sys.argv[2:])))
    raise SystemExit("use: two a b start end | multi start end")
