from itertools import permutations
from math import factorial
from fractions import Fraction

def level(w, refine=False):
    d=len(w);i=w.index(max(w))
    s = (w[1] != max(w[1:])) if i==0 else (w[i-1]>max(list(w[:i-1])+list(w[i+1:i+2])+[-1]))
    if refine and i in (0,d-1):
        a=w if i==0 else w[::-1]
        top=sorted(w, reverse=True)
        k=0
        while k<d and a[k]==top[k]: k+=1
        if k==3: s=not s
    return d-1-i+int(s)

def rank(w):
    r={a:i for i,a in enumerate(sorted(w))}
    return tuple(r[x] for x in w)

for d in range(5,9):
    old=new=0
    for p in permutations(range(d+1)):
        old += level(p[:-1]) < level(p[1:])
        new += level(p[:-1],True) < level(p[1:],True)
    assert new-old==2*(factorial(d-3)-factorial(d-4))
    print(d, old, new, Fraction(new,factorial(d+1)))
for d,table,n in [(3,[0,1,3,1,3,2],14),(4,[3,3,4,4,4,4,2,2,1,4,1,4,2,3,1,0,1,0,2,3,1,0,1,0],78)]:
    f=dict(zip(permutations(range(d)),table))
    score=sum(f[rank(p[:-1])]<f[rank(p[1:])] for p in permutations(range(d+1)))
    assert score==n
    print(d, Fraction(score,factorial(d+1)))
