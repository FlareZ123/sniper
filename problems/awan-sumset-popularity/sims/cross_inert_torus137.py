#!/usr/bin/env python3
"""Exact certificate for cross-inert-torus-agent137.md; standard library only."""
from functools import lru_cache
from itertools import product
from math import comb, gcd, isqrt, prod

# Each entry: witness and complete prime factorization of n-1.
CERT = {
    319201: (23, {2:5,3:1,5:2,7:1,19:1}),
    3830413: (5,{2:2,3:1,319201:1}),
    15321653: (2,{2:2,3830413:1}),
    1567: (3,{2:1,3:3,29:1}),
    30124009: (13,{2:3,3:3,89:1,1567:1}),
    2168928649: (7,{2:3,3:2,30124009:1}),
    997707178541: (3,{2:2,5:1,23:1,2168928649:1}),
    127: (3,{2:1,3:2,7:1}),
    2287: (19,{2:1,3:2,127:1}),
    6257: (3,{2:4,17:1,23:1}),
    113: (3,{2:4,7:1}),
    101: (2,{2:2,5:2}),
    809: (3,{2:3,101:1}),
    1619: (2,{2:1,809:1}),
    6220199: (13,{2:1,17:1,113:1,1619:1}),
    27592960072832711: (7,{2:1,5:1,31:1,2287:1,6257:1,6220199:1}),
    179: (2,{2:1,89:1}),
    359: (7,{2:1,179:1}),
    19387: (2,{2:1,3:3,359:1}),
    77549: (2,{2:2,19387:1}),
    2351: (13,{2:1,5:2,47:1}),
    883: (2,{2:1,3:2,7:2}),
    3533: (2,{2:2,883:1}),
    402763: (3,{2:1,3:1,19:1,3533:1}),
    49242609907: (3,{2:1,3:1,7:1,41:1,71:1,402763:1}),
    38898510299495953: (20,{2:4,3:1,7:1,2351:1,49242609907:1}),
}

@lru_cache(None)
def prime(n):
    if n <= 100:
        assert n > 1 and all(n % d for d in range(2, isqrt(n)+1))
        return True
    a, f = CERT[n]
    assert prod(q**v for q,v in f.items()) == n-1
    assert all(prime(q) for q in f)
    assert pow(a,n-1,n) == 1
    assert all(gcd(pow(a,(n-1)//q,n)-1,n)==1 for q in f)
    return True

def mul(z,w,d,mod=None):
    a,b=z; c,e=w
    u,v=a*c+d*b*e,a*e+b*c
    return (u,v) if mod is None else (u%mod,v%mod)

def conj(z):
    return z[0],-z[1]

def norm(z,d):
    return z[0]**2-d*z[1]**2

def quotient(z,w,d,mod):
    a,b=mul(z,conj(w),d,mod)
    k=pow(norm(w,d),-1,mod)
    return a*k%mod,b*k%mod

def bit(a,p):
    z=pow(a%p,(p-1)//2,p)
    assert z in (1,p-1)
    return int(z==p-1)

def check_witness():
    a,b=146022,161274
    D=comb(a+4,4)+comb(b+4,4)
    M,L=12*D+1,384*D+7
    E=L-25
    assert D==47133446487743932175
    assert comb(183395,4)==47132938214651085720<D
    assert D<comb(183396,4)==47133966240698342985
    assert D>8641008042600770005
    FM={37:1,15321653:1,997707178541:1}
    FL={19:2,23:1,79:1,27592960072832711:1}
    FE={2:1,3:1,77549:1,38898510299495953:1}
    for n,f in [(M,FM),(L,FL),(E,FE)]:
        assert prod(p**e for p,e in f.items())==n
        assert all(prime(p) for p in f)
    x,y=2*a+5,2*b+5
    S,T,P=x*x+y*y,x*x-y*y,x*y
    s,t,U=(S-10)//8,T//8,S-5
    assert (s,t)==(23666632025,-2343477426)
    assert norm((s,t),-1)==M and norm((U,P),2)==L
    assert U%19==P%19==0 and bit(2,19)==1
    G=list(FM)
    ps=[(6,-1),(3398,1943),(898115,-437146)]
    assert [norm(z,-1) for z in ps]==G
    assert all(p%4==1 for p in G)
    z=(1,0)
    for w in ps:
        z=mul(z,w,-1)
    units=[(1,0),(-1,0),(0,1),(0,-1)]
    assert (s,t) in [mul(z,u,-1) for u in units]
    ratios=[quotient(conj(z),z,-1,19) for z in ps]
    assert ratios==[(3,7),(4,2),(4,2)]
    def maskproduct(mask):
        z=(1,0)
        for i,w in enumerate(ratios):
            if (mask>>i)&1:
                z=mul(z,w,-1,19)
        return z
    residues=[maskproduct(m) for m in range(8)]
    assert residues==[(1,0),(3,7),(4,2),(17,15),(4,2),(17,15),(12,16),(0,18)]
    mu4={(a%19,b%19) for a,b in units}
    assert [m for m,z in enumerate(residues) if z in mu4]==[0,7]

    # Reconstruct the old joint Kummer rows (mu, G, R).
    R=[q for q in FL if q%8 in (1,7)]
    assert len(R)==3 and all(FL[q]==1 for q in R)
    rows=[]
    for p in G:
        rows.append(sum(bit(q,p)<<(1+len(G)+j) for j,q in enumerate(R)))
    for q in R:
        rows.append(sum(bit(p,q)<<(1+j) for j,p in enumerate(G)))
    for c,e in FE.items():
        if c!=2 and (c%4==1 or e%2==1):
            rows.append(sum(bit(p,c)<<j for j,p in enumerate([2]+G+R)))
    assert rows==[48,48,0,6,6,0,93,13,80],rows
    allowed=[w for w in range(1<<(1+len(G)+len(R)))
             if all((w&r).bit_count()%2==0 for r in rows)]
    masks=sorted({(w>>1)&7 for w in allowed})
    assert masks==[0,3,4,7]
    print("PASS exact isolated level",D,"prime nodes",prime.cache_info().currsize,
          "old joint masks",masks,"full torus masks",[0,7])

def check_small():
    # Direct norm-one cardinality, including odd-order quotients at prime powers.
    primes=[3,5,7,11,13,17,19,23,29,31]
    groups=0
    for p in primes:
        for d in [-1,2]:
            for j in [1,2] if p<=13 else [1]:
                n=p**j
                size=sum((a*a-d*b*b-1)%n==0 for a,b in product(range(n),repeat=2))
                assert size==p**(j-1)*(p-(-1 if bit(d,p) else 1))
                if d==-1 and p%8 in [3,5]:
                    assert size%4==0 and size//4%2==1
                if d==2 and p%4==3:
                    z=(1,0); orbit=set()
                    while z not in orbit:
                        orbit.add(z)
                        z=mul(z,(3,2),2,n)
                    units=orbit|{((-a)%n,(-b)%n) for a,b in orbit}
                    assert size%len(units)==0 and size//len(units)%2==1
                groups+=1
    core_checks=0
    for x in range(5,76,2):
        for y in range(5,76,2):
            S,T,P=x*x+y*y,x*x-y*y,x*y
            s,t,U=(S-10)//8,T//8,S-5
            M,L=norm((s,t),-1),norm((U,P),2)
            assert L==32*M-25
            for p in primes:
                if p==5: continue
                m=p
                while s%m==t%m==0:
                    assert U%m==5%m and P%m in [5%m,-5%m]
                    m*=p
                    core_checks+=1
                m=p
                while U%m==P%m==0:
                    assert (8*s)%m==(-5)%m and (8*t)%m in [5%m,-5%m]
                    m*=p
                    core_checks+=1
    print("PASS",groups,"torus sizes and",core_checks,"cross-core prime-power checks")

if __name__=="__main__":
    check_witness()
    check_small()
