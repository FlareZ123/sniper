from itertools import combinations
from math import prod
F=[tuple(c) for c in combinations(range(18),4) if len({x%4 for x in c})==4]
F.sort(key=lambda c:sum(1<<x for x in c))
s2=set();s3=set();L2=[0];L3=[0]
for f in F:
 s2.update(combinations(f,2));s3.update(combinations(f,3));L2.append(len(s2));L3.append(len(s3))
assert all(L3[q]>q for q in range(1,256))
assert all(L3[q]>=q for q in range(1,289))
print([(q,L2[q],L3[q]) for q in [256,283,287,288,289,321]])
F=lambda e:max(q for q in range(len(L2)) if L2[q]<=e)
print('F84..108', [F(e) for e in range(84,109)])
for e in [96,97,98,106,107,108]: print(e,[F(e-d)+prod((d+i)//3 for i in range(3)) for d in range(1,13)])
