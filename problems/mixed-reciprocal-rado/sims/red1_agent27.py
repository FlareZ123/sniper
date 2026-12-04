#!/usr/bin/env python3
"""Integer identity replay for the all-k red-1 dilation lemma.
The manuscript proves the unbounded ranges analytically; this script checks
constructive witnesses and interval inequalities, not a finite color census.
No external packages. Each witness counts k positive terms with repetitions.
"""
from collections import Counter
from math import gcd
import argparse

# (multiplicities of ell^2, 2ell, 3ell, 4), padded with red 1.
SMALL_4RED = {
    3: [(0,0,1,2),(0,0,2,0),(0,2,1,0),(0,4,0,0)],
    5: [(1,0,1,2),(2,0,0,0),(1,0,2,0),(0,0,4,0),(2,1,0,1),(1,1,2,1)],
    6: [(0,1,3,1),(2,0,0,0),(1,0,2,2),(1,1,2,0),(0,0,5,0),(2,0,1,1),(2,2,0,1)],
    7: [(1,3,0,1),(2,0,0,0),(2,0,0,2),(1,0,3,0),(1,2,2,0),(0,0,6,0),(0,2,5,0),(2,1,1,1)],
}

def check(k, ell, pairs, allowed, target=None):
    """Verify nonnegative multiplicities, range, permitted red labels, sum."""
    target = k*ell if target is None else target
    assert target in allowed and 1 <= target <= k*ell
    mult = Counter()
    for value, count in pairs:
        assert count >= 0
        if count:
            assert value in allowed and 1 <= value <= k*ell
            mult[value] += count
    assert sum(mult.values()) <= k
    mult[1] += k-sum(mult.values())
    assert sum(mult.values()) == k
    assert sum(v*c for v,c in mult.items()) == target


def three_red(k, ell, four_red):
    # 2 and ell blue, 3 red. The ell=3 case cannot occur.
    assert ell>=4 and k>2*ell
    A=2*ell-1
    allowed={1,3,2*ell,ell*ell,k*ell,4 if four_red else 4*ell}
    if k==2*ell+1:
        pairs=[(3,ell-1),(2*ell,ell-1)]
    elif k==2*ell+3 and ell%2==0:
        h=ell//2
        if four_red:
            pairs=[(ell*ell,2),(4,1),(3,(ell-4)//2)]
        elif h%2==0:
            pairs=[(ell*ell,1),(2*ell,h),(3,(3*h-2)//2)]
        else:
            pairs=[(ell*ell,1),(2*ell,h-2),(4*ell,1),(3,(3*h-3)//2)]
    else:
        D=(k-2*ell-2)*(ell-1)
        t=D//A
        t-=(t-D)%2
        assert t>=0
        s=(D-t*A)//2
        assert D-t*A==2*s
        pairs=[(ell*ell,2),(2*ell,t),(3,s)]
    check(k,ell,pairs,allowed)


def four_red(k,ell):
    # 2,3,ell blue and 4 red; ell=4 impossible.
    assert ell!=4 and k>2*ell
    allowed={1,4,2*ell,3*ell,ell*ell,k*ell}
    if ell in SMALL_4RED:
        k0=2*ell+1+(k-(2*ell+1))%(ell+1)
        q=(k-k0)//(ell+1)
        b,a,c,s=SMALL_4RED[ell][k0-(2*ell+1)]
        pairs=[(ell*ell,b+q),(2*ell,a),(3*ell,c),(4,s)]
    else:
        assert ell>=8
        T=k*(ell-1); A=2*ell-1; t0=T//A
        if ell%3:
            t=t0-2
            D=T-t*A
            u=D//ell
            while (D-ell*u)%3:u-=1
        else:
            t=t0-(t0+T)%3
            D=T-t*A
            u=D//ell
        assert 0<=u<=t and (D-ell*u)%3==0
        s=(D-ell*u)//3
        pairs=[(2*ell,t-u),(3*ell,u),(4,s)]
    check(k,ell,pairs,allowed)


def all_blue_234(k,ell):
    # 2,3,4,ell blue. Force y blue when 3ell is red and k<3ell.
    allowed={1,2*ell,3*ell,4*ell,ell*ell,k*ell}
    if k<3*ell:
        r=k-2*ell
        if r==1:
            check(k,ell,[(2*ell,1)],allowed,target=4*ell)
            return
        if r==2:
            pairs=[(ell*ell,2)]
        else:
            y=ell-r+1
            assert 2<=y<=ell and y+k-1==3*ell and y<=k
            allowed.add(ell*y)
            if r==3:
                pairs=[(ell*y,1),(ell*ell,1),(3*ell,1)]
            else:
                pairs=[(ell*y,2),(4*ell,2),(3*ell,r-4)]
    else:
        k0=3*ell+(k-3*ell)%(ell+1)
        q=(k-k0)//(ell+1)
        r=k0-3*ell
        if r<=ell-2:
            t=ell+r; S=k0-2
        elif r==ell-1:
            t=ell-1; S=k0-3
        else:
            t=ell; S=k0-3
        extra=S-2*t
        assert 0<=extra<=2*t
        z=extra//2; y=extra%2
        pairs=[(ell*ell,q),(2*ell,t-z-y),(3*ell,y),(4*ell,z)]
    check(k,ell,pairs,allowed)


def two_red(k,ell):
    # Check all interval growth steps. No enumeration of arbitrary colors.
    A=(k+ell-1)//ell; B=2*k//ell
    assert 3<=A<B<=k
    while True:
        # For t=0,...,k, combine t entries in [A,B] with k-t in [1,2].
        # Adjacent gap is affine in t with nonpositive slope.
        assert A-1-k<=1 and A+1-B<=0
        assert k*B>=k
        if B>=ell:return
        Bnew=k*B//ell
        assert Bnew>B and Bnew<=k
        B=Bnew


def linear_band(k,ell):
    # Independent identity checks of Agent56's ell<k<=2ell argument.
    allowed={1,ell*ell,k*ell}
    if k==ell+1:
        check(k,ell,[(ell*ell,1)],allowed)
        return
    if k<2*ell:
        r=k-ell; s=ell-r+1
        assert 2<=s<=ell-1 and s+k-1==2*ell
        check(k,ell,[(ell*s,1),(2*ell,r-1)],allowed|{ell*s,2*ell})
    # If 2 red and least blue b>=3, exact intervals after forcing b+2 red.
    for b in range(3,ell+1):
        assert b+2<=k and k-1<=2*ell<=(k-1)*(b-1)
        assert b+1-3*(b-2)<=1
        assert k<=ell*b<=k*b<=k*(b+2)-6


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-ell',type=int,default=200)
    ap.add_argument('--max-ratio',type=int,default=12)
    args=ap.parse_args()
    counts=Counter()
    for ell in range(3,args.max_ell+1):
        for k in range(ell+1,2*ell+1):
            linear_band(k,ell);counts['linear-band']=counts['linear-band']+1
        for k in range(2*ell+1,args.max_ratio*ell+1):
            two_red(k,ell);counts['2-red']+=1
            if ell!=3:
                for four in (False,True):
                    if ell==4 and four:continue
                    three_red(k,ell,four);counts['3-red']+=1
            if ell!=4:
                four_red(k,ell);counts['4-red']+=1
            all_blue_234(k,ell);counts['234-blue']+=1
    print(dict(counts),'all PASS')
    print('max-ell',args.max_ell,'max-ratio',args.max_ratio)

if __name__=='__main__': main()
