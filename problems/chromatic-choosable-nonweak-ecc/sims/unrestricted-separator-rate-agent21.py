from fractions import Fraction as F
from itertools import product

# Balanced even dual is affine in c, so rational endpoints suffice.
even = 0
for k in range(4, 33, 2):
    m = k//2
    for U,V,W in product(range(m+1),repeat=3):
        Z = k-U-V-W
        if not 0 <= Z <= m: continue
        u,v,w,z = map(lambda t:F(t,m),(U,V,W,Z))
        for c in (F(0),F(1)):
            assert u*z+v*w+(1-c)*v*z+c*(v+z-1)<=1
        even += 1

# Cross-pair dual: maximize each pair's hit product at balanced splits.
cross = 0
for k in range(3,101):
    for a in range(1,k//2+1):
        b=k-a
        bound=F(k*k//4,k*b)
        for s in range(2*a+1):
            value=F(s*s//4,k*a)+F((k-s)*(k-s)//4,k*b)
            assert value<=bound
            cross += 1
        if k%2:
            assert bound<=F(k-1,2*k)
        elif a<k//2:
            assert bound<=F(k-1,2*k-1)

# Exact type products for the even three-list and extra-S constructions.
types=0
for k in range(4,13,2):
    m=k//2
    A0=set(range(m)); A1=set(range(m,k)); B0=set(range(k,k+m)); B1=set(range(k+m,2*k))
    C=A0|B0; X=A0|B1; Y=A1|B0; Z=A1|B1
    for x,y in product(A0|A1,B0|B1):
        if x in C and y in C:continue
        hits=lambda T,colors:k-len(T&colors)
        colors={x,y}
        if (x in C) != (y in C):
            assert hits(X,colors)*hits(Y,colors)==k*(k-2)
            assert hits(Z,colors)==k-1
        else:
            assert hits(X,colors)*hits(Y,colors)==(k-1)**2
            assert hits(Z,colors)==k-2
            for c in C:
                assert hits(X,colors|{c})*hits(Y,colors|{c})==(k-1)*(k-2)
        types += 1

odd=0
for k in range(3,20,2):
    a=k//2;b=k-a
    A0=set(range(a)); A1=set(range(a,k)); B0=set(range(k,k+b)); B1=set(range(k+b,2*k))
    C=A0|B0
    X=[A0|B1|{u} for u in A1];Y=[A1|(B0-{v}) for v in B0]
    for x,y in product(A0|A1,B0|B1):
        if x in C and y in C:continue
        assert all(len(T)==k for T in X+Y)
        hit=lambda L:tuple(sum(1 for T in L if len(T&{x,y})==j) for j in range(3))
        if x in A0:
            assert hit(X)==(0,0,b) and hit(Y)==(b,0,0)
        elif y in B0:
            assert hit(X)==(b-1,1,0) and hit(Y)==(0,1,b-1)
        else:
            assert hit(X)==(0,b-1,1) and hit(Y)==(0,b,0)
        odd+=1
print(f'PASS even dual {even}; cross capacities {cross}; even types {types}; odd types {odd}')
