from itertools import combinations
from collections import Counter
F = [tuple(map(int,f)) for f in '''
12345 12347 12348 12349 12356 12357 12358 12367 12368 12378
12379 12456 12458 12468 12479 12489 12567 12569 12579 12589
12678 12679 13457 13468 13469 13478 13568 13578 13579 13589
13678 13689 14567 14569 14578 14589 14678 14679 14689 15689
15789 16789 23459 23467 23469 23489 23567 23589 23689 23789
24567 24568 24569 24578 24789 25678 25789 26789 34567 34568
34579 34589 34789 35679 35689 35789 36789 45679 46789 56789
'''.split()]
V=range(1,10)
assert len(F)==len(set(F))==70 and set(F)<=set(combinations(V,5))
C=Counter(r for f in F for r in combinations(f,4))
assert set(C)==set(combinations(V,4)) and min(C.values())>=2
assert Counter(C.values())=={2:62,3:35,4:24,5:5}
counts=[sum(v not in f for f in F) for v in V]
assert counts==[28,32,32,34,31,32,31,29,31]
rows=list(combinations(range(2,10),4))
M=[[sum((-1)**i for i in range(5) if f[:i]+f[i+1:]==r) for f in F] for r in rows]
det=1; piv=[]
while M:
    p=next(i for i,row in enumerate(M) if abs(row[0])==1)
    piv.append(p);row=M.pop(p);v=row[0];det*=(-1)**p*v
    M=[[a-r[0]*v*b for a,b in zip(r[1:],row[1:])] for r in M]
assert det==1
print('PASS: 70 distinct facets, all 126 ridge degrees >=2, signed determinant +1, deletion counts', counts)
