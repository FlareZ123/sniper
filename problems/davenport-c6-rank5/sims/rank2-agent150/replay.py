# Independent checks of reused projection data, and of the exact orientation domain.
import sys
from itertools import product
from pathlib import Path
def trits(x):
    return [(x//3**i)%3 for i in range(4)]
def add(x,y):
    return sum(((a+b)%3)*3**i for i,(a,b) in enumerate(zip(trits(x),trits(y))))
def dot(x,y):
    return sum(a*b for a,b in zip(trits(x),trits(y)))%3
def sums(xs):
    s={0}
    for x in xs:
        s |= {add(x,y) for y in s}
    return s
rows=[list(map(int,l.split())) for l in Path(sys.argv[1]).read_text().splitlines() if l.strip()]
assert len(rows)==10
for a,b,l in [(1,12,24),(1,13,24),(1,14,24),(4,10,26),(4,13,17),(4,14,8)]:
    w=[1,3,9,a,b]
    assert (dot(l,27),dot(54,27))==(0,2)
    assert all(dot(54,x)==0 for x in w)
    z=sums(w)
    full={(i,j) for i,j in product(range(3),repeat=2) if sum(dot(l,x)==i and dot(54,x)==j for x in z)==9}
    assert full=={(0,0),(2,0)}
q=[line.split() for line in Path(sys.argv[2]).read_text().splitlines() if line.strip()]
assert len(q)==11200 and len(set(tuple(x) for x in q))==11200
assert all(len(a)==len(b)==15 and a<b and a[0]==b[0]=='0' and sum(map(int,a))%3==sum(map(int,b))%3==1 for _,a,b in q)
assert len({i for i,a,b in q})==21
print("PASS: common one-singleton full fibers; 11200 distinct strict canonical row pairs")
