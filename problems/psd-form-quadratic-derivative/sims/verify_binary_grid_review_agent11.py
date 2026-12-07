from fractions import Fraction as Q
from itertools import combinations
import random

def mul2(a,b):
    return (a[0]*b[0], a[0]*b[1]+a[1]*b[0], a[0]*b[2]+a[1]*b[1]+a[2]*b[0])

def add2(a,b):
    return tuple(x+y for x,y in zip(a,b))

def scale2(a,c):
    return tuple(c*x for x in a)

def pow2(a,k):
    p=(Q(1),Q(0),Q(0))
    for _ in range(k):
        p=mul2(p,a)
    return p

def direct_h(n, ds, dz, dy):
    assert ds == sum(dy)
    out=[Q(0)]*3
    for sign in (-1,1):
        for j in range(n):
            s=(Q(1),Q(ds),Q(0))
            z=(Q(sign),Q(dz),Q(0))
            S=pow2(s,2)
            Z=pow2(z,2)
            V=(Q(1),2*dy[j],sum(x*x for x in dy))
            U=add2(Z,scale2(V,-2))
            T=add2(scale2(V,2),scale2(S,-1))
            F=add2(mul2(Z,pow2(U,2)),
                   scale2(mul2(mul2(S,T),Z),Q(19,4)))
            e2=sum(Q(dy[r]*dy[k])
                   for r in range(n) for k in range(r+1,n)
                   if r!=j and k!=j)
            G=mul2(pow2(s,3),(Q(0),Q(0),e2))
            R3=pow2(add2(add2(S,Z),V),3)
            for k,p in enumerate((F,G,R3)):
                out[k]+=p[2]/n
    return tuple(out)

def direct_hB(n, dy):
    total=Q(0)
    for j in range(n):
        yjets=[(Q(i==j),Q(dy[i]),Q(0)) for i in range(n)]
        coeff=Q(0)
        for i,k,l in combinations(range(n),3):
            triple=mul2(mul2(yjets[i],yjets[k]),yjets[l])
            coeff += pow2(triple,2)[2]
        total += 2*coeff/n
    return total

rng=random.Random(1107)
checks=0
for n in range(2,31):
    for _ in range(40):
        dy=[rng.randrange(-3,4) for _ in range(n)]
        ds=sum(dy)
        dz=rng.randrange(-3,4)
        hf,hg,hr=direct_h(n,ds,dz,dy)
        S=Q(ds*ds)
        Z=Q(dz*dz)
        V=Q(sum(x*x for x in dy))
        pf=(-38+Q(76,n))*S - Q(1,2)*Z + (27+Q(32,n))*V
        pg=Q(n-2,n)*(S-V)
        pr=(126+Q(144,n))*S + 126*Z + (54+Q(72,n))*V
        assert hf==pf, (n,dy,dz,hf,pf)
        assert hg==pg, (n,dy,dz,hg,pg)
        assert hr==pr, (n,dy,dz,hr,pr)
        checks+=1

bchecks=0
for n in range(2,16):
    for _ in range(4):
        dy=[rng.randrange(-3,4) for _ in range(n)]
        assert direct_hB(n,dy)==0, (n,dy,direct_hB(n,dy))
        bchecks+=1

print(f'PASS: {checks} exact arbitrary-direction Hessian identities for n=2..30; {bchecks} direct triple-square B checks; all use Fraction arithmetic.')
