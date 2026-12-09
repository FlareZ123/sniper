"""Exact necessary weight patterns; no geometric realizability claimed."""
from itertools import product
from collections import Counter

WEIGHTS=(32,16,8,4,2,1)
def comps(k,n):
    if k==1:
        yield (n,)
    else:
        for a in range(n+1):
            for b in comps(k-1,n-a):
                yield (a,)+b

def wt(c):
    return sum(a*b for a,b in zip(c,WEIGHTS))

def profiles(c):
    return [p for p in product(*(range(a+1) for a in c))
            if wt(p)==64 and 4<=sum(p)<=9]

def admissible(c):
    if wt(c)<96:
        return False
    ps=profiles(c)
    return bool(ps) and all(a==0 or (any(p[i]>0 for p in ps)
                       and any(p[i]<a for p in ps)) for i,a in enumerate(c))

def maxdim(c):
    return max(i+1 for i,a in enumerate(c) if a)

def unique_next(c):
    d=maxdim(c)
    return d>=2 and c[d-1] in (2,3) and c[d-2]==1

def four_tail(c):
    return maxdim(c)==5 and c[4]==4 and c[3]==0 and c[2]==1

all_counts=[c for c in comps(6,10) if admissible(c)]
assert len(all_counts)==162
print('initial:',len(all_counts),sorted(Counter(c[0] for c in all_counts).items()))
a=[c for c in all_counts if c[0]<=2]
b=[c for c in a if maxdim(c)>=3]
c=[c for c in b if not unique_next(c)]
d=[c for c in c if not four_tail(c)]
assert list(map(len,(a,b,c,d)))==[130,129,96,94]
assert Counter(map(maxdim,d))=={3:22,4:51,5:21}
assert Counter(p[0] for p in d)=={0:19,1:37,2:38}
assert all(unique_next(p) for p in b if maxdim(p)==6)
print('after filters:',list(map(len,(a,b,c,d))))
print('residual by highest codimension:',sorted(Counter(map(maxdim,d)).items()))
print('residual by number of half blocks:',sorted(Counter(p[0] for p in d).items()))
