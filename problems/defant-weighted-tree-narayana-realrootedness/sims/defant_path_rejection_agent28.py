#!/usr/bin/env python3
"""Independent exact reconstruction and rational-sign rejection certificate."""
from math import comb, gcd
from itertools import product
from functools import reduce, lru_cache

A = (44,1,1,1,22,39)
M = (2,1,1,2,11)
B = 100000000
POINTS = [-53167898008, -30515860391, -6555867434, -3768438371, -1970706073, -1358384615, -978480544, -711168400, -562066887, -448602896, -360726616, -300197483, -255378964, -211330012, -183719395, -157202495, -136005401, -121788116, -103787494, -93021843, -82985947, -72689519, -66375973, -57793375, -52464675, -48094296, -42091147, -38697063, -34358038, -31021369, -28680079, -25098749, -23059453, -20846877, -18499823, -17005574, -14856211, -13608044, -12417944, -10700229, -9787566, -8598340, -7594867, -6878513, -5801492, -5142827, -4551712, -3831911, -3324029, -2696574, -2296300, -1976366, -1487508, -1234434, -922171, -636191, -515500, -302546, -178322, 0]

@lru_cache(None)
def nar(q):
    p = []
    for j in range(1,q+1):
        num = comb(q,j)*comb(q,j-1)
        assert num % q == 0
        p.append(num//q)
    return p

def mul(p,q):
    r = [0]*(len(p)+len(q)-1)
    for j,b in enumerate(q):
        for i,c in enumerate(p):
            r[i+j] += b*c
    return r

def literal():
    d = sum(A)+sum(M)-len(A)
    p = [0]*(d+1)
    seen = set()
    for t in product(*(range(v+1) for v in M)):
        q = tuple(A[i]+(M[i-1]-t[i-1] if i>0 else 0)+(t[i] if i<len(M) else 0) for i in range(len(A)))
        assert q not in seen and min(q)>0
        seen.add(q)
        r = [1]
        for x in q:
            r = mul(r,nar(x))
        assert len(r)==d+1
        p = [x+y for x,y in zip(p,r)]
    assert len(seen)==432
    return p

def gamma_from_direct(p):
    d=len(p)-1
    r=p[:]
    g=[]
    for i in range(d//2+1):
        c=r[i]
        g.append(c)
        for j in range(d-2*i+1):
            r[i+j]-=c*comb(d-2*i,j)
    assert r==[0]*(d+1)
    return g

def homogeneous(p,a,b):
    v=p[-1]
    h=b
    for c in p[-2::-1]:
        v=v*a+c*h
        h*=b
    return v

def prim(r):
    while r and not r[-1]:
        r.pop()
    if not r:
        return []
    h=reduce(gcd,r,0)
    assert h>0
    return [v//h for v in r]

def chain(poly):
    u=prim(poly[:])
    v=prim([j*poly[j] for j in range(1,len(poly))])
    res=[]
    while v:
        res.append((len(u)-1,(u[-1]>0)-(u[-1]<0),(u[0]>0)-(u[0]<0)))
        w=u[:]
        while len(w)>=len(v):
            c=w[-1]
            b=v[-1]
            s=len(w)-len(v)
            w=[abs(b)*x for x in w]
            for i,z in enumerate(v):
                w[i+s]-=c*((b>0)-(b<0))*z
            w=prim(w)
        u,v=v,[-x for x in w]
    return res+[(len(u)-1,(u[-1]>0)-(u[-1]<0),(u[0]>0)-(u[0]<0))]

if __name__ == '__main__':
    p=literal()
    g=gamma_from_direct(p)
    assert len(p)==120 and len(g)==60
    assert g[0]==432 and g[-1]==12948187387986441329434192879200 and all(c>0 for c in g)
    assert len(POINTS)==60 and POINTS[-1]==0 and all(a<b for a,b in zip(POINTS,POINTS[1:]))
    assert all(homogeneous(g,n,B)*(-1 if i%2==0 else 1)>0 for i,n in enumerate(POINTS))
    assert chain(g)==[(j,1,1) for j in range(59,-1,-1)]
    assert all(p[i]**2>=p[i-1]*p[i+1] for i in range(1,len(p)-1))
    print('432 literal lattice points, direct degree 119, gamma degree 59')
    print('60 ordered rational points alternate signs: 59 distinct negative gamma roots')
    print('Corrected Sturm: V(-infinity)=59, V(0)=0; all gamma roots negative')
