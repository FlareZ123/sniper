#!/usr/bin/env python3
"""Finite diagnostics of the star-sum lemmas; the proof itself is analytic."""
from itertools import combinations

def check(R=14):
    nsum=n2=n3=0
    for r in range(1,R+1):
        for t in range(1,r+1):
            if 3*r>5*t-2:continue
            for tup in combinations(range(r),t):
                S=set(tup)
                sums={s+z for s in S for z in S}
                assert set(range(2*r-2*t,2*t-1))<=sums
                nsum+=1
                # For each possible nonnegative difference d and lower
                # coordinate U, test the exact mixed star condition.
                for d in range(1,2*t):
                    for u in range(-r,2*t):
                        if d+max(r,u)<2*t:
                            assert any(s+d in S and r+s>=u for s in S)
                            n2+=1
                # Store the largest reachable first coordinate in each
                # difference class for the two-plus-one star triple.
                mx={}
                for s in S:
                    for z in sums:
                        X,Y=2*r+s,r+z
                        mx[X-Y]=max(mx.get(X-Y,-10**10),X)
                for z in range(2*r-3*t+2,3*t-r):
                    # Condition (3) allows arbitrary integer U,V but
                    # V=U-z, so test only the maximal permitted U.
                    u=min(2*r+t-1,3*t-2+z)
                    assert mx.get(z,-10**10)>=u,(r,t,tup,z,u,mx)
                    n3+=1
    print('PASS',nsum,'dense subsets;',n2,'mixed-star tests;',n3,'maximal triple-star targets')
if __name__=='__main__':check()
