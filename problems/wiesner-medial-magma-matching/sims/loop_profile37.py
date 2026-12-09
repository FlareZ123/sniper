#!/usr/bin/env python3
"""Exact loop-number feasibility for a symmetric binary A/A+B rectangle.
All B-B cells forbidden, loops allowed on A. The exact test first moves
loops to the d largest A degrees, then lays off B vertices greedily against
the largest residual A degrees, then uses ordinary Havel-Hakimi.
"""
from itertools import combinations

def simple_graphical(h):
    h=sorted(h,reverse=True)
    while h:
        d,*h=h
        if d<0 or d>len(h):return False
        if not d:return not any(h)
        for i in range(d):
            h[i]-=1
            if h[i]<0:return False
        h.sort(reverse=True)
    return True

def fixed_loops(h,g,d):
    """Return existence for exactly d loops. Inputs arbitrary integer sequences."""
    h=sorted(map(int,h),reverse=True);g=sorted(map(int,g),reverse=True)
    a=len(h)
    if not 0<=d<=a or any(x<0 for x in h+g):return False
    if sum(h)<sum(g)+d or (sum(h)-sum(g)-d)%2:return False
    for i in range(d):
        h[i]-=1
        if h[i]<0:return False
    h.sort(reverse=True)
    for k in g:
        if k>a:return False
        for i in range(k):
            h[i]-=1
            if h[i]<0:return False
        h.sort(reverse=True)
    return simple_graphical(h)

def minimum_loops(h,g,lower=0):
    h=list(map(int,h));g=list(map(int,g));s=sum(h)-sum(g)
    low=max(0,lower);low+=(s-low)%2
    for d in range(low,min(len(h),s,sum(x>0 for x in h))+1,2):
        if fixed_loops(h,g,d):return d
    return None

def exhaustive_test(maxa=4,maxb=2):
    """Enumerate all small symmetric binary allowed patterns; independently
    compare exact d feasibility on every sorted integer degree profile.
    """
    import itertools as it
    total=0
    for a in range(1,maxa+1):
        for b in range(maxb+1):
            edges=[(i,j) for i in range(a) for j in range(i,a+b)]
            seen=set()
            for k in range(1<<len(edges)):
                h=[0]*(a+b);d=0
                for l,(i,j) in enumerate(edges):
                    if k>>l&1:
                        h[i]+=1
                        if i==j:d+=1
                        else:h[j]+=1
                seen.add((tuple(sorted(h[:a],reverse=True)),tuple(sorted(h[a:],reverse=True)),d))
            for h in it.combinations_with_replacement(range(a+b+1),a):
                h=tuple(reversed(h))
                for g in it.combinations_with_replacement(range(a+1),b):
                    g=tuple(reversed(g))
                    for d in range(a+1):
                        assert fixed_loops(h,g,d)==((h,g,d) in seen),(a,b,h,g,d)
                        total+=1
            print(a,b,'profiles',len(seen),flush=True)
    print('PASS',total,'exact loop-degree triples')
if __name__=='__main__':exhaustive_test()
