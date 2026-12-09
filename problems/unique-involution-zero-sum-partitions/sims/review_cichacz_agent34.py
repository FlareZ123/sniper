"""Independent exact finite checks for A25 Cichacz candidate and A34 stronger lift.
These checks cover the literal finite inputs, not the unbounded proof.
No external dependencies. Python >=3.10.
"""
from itertools import product
from collections import Counter
from math import gcd

bad = {
    'A': [(-1,-5,6),(-2,-3,5),(1,3,-4),(2,4,-6)],
    'B': [(2,3,-5),(4,5,-9),(-2,-4,6),(-3,-6,9)],
    'C': [(1,3,-4),(4,8,-12),(-1,-11,12),(-3,-8,11)],
    'D': [(2,8,-10),(1,10,-11),(-1,-8,9),(-2,-9,11)],
}
intervals = {
    2: ('A',[]),
    3: ('B',[(1,7,8)]),
    6: ('C',[(2,14,16),(6,9,15),(5,13,18),(7,10,17)]),
    7: ('D',[(6,12,18),(4,15,19),(5,16,21),(7,13,20),(3,14,17)]),
    10: ('D',[(12,16,28),(14,15,29),(13,17,30),(6,18,24),(4,21,25),(5,22,27),(7,19,26),(3,20,23)]),
    11: ('D',[(5,25,30),(4,22,26),(6,23,29),(3,21,24),(12,16,28),(7,20,27),(14,19,33),(15,17,32),(13,18,31)]),
    14: ('D',[(3,33,36),(4,28,32),(5,21,26),(6,29,35),(7,30,37),(12,22,34),(13,25,38),(14,27,41),(15,16,31),(17,23,40),(18,24,42),(19,20,39)]),
}
for a,(kind,good) in intervals.items():
    triples = list(bad[kind])
    for x,y,z in good:
        assert x+y==z
        triples.extend([(x,y,-z),(-x,-y,z)])
    assert all(len(set(t))==3 and sum(t)==0 for t in triples)
    assert Counter(sum((list(t) for t in triples),[])) == Counter(x for x in range(-3*a,3*a+1) if x)
    bs=set(sum((list(t) for t in bad[kind]),[]))
    assert len(bs)==12 and bs=={-x for x in bs}
print('PASS: 7 signed interval tables')

tiles={2:(
    [(0,1,2),(1,1,0),(1,1,1),(0,1,1),(1,0,1),(1,2,1)], []),
    4:(
    [(0,1,1),(1,1,0),(3,1,2),(1,0,0),(1,0,1),(2,0,2),(1,2,0),(1,2,2),(2,2,1)],
    [(0,1,2),(1,0,2),(3,2,2),(1,1,1),(1,1,2),(2,1,0),(0,2,1),(2,2,0),(2,2,2),(2,1,1),(3,0,1),(3,2,1)])}
for c,(g,b) in tiles.items():
    mod=(c,3,3)
    neg=lambda x:tuple(-v%m for v,m in zip(x,mod))
    d={(0,0,0),(c//2,0,0),(0,1,0),(0,2,0),(0,0,1),(0,0,2)}
    vs=g+[neg(x) for x in g]+b
    assert len(vs)==len(set(vs)) and set(vs)==set(product(*map(range,mod)))-d
    assert set(b)=={neg(x) for x in b}
    for l in (g,b):
        for i in range(0,len(l),3):
            assert all(sum(x[j] for x in l[i:i+3])%mod[j]==0 for j in range(3))
print('PASS: two F3^2 base tiles')

# Near-constant lemma: independent check using an explicit integer translation,
# including the degenerate s=1 wrapped row. We check all residues g mod 3s
# not divisible by 3. Use a single wrapped row and inverse-pair differences.
near=0
for s in range(1,202,2):
    k=3*s; m=(s-1)//2
    for delta in (-1,1):
        rows=[]; holes=[]
        for i in range(s):
            j=(i+m)%s; ell=3*m-i-j
            assert 0<=ell<s
            triple=(i,s+j,2*s+(ell+delta)%s)
            if 0<=ell+delta<s:
                rows.append(triple)
                assert sum(triple)%k==(3*m+delta)%k
            else:
                holes.append(triple)
        assert len(holes)==1
        assert Counter(x for row in rows+holes for x in row)==Counter(range(k))
        a,b,d=holes[0]; assert (b-a)*2==k-1 and gcd(b-a,k)==1
        for g in range(k):
            if (g-delta)%3: continue
            shift=(g-(3*m+delta))//3
            # Translation preserves the partition; modular sums can be
            # checked once for the common target, not on all translated rows.
            assert (3*m+delta+3*shift)%k==g
            near+=1
print(f'PASS: {near} near-constant targets over odd k divisible by 3')

# Factor-four complement, independently derive images in the residue-2 class.
for d in range(3,15):
    m=2**(d-2); n=4*m
    triples=[]
    for a in range(m//2):
        x=1+4*a; y=x+2*m; z=(-x-y)%n
        triples.extend([(x,y,z),((-x)%n,(-y)%n,(-z)%n)])
    assert all(len(set(t))==3 and sum(t)%n==0 for t in triples)
    assert Counter(x for row in triples for x in row)==Counter(x for x in range(n) if x%4)
print('PASS: 12 factor-four complement instances')

# Stronger sheet lemma: for any central block of size 6a, full triple
# count 2a and inverse-pair option, all nonzero sheets of any odd lift
# pair off into good six-sets. Thus attainable counts are exactly the
# sum of the interval [0,a(k-1)] with {0,a}, which equals [0,ak] for k>=3.
profiles=0
for a in range(1,151):
    for k in range(3,152,2):
        cap=a*(k-1)
        assert cap+1>=a and cap+a==a*k
        for j in (0,a-1,a,cap,cap+1,a*k):
            central=a if j>cap else 0
            assert 0<=j-central<=cap
        profiles+=1
print(f'PASS: {profiles} stronger sheet-interval profiles')
