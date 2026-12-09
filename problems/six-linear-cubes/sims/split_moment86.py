#!/usr/bin/env python3
"""Exact certificates for A86 nonpaired moment quadrics (stdlib only)."""
from itertools import combinations, permutations
from math import gcd


def transpose(A):
    return list(map(list, zip(*A)))


def mul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in transpose(B)] for row in A]


def det(A):
    n=len(A)
    return sum((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n)) * prod(A[i][p[i]] for i in range(n)) for p in permutations(range(n)))


def prod(xs):
    v=1
    for x in xs:
        v*=x
    return v


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def mv(A,v):
    return [dot(row,v) for row in A]


def cube(v):
    return sum(x**3 for x in v)


def diag(a):
    return [[x if i==j else 0 for j in range(len(a))] for i,x in enumerate(a)]


A=[1,-55,411,846,-516,-813]
B=[5,3,36,-32,-6,-24]
C=[6,24,32,-5,-27,-30]
D=[3,30,55,-1,-33,-54]
HA=[[0,0,0,0],[9,18,18,27],[6,25,2,-11],[-15,-1,-9,15],[24,4,-17,16],[5,-7,16,-20]]
HB=[[0,8,0,0],[0,4,0,0],[1,-1,-3,-4],[0,1,0,9],[-4,1,-4,0],[-2,0,7,-7]]
HC=[[-1,2,4,0],[-2,-3,1,-9],[-1,2,-5,0],[1,-2,-4,0],[3,2,0,-4],[0,-2,5,9]]
HD=[[-3,-2,-9,-3],[-2,-4,7,6],[0,0,0,-9],[0,0,0,0],[-1,6,5,4],[1,-1,-4,6]]
DATA=[(A,[1,0,0,0,0,0],HA,8022599675640),(B,[-1,2,0,0,0,0],HB,2488320),(C,[1,0,0,1,0,0],HC,4320**2),(D,[0,0,0,-1,0,0],HD,2970**2)]
for a,e,H,d in DATA:
    assert gcd(*a)==1 and all(a) and cube(a)==0 and dot(a,e)==1
    assert mul([e,[x*x for x in a]],H)==[[0]*4,[0]*4]
    minors=[det([H[i] for i in s]) for s in combinations(range(6),4)]
    assert gcd(*minors)==1
    G=mul(mul(transpose(H),diag(a)),H)
    assert det(G)==d==-prod(a)
    assert all(sum(a[i]**3 for i in s)!=0 for k in range(1,6) for s in combinations(range(6),k))
    units=[x for x in a if x%3]
    nonunits=[x for x in a if x%3==0]
    assert len(units)==2 and sum(units)%27==0 and any(x%9 for x in nonunits)
    print('gauge, saturation, determinant, 62 subset sums, exceptional slope test PASS',a,d)

v=[-107,-8,83,59]
b=mv(HB,v)
assert b==[-64,-32,-584,523,88,382] and cube(b)==8491
assert dot([x*x for x in B],b)==dot(B,[x*x for x in b])==0
assert gcd(*v)==1
V=[[120,60,60,-174],[-48,0,-12,36],[12,15,15,-42],[12,5,5,-16]]
W=[[5,0,-15,-15],[12,20,-28,-12],[40,-20,0,-480],[20,0,-20,-180]]
assert det(V)==-17280
I=[[240 if i==j else 0 for j in range(4)] for i in range(4)]
assert mul(W,V)==mul(V,W)==I
G=mul(mul(transpose(HC),diag(C)),HC)
assert G==[[6*x for x in row] for row in [[-19,-14,18,126],[-14,20,-14,234],[18,-14,15,-261],[126,234,-261,-153]]]
assert mul(mul(transpose(V),G),V)==[[0,0,0,8640],[0,0,-8640,0],[0,-8640,0,0],[8640,0,0,0]]
assert mul(HC,V)==[[-168,0,-24,78],[-192,-150,-114,342],[-276,-135,-159,456],[168,0,24,-78],[216,160,136,-386],[264,120,144,-426]]
print('split determinant, exact denominator 240, biform matrix PASS')

b=[-2,13,-54,0,-8,55]
c=[-26,-557,-135,0,541,110]
assert mv(HD,[5,-2,-3,6])==b and mv(HD,[10,106,-29,15])==c
assert all(dot([x*x for x in D],v)==dot(D,[x*x for x in v])==0 for v in (b,c))
assert sum(x*y*z for x,y,z in zip(D,b,c))==0
f=[cube(b),3*sum(x*x*y for x,y in zip(b,c)),3*sum(x*y*y for x,y in zip(b,c)),cube(c)]
assert f==[10588,-361569,4115361,-15615223]
a0,a1,a2,a3=f
assert a1*a1*a2*a2-4*a0*a2**3-4*a1**3*a3-27*a0*a0*a3*a3+18*a0*a1*a2*a3==-27616560260115123
assert all(a0%n**3 for n in range(2,22)) and 22**3>a0
assert all((sum(f[i]*s**(3-i)*(3*t)**i for i in range(4)))%9 in (0,4,5) for s in range(9) for t in range(9))
print('literal nonpaired line coefficients, cubefree seed, discriminant, residues PASS')
