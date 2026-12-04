#!/usr/bin/env python3
"""Exhaustive exact signed-quotient census through degree 10."""
from itertools import product

LIMIT = 2278
EXPECTED = [0,0,1,0,4,2,15,13,57,63]
SURVIVOR = (0,1,2,3,4,5,7,10)
SECOND = (0,1,2,3,5,6,7,10)

def decrease(digits):
    a = [1]
    even = [j for j in digits if j % 2 == 0]
    odd = [j for j in digits if j % 2 == 1]
    for n in range(1,LIMIT+1):
        a.append(sum(a[(n-j)//2] for j in (odd if n%2 else even) if j<=n))
        if a[n]<a[n-1]:
            return n,a[n-1],a[n]
    return None

def main():
    counts=[]; survivors=[]; rejected=0
    for d in range(1,11):
        count=0
        for inside in product((0,1), repeat=d-1):
            p=(1,)+inside+(1,)
            if sum(p[::2])!=sum(p[1::2]): continue
            q=[1]
            for x in p[1:-1]: q.append(x-q[-1])
            assert p[-1]==q[-1]
            if min(q)>=0: continue
            count+=1
            digits=tuple(i for i,x in enumerate(p) if x)
            witness=decrease(digits)
            if digits==SECOND: assert witness==(2278,246849,246846)
            if witness is None: survivors.append(digits)
            else: rejected+=1
        counts.append(count)
    assert counts==EXPECTED
    assert rejected==154 and survivors==[SURVIVOR]
    # Check the two symbolic H recurrences in the analytic proof.
    q=[1,0,1,0,1,0,0,1,-1,1]
    from collections import Counter
    expected=[{0:1,1:2,2:1,4:-1,6:1},
              {0:1,1:1,2:1,3:1,4:1,6:-1}]
    for r in (0,1):
        row=Counter()
        for i,c in ((0,1),(1,1),(2,1),(4,-1)):
            for j,u in enumerate(q):
                if (r-i-j)%2==0: row[(i+j-r)//2]+=c*u
        assert {k:v for k,v in row.items() if v}==expected[r]
    print("PASS: 155 balanced signed masks; 154 rejected, unique degree-ten analytic survivor")
if __name__=="__main__": main()
