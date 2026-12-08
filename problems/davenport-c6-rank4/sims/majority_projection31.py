#!/usr/bin/env python3
"""Integer certificate for affine majority projection bounds in F_5^4."""
from itertools import combinations_with_replacement
from math import comb
from functools import lru_cache

A = [(0,-100,100,100,100),(-88,-11,12,89,0),(-200,0,34,67,0),
     (-327,25,16,55,0),(-461,26,34,47,0),(-600,50,10,40,0),
     (-746,74,0,36,0),(-888,68,7,32,0),(-1028,80,2,29,0),
     (-1173,75,8,27,0),(-1320,87,2,24,0),(-1466,99,-1,23,0),
     (-1617,93,2,21,0)]

def check_majorants():
    nchecked=0
    for m, alpha in enumerate(A,1):
        n=2*m+1
        for c in combinations_with_replacement(range(n+1),4):
            if sum(c)>n: continue
            z=n-sum(c); M=max(c)
            B=max(0,M-m-1); w=int(z>0 and M<=m)
            features=(1,z,comb(z,2),sum(comb(t,2) for t in c),sum(comb(t,3) for t in c))
            assert 100*(4*B-w)<=sum(a*b for a,b in zip(alpha,features)),(m,c,z)
            nchecked+=1
    return nchecked

@lru_cache(None)
def possible_equal_pairs(n,cap):
    if n==0: return frozenset([0])
    return frozenset(comb(k,2)+e for k in range(1,min(cap,n)+1)
                     for e in possible_equal_pairs(n-k,k))

def bound(m,e):
    if m==0: return -3100
    if m==1: return {0:2500,1:6900,3:46900}[e]
    if m==2 and e==3: return 16900
    a0,a1,a2,a3,a4=A[m-1]; assert a4==0
    n=2*m+1; c2=comb(n,2)
    return 156*a0+31*n*a1+(6*c2+25*e)*a2+(25*c2+100*e)*a3

def dp(max_e,cap=27,forbid_small_constant=False):
    d={(0,0):0}
    for _ in range(12):
        nd={}
        for (s,t),score in d.items():
            for m in range(14-s):
                for e in possible_equal_pairs(2*m+1,cap):
                    if e+t>max_e or (forbid_small_constant and m==1 and e==3): continue
                    k=(s+m,t+e)
                    nd[k]=max(nd.get(k,-10**20),score+bound(m,e))
        d=nd
    return [d.get((13,e)) for e in range(max_e+1)]

if __name__=='__main__':
    print('integer majorant inequalities checked:',check_majorants())
    for m in range(1,14): print(m,bound(m,0),None if m==1 else 25*A[m-1][2]+100*A[m-1][3])
    a=dp(3); b=dp(3,cap=2); c=dp(3,forbid_small_constant=True)
    print('unrestricted:',a,'cap 2:',b,'no constant triple:',c)
    assert a==[35037,44237,53437,79437]
    assert b==c==[35037,44237,53437,62074]
    assert all(x<62400 for x in a[:3])
    assert all(x<62400 for x in b+c)
