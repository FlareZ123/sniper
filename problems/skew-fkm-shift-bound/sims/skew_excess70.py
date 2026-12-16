#!/usr/bin/env python3
"""Exact small-shape checks of the rim bound and signed merger identity.
Run: python3 skew_excess70.py 7. Uses only Python's standard library.
All-order proof is analytic; this is a finite diagnostic, not its substitute.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial, ceil
import sys


def comps(n):
    if n == 0:
        yield ()
    for w in range(1,n+1):
        for tail in comps(n-w):
            yield (w,)+tail


def shapes(n):
    for widths in comps(n):
        def go(i, starts):
            if i < 0:
                yield tuple((r,c) for r in range(len(widths))
                            for c in range(starts[r],starts[r]+widths[r]))
                return
            for d in range(max(0,widths[i+1]-widths[i]), widths[i+1]):
                yield from go(i-1,(starts[0]+d,)+starts)
        yield from go(len(widths)-2,(0,))


def check(cells):
    n=len(cells); full=(1<<n)-1
    pred=[sum(1<<j for j,(r,c) in enumerate(cells)
              if j!=i and r<=x and c<=y) for i,(x,y) in enumerate(cells)]
    adj=[sum(1<<j for j,(r,c) in enumerate(cells)
             if abs(r-x)+abs(c-y)==1) for x,y in cells]
    ideals=[I for I in range(full+1) if all(not(I>>i&1) or pred[i]&I==pred[i]
                                             for i in range(n))]
    sub={I:[J for J in ideals if J&I==J] for I in ideals}

    @lru_cache(None)
    def b(B):
        if not B: return Q(0)
        seen=B&-B
        while True:
            new=seen
            for i in range(n):
                if seen>>i&1: new|=adj[i]&B
            if new==seen: break
            seen=new
        if seen!=B:return Q(0)
        rows=[r for i,(r,c) in enumerate(cells) if B>>i&1]
        cols=[c for i,(r,c) in enumerate(cells) if B>>i&1]
        h=max(rows)-min(rows)+1;w=max(cols)-min(cols)+1
        return Q(1,(w+h-1)*comb(w+h-2,h-1))

    @lru_cache(None)
    def phi(B):
        if not b(B) or B.bit_count()<2:return Q(0)
        D=Q(0); X=(B-1)&B
        while X:
            if all(not(X>>i&1) or (pred[i]&B)&X==pred[i]&B for i in range(n)):
                D+=b(X)*b(B^X)
            X=(X-1)&B
        M=D/b(B)
        rows=[r for i,(r,c) in enumerate(cells) if B>>i&1]
        cols=[c for i,(r,c) in enumerate(cells) if B>>i&1]
        ell=max(rows)-min(rows)+max(cols)-min(cols)+1
        harmonic=sum((Q(1,j) for j in range(1,ell-1)),Q(0))
        assert M>=max(2,harmonic),(cells,B,M,ell)
        H=max(rows)-min(rows)+1; W=max(cols)-min(cols)+1
        HH=lambda d:sum((Q(1,j) for j in range(1,d+1)),Q(0))
        assert M>=max(2,2*HH(W-1)+2*HH(H-1)-2),(cells,B,M,W,H)
        return Q(B.bit_count()-1)/M

    intervals={I^J for I in ideals for J in sub[I] if b(I^J)}
    Phi=max(map(phi,intervals),default=Q(0))
    # Choose the least positive integer satisfying the coefficient-specific
    # polymer criterion, testing roots by exact rational powers.
    caps=[1]*(n+1); C0=Q(1440,163)
    for r in range(2,n+1):
        E=n-r
        bounds=[(m,max((phi(B) for B in intervals if B.bit_count()<=E+m+1),default=Q(0)),
                 4**E*comb(E+m,m)) for m in range(1,r)]
        def adequate(A):
            v=Q(A)/(C0*r)
            return all(v>=bound or v**m>=comp for m,bound,comp in bounds)
        lo,hi=1,max(1,ceil(C0*r*Phi))
        while lo<hi:
            mid=(lo+hi)//2
            if adequate(mid):hi=mid
            else:lo=mid+1
        caps[r]=lo
    A=max(caps)
    # Direct weak-map counts and Newton interpolation of n! Omega.
    f={I:int(I==0) for I in ideals}; vals=[f[full]]
    for _ in range(n):
        f={I:sum(f[J] for J in sub[I]) for I in ideals};vals.append(f[full])
    C=[0]*(n+1);base=[1];diff=vals
    for k in range(n+1):
        for j,c in enumerate(base):C[j]+=factorial(n)//factorial(k)*diff[0]*c
        diff=[y-x for x,y in zip(diff,diff[1:])]
        nb=[0]*(len(base)+1)
        for j,c in enumerate(base):nb[j]-=k*c;nb[j+1]+=c
        base=nb
    target=[sum((-1)**(r-j)*comb(n-j,r-j)*A**j*C[j] for j in range(r+1))
            for r in range(n+1)]
    total=[Q(0)]*(n+1); flags=0

    @lru_cache(None)
    def u(blocks):
        if len(blocks)==1:return Q(1)
        B=sum(blocks);m=len(blocks)-1
        if not b(B):return Q(0)
        val=phi(B)*sum((u(blocks[:j])*u(blocks[j:]) for j in range(1,len(blocks))),Q(0))/m
        assert 0<=val<=Phi**m
        E=B.bit_count()-len(blocks)
        from math import prod
        assert val<=comb(E+m,m)*b(B)/prod(b(X) for X in blocks)
        assert val<=4**E*comb(E+m,m)
        return val

    @lru_cache(None)
    def tilings(blocks):
        if not blocks:return (Q(1),)
        ans=[Q(0)]*len(blocks)
        for j in range(1,len(blocks)+1):
            for m,coef in enumerate(tilings(blocks[j:])):
                ans[m+j-1]+=u(blocks[:j])*coef
        return tuple(ans)

    def visit(I,blocks,w):
        nonlocal flags
        if not I:
            r=len(blocks);flags+=1
            z=sum(((-1)**m*Q(factorial(r),factorial(r-m)*A**m)*v
                   for m,v in enumerate(tilings(blocks))),Q(0))
            assert z>0,(cells,blocks,A,z)
            total[r]+=w*z*A**r*Q(factorial(n),factorial(r))
            return
        for J in sub[I]:
            B=I^J
            if b(B):visit(J,(B,)+blocks,w*b(B))
    visit(full,(),Q(1))
    assert total==target,(cells,A,total,target)
    return len(intervals),flags


def main(limit):
    shapes_count=interval_count=flag_count=0
    for n in range(1,limit+1):
        local=[0,0,0]
        for cells in shapes(n):
            a,b=check(cells);local[0]+=1;local[1]+=a;local[2]+=b
        print(f'n={n}: shapes={local[0]} intervals={local[1]} flags={local[2]}',flush=True)
        shapes_count+=local[0];interval_count+=local[1];flag_count+=local[2]
    print(f'PASS shapes={shapes_count} intervals={interval_count} flags={flag_count}')

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 7)
