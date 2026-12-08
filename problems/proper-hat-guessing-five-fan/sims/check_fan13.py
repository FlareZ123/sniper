from itertools import product, combinations
from collections import Counter
B=((6,5,5,2,6,3),(4,5,5,3,6,3),(4,1,4,2,6,1),(6,1,5,3,6,3),(4,1,4,2,2,3),(4,1,5,2,2,1))
C=((4,3,4,3,3,3),(6,1,6,6,6,1),(2,5,1,2,2,2),(5,5,5,6,2,5),(6,1,1,1,6,1),(4,4,4,3,4,3))

def missed(x,a,b,c,d):
    A,Bb,Cc,D=((y-x)%7 for y in (a,b,c,d))
    assert all(1<=y<=6 for y in (A,Bb,Cc,D))
    return not any((A==2*Bb%7, Bb==B[A-1][Cc-1], Cc==C[Bb-1][D-1], D==5*Cc%7))

rim_count=full_count=pair_count=0
miss_hist=Counter()
for a,b,c,d in product(range(7),repeat=4):
    if a==b or b==c or c==d: continue
    rim_count+=1
    xs=[x for x in range(7) if x not in (a,b,c,d)]
    full_count+=len(xs)
    pair_count+=len(list(combinations(xs,2)))
    bad=[x for x in xs if missed(x,a,b,c,d)]
    miss_hist[len(bad)]+=1
    assert len(bad)<=1, (a,b,c,d,bad)
    # Direct hub decoder: choose the first failure if any, otherwise zero.
    hub=bad[0] if bad else 0
    assert all(not missed(x,a,b,c,d) or x==hub for x in xs)
assert (rim_count,full_count,pair_count)==(1512,5250,6720)
assert miss_hist=={0:168,1:1344}
print(rim_count,full_count,pair_count,dict(sorted(miss_hist.items())))
