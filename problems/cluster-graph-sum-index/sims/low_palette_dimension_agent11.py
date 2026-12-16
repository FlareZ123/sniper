from collections import Counter
from itertools import combinations
import sys
hist=Counter()
for line in open(sys.argv[1]):
    u,d,*z=map(int,line.split())
    assert len(z)==9*d and d in (1,2)
    a=[tuple(z[i:i+d]) for i in range(0,len(z),d)]
    assert len(set(a))==9
    assert len({tuple(x+y for x,y in zip(p,q)) for p,q in combinations(a,2)})==u
    if d==2:
        assert any((q[0]-p[0])*(r[1]-p[1])==(q[1]-p[1])*(r[0]-p[0])
                   for p,q,r in combinations(a,3))
    hist[u,d]+=1
assert hist=={(20,1):12,(20,2):4,(21,1):57,(21,2):16,(22,1):233,(22,2):39},hist
print("PASS",sorted(hist.items()))
