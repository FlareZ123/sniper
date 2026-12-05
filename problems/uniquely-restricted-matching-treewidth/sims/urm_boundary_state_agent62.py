from itertools import permutations
from functools import lru_cache
from math import factorial

def count_pm(rows):
    n=len(rows)
    @lru_cache(None)
    def go(i, used):
        if i==n: return 1
        free=rows[i] & ~used
        ans=0
        while free and ans<2:
            bit=free & -free; free-=bit
            ans+=go(i+1,used|bit)
        return min(2,ans)
    return go(0,0)

checks=0
for k in range(2,7):
    profiles=set()
    for order in permutations(range(k)):
        rank={v:i for i,v in enumerate(order)}
        base=[sum(1<<j for j in range(k) if rank[i]<=rank[j]) for i in range(k)]
        assert count_pm(base)==1
        profile=[]
        for i in range(k):
            for j in range(k):
                if i==j: continue
                rows=base+[(1<<k) | (1<<i)]
                rows[j] |= 1<<k
                actual=count_pm(rows)==1
                assert actual==(rank[j]<rank[i]), (order,i,j,actual)
                profile.append(actual); checks+=1
        profiles.add(tuple(profile))
    assert len(profiles)==factorial(k)
    print(k,len(profiles))
print('PASS',checks,'extension queries')
