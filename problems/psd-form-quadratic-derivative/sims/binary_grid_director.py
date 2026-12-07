from fractions import Fraction as Q
from itertools import combinations

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def scale(a,c): return tuple(c*x for x in a)
def mul(a,b): return tuple(sum(a[i]*b[k-i] for i in range(k+1)) for k in range(3))
def power(a,k):
    p=(Q(1),Q(0),Q(0))
    for _ in range(k): p=mul(p,a)
    return p

def sum_poly(seq):
    p=(Q(0),Q(0),Q(0))
    for a in seq: p=add(p,a)
    return p

def hessians(n, ds, dz, dy):
    assert ds == sum(dy)
    out=[Q(0)]*4
    for sign in (-1,1):
        for j in range(n):
            s=(Q(1),Q(ds),Q(0)); z=(Q(sign),Q(dz),Q(0))
            y=[(Q(i==j),Q(dy[i]),Q(0)) for i in range(n)]
            S,Z=power(s,2),power(z,2)
            V=sum_poly(power(a,2) for a in y)
            T=add(scale(V,2),scale(S,-1))
            F=add(mul(Z,power(add(Z,scale(V,-2)),2)),scale(mul(mul(S,T),Z),Q(19,4)))
            triples=[mul(mul(y[i],y[k]),y[l]) for i,k,l in combinations(range(n),3)]
            G=mul(power(s,3),sum_poly(triples))
            B=sum_poly(power(a,2) for a in triples)
            R3=power(add(add(S,Z),V),3)
            for k,p in enumerate((F,G,B,R3)): out[k]+=2*p[2]
    return tuple(a/(2*n) for a in out)

nodes=[(Q(8192,621),1,0,Q(69,64)),(Q(8192,621),0,1,Q(69,64)),
       (Q(9472,621),1,0,0),(Q(9472,621),0,1,0),
       (Q(112,9),Q(1,2),Q(1,2),0),(Q(13,48),0,0,1)]
for a in range(4):
    for c in range(4-a):
        b=3-a-c
        hs=2*a*(2*a-1)+2*c*(2*c-1)+8*a*c*(Q(2,9)-1)
        hz=2*b*(2*b-1)
        assert hs+Q(10,9)*hz == sum(w*x**a*y**c*z**b for w,x,y,z in nodes)
assert all(w>0 for w,*_ in nodes)

for n in range(9,17):
    hz=hessians(n,0,1,[0]*n)
    hs=hessians(n,1,0,[1]+[0]*(n-1))
    hy=hessians(n,0,0,[1,-1]+[0]*(n-2))
    assert hz[:3] == (Q(-1,2),0,0)
    assert hs[:3] == (-11+Q(108,n),0,0)
    assert hy[1:3] == (-2*Q(n-2,n),0)
    assert hz[3]==126 and hs[3]<=396
    eps=Q(1,4000)
    if n>=10:
        bz=hz[0]+eps*hz[3]; a=hs[0]+eps*hs[3]
        gamma=(hy[0]+eps*hy[3])/2
        c=(gamma-a/2)*Q(n,n-2)
        assert bz<0 and a<0
        assert (hy[0]+c*hy[1]+eps*hy[3])/2==a/2
        assert hs[0]+c*hs[1]+eps*hs[3]==a
print('PASS: 10 exact degree-three cubature identities; 24 direct directional Hessian tests; 7 strict adjusted witnesses.')
