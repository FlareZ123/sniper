from fractions import Fraction as F
from itertools import product, combinations

# Exact rational charge lower bounds and uniform rank margins.
for n in range(28,32):
    T=2*n-49
    a0=2 if n<31 else 3
    ds=[F(d-5)+F(6*(n-1-6*d),7+n-1-6*d) for d in (2,3,4)]
    assert min(ds)>0
    b=min(ds+[F(6*a0,7+a0)])
    assert (7+a0)*b>T
    print(n, 'slack', T, 'oversize lower', (7+a0)*b)
assert 13*min(F(4,3), F(33,25), F(34,19),F(23,13))>13
for n in (28,29):
    a=n-25
    h=(2*n-49)//(F(3,4)*a-1)
    assert 6*a-h>2*n-49
for n in (29,30,31):
    for A in range(1,(2*n-49)//6+1):
        assert 49-n+6*A>n-7-A and 31-n+A<4
    assert n-(2*n-49)//2>n-7
    assert F(31-n)<4*F(3,5) and F(3,5)*(37-n)<5
for r in range(4):
    for e in product(range(3),repeat=7):
        if sum(e)<=3-r:
            assert F(sum(i*i for i in e),4-r)<=F(4,3)
assert 7*F(9,4)+14*F(4,3)==F(413,12)<35

# GF(4) = F2[t]/(t^2+t+1), polynomial-basis encoding.
def mul(a,b):
    out=0
    while b:
        if b&1: out^=a
        b>>=1; a<<=1
        if a&4: a^=7
    return out

def norm(v):
    a=next(x for x in v if x)
    inv=next(x for x in range(1,4) if mul(a,x)==1)
    return tuple(mul(x,inv) for x in v)

P=sorted({norm(v) for v in product(range(4),repeat=3) if any(v)})
L=[{p for p in P if mul(p[0],l[0])^mul(p[1],l[1])^mul(p[2],l[2])==0} for l in P]
H={norm((t,mul(t,t),1)) for t in range(4)}|{(1,0,0),(0,1,0)}
assert len(P)==len(L)==21 and len(H)==6 and all(len(l)==5 and len(l&H) in (0,2) for l in L)
X=[(p,i) for p in P for i in range(1+(p in H))]
D=next(l for l in L if not l&H)
xs=sorted(D)
E=[]
for l in L:
    if l==D: continue
    b={x for x in X if x[0] in l}
    if not l&H:
        (p,)=l&D; i=xs.index(p)
        b|={(xs[(i+1)%5],0),(xs[(i+2)%5],0)}
    E.append(b)
assert len(X)==27 and len(E)==20 and all(len(e)==7 for e in E)
assert all(len(a&b)<=5 for a,b in combinations(E,2))
assert all(any(a in e and b in e for e in E) for a,b in combinations(X,2))
print('PASS: 27 vertices, 20 distinct 7-edges, all 351 pairs covered, maximum intersection', max(len(a&b) for a,b in combinations(E,2)))
