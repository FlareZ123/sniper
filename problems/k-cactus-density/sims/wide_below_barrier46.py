#!/usr/bin/env python3
"""Finite diagnostics for the wide below-matching-barrier theorem.
These are independent small-graph moment checks, not a proof of eventuality.
Run alongside pendant_cap46.py.
"""
from itertools import combinations
from pendant_cap46 import pendant_signed, disjoint_count


def moments():
    empty=small=large=0
    for n in range(2,7):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            E={e for i,e in enumerate(edges) if mask>>i&1}
            deg=[sum(v in e for e in E) for v in range(n)]
            # The theorem has r<n-1, which ensures no universal vertex;
            # test every graph satisfying the weaker no-universal condition.
            if max(deg)>=n-1: continue
            r=len(E)
            S=max(deg[u]+deg[v] for u,v in edges if (u,v) not in E)
            Q={v for v in range(n) if 2*deg[v]>S}
            M=sum(d*(d-1) for d in deg)
            assert max(deg)<=S
            assert all((u,v) in E for u,v in combinations(sorted(Q),2))
            if not Q:
                assert M+2*r<=r*S
                empty+=1
                continue
            q=len(Q); g=q-1; k=S-g
            a=sum((u in Q)!=(v in Q) for u,v in E)
            b=sum(u not in Q and v not in Q for u,v in E)
            assert 2*r==q*g+2*a+2*b
            assert all(0<=deg[v]-g<=k for v in Q)
            if S<=2*g:
                assert all(deg[v]<=k for v in range(n) if v not in Q)
                assert M<=2*r*(g-1)+2*k*a+2*(k-g)*b
                small+=1
            else:
                assert 4*(M+2*r)<=2*r*(2*g+3*S)+q*g*(2*g-3*S)
                large+=1
    print('degree-moment branch checks (empty, small, large):',empty,small,large,'PASS')


def cutoffs():
    total=0
    # Test the two integer neighbors, over the whole 3/2 <= n/r < 2 window.
    for h in range(5,31):
        for m in range(2,h+1):
            for k in (3,4):
                n=(2*h-1)*m+k
                r=h*(h+1)//2+m
                if n< h+1+2*m or not (3*r<=2*n and n<2*r): continue
                p=pendant_signed(h,n-h-2,m)
                d=disjoint_count(h,n-h-2,m)
                assert ((p>d)-(p<d)) == (1 if k==4 else -1),(h,m,n,k)
                total+=1
    print('wide-window exact comparison neighbors:',total,'PASS')


if __name__=='__main__':
    moments()
    cutoffs()
