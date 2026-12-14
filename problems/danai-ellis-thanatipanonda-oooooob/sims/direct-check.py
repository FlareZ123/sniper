from functools import lru_cache
from itertools import combinations_with_replacement
@lru_cache(None)
def losing(x):
    if not x:return True
    for i,a in enumerate(x):
        if i and x[i-1]==a:continue
        y=tuple(sorted(x[:i]+x[i+1:]+((a-1,) if a>1 else ())))
        if losing(y):return False
    return not losing(tuple(a-1 for a in x if a>1))
def ideal(k,o):return (o%2==0) if k%2 else ((2*o<k and o%2==0) or (2*o>k and o%2==1))
for k in range(1,8):
    B={1:3,2:3,3:3,4:4,5:6,6:7,7:9}[k]
    count=bad=0;maxbad=-1
    for n in range(1,k+1):
        for x in combinations_with_replacement(range(1,B+1),n):
            v=losing(x)
            if n==k and k>=3 and v!=ideal(k,sum(a%2 for a in x)):maxbad=max(maxbad,x[0])
            if x[-1]==B:
                count+=1
                y=tuple(sorted(x[:-1]+(B-2,)))
                bad+=v!=losing(y)
    print(k,B,count,bad,maxbad)
assert losing((5,)*6+(6,)*6)
assert not losing((5,)*7+(6,)*5)
print('12-pile witnesses independently pass;',losing.cache_info())
