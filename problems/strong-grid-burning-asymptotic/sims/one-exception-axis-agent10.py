#!/usr/bin/env python3
"""Integer radius-group inventory for a single macroscopic exceptional axis.

Checks exact short-axis coverage budgets, retained mirror-tail inequality,
reverse effective-radius sums, and bounded high-tail spacing. No packages.
"""
from bisect import bisect_left,bisect_right


def groups(lo,hi,a):
    assert 1<=lo<=hi and a<=hi and 3*a<=2*(lo+hi)
    out=[]; used=set()
    if lo<a:
        start=lo
        if 2*lo<a:
            for r in range(lo,(a+1)//2):
                out.append((r,a-r));used.update((r,a-r))
            start=a-lo+1
        for r in range(start,a-1,2):
            out.append((r,r+1));used.update((r,r+1))
    for r in range(max(lo,a),hi+1):
        out.append((r,));used.add(r)
    out.sort(key=min)
    flat=[r for g in out for r in g]
    assert len(flat)==len(set(flat))
    assert all(lo<=r<=hi for r in flat)
    assert all(sum(g)>=a for g in out)
    assert len(out)>=hi-lo+1-max(a-lo,0)/2-2
    return out


def check(lo,hi,a):
    S=lo+hi
    inv=groups(lo,hi,a)
    rr=[min(g) for g in inv]
    maxdef=0
    for r in rr:
        if 2*r>S:break
        deficit=bisect_right(rr,r)-(len(rr)-bisect_left(rr,S-r))
        assert deficit<=12,(lo,hi,a,r,rr,deficit)
        maxdef=max(maxdef,deficit)
    rr=rr[min(20,len(rr)):]
    for i,r in enumerate(rr):
        assert r+rr[-1-i]>=S,(lo,hi,a,rr,i)
    hi_rr=[r for r in rr if 2*r>=S]
    assert len(hi_rr)>=(len(rr)+1)//2
    assert all(y-x<=3 for x,y in zip(hi_rr,hi_rr[1:]))
    return len(inv),len(rr),maxdef


def main():
    count=orig=kept=maxdef=0
    for hi in range(1,111):
      for lo in range(1,hi+1):
        for a in range(1,min(hi,2*(lo+hi)//3)+1):
          o,k,m=check(lo,hi,a)
          count+=1;orig+=o;kept+=k;maxdef=max(maxdef,m)
    print('integer inventories:',count)
    print('groups before and after constant deletion:',orig,kept)
    print('maximum mirror-tail count defect:',maxdef)
    from random import Random
    rng=Random(401201);nc=0
    for _ in range(1000):
        hi=rng.randint(100,3000);lo=rng.randint(1,hi)
        a=rng.randint(1,min(hi,2*(lo+hi)//3));check(lo,hi,a);nc+=1
    print('additional large random integer inventories:',nc)


if __name__=='__main__':main()
