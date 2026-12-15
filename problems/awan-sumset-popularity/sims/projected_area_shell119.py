#!/usr/bin/env python3
"""Exact finite diagnostics of the contraction, hull, and modular shell lemmas."""
import itertools
import math
import random
from collections import Counter

def cross(a,b):
    return a[0]*b[1]-a[1]*b[0]

def sub(a,b):
    return (a[0]-b[0],a[1]-b[1])

def hull(v):
    v=sorted(set(v))
    def half(v):
        H=[]
        for a in v:
            while len(H)>1 and cross(sub(H[-1],H[-2]),sub(a,H[-1]))<=0:
                H.pop()
            H.append(a)
        return H
    return half(v)[:-1]+half(v[::-1])[:-1]

def polygon(v):
    H=hull(v)
    m=sum(cross(H[i],H[(i+1)%len(H)]) for i in range(len(H)))
    B=sum(math.gcd(*map(abs,sub(H[i],H[(i+1)%len(H)]))) for i in range(len(H)))
    return H,m,B

def ehr(m,B,h):
    return (m*h*h+B*h)//2+1

def check_shells():
    count=0
    for m in range(1,21):
        uvs=Counter(math.gcd(u,v,m) for u in range(m) for v in range(m))
        phi=lambda d:sum(math.gcd(i,d)==1 for i in range(1,d+1))
        expected=m*sum(k*v for k,v in uvs.items())
        assert expected==sum(m**3*phi(d)//(d*d) for d in range(1,m+1) if m%d==0)
        if m<=10:
            assert sum((u*z-v*w)%m==0 for u,v,w,z in itertools.product(range(m),repeat=4))==expected
        count+=1
    for m in range(1,31):
        for g in range(1,201):
            rho=sum(a*(m-a)%g==0 for a in range(g))
            n=g
            omega=0
            for p in range(2,g+1):
                if n%p==0:
                    omega+=1
                    while n%p==0:
                        n//=p
                if n==1:
                    break
            assert rho*rho <= (4**omega)*g
            count+=1
    return count

def check_contraction(seed=119):
    rng=random.Random(seed)
    tested=0
    shapes=Counter()
    for _ in range(200):
        a,b=[(rng.randrange(-3,4),rng.randrange(-3,4)) for i in range(2)]
        v=[(0,0),(1,0),(0,1),a,b]
        if len(set(v))!=5:
            continue
        H,m,B=polygon(v)
        shapes[len(H)]+=1
        d=(a[0]+a[1]-1,-a[0],-a[1],1,0)
        e=(b[0]+b[1]-1,-b[0],-b[1],0,1)
        assert sum(d)==sum(e)==0
        st=sum(max(x,0) for x in d+e)
        bvec=[max(d[i],0)+max(e[i],0) for i in range(5)]
        offset=tuple(sum(bvec[i]*v[i][j] for i in range(5)) for j in range(2))
        points={(0,0)}
        for h in range(1,st+4):
            points={(x+a,y+b) for x,y in points for a,b in v}
            assert len(points)<=ehr(m,B,h)
            if h>=st:
                n=h-st
                assert len(points)>=ehr(m,B,n)
                scaled=[(n*x,n*y) for x,y in H]
                lo=[min(p[j] for p in scaled) for j in range(2)]
                hi=[max(p[j] for p in scaled) for j in range(2)]
                inside=[p for p in itertools.product(*(range(lo[j],hi[j]+1) for j in range(2)))
                        if all(cross(sub(scaled[(i+1)%len(H)],scaled[i]),sub(p,scaled[i]))>=0
                               for i in range(len(H)))]
                assert len(inside)==ehr(m,B,n)
                assert all((p[0]+offset[0],p[1]+offset[1]) in points for p in inside)
                tested+=1
        if len(H)==3:
            assert cross(sub(H[1],H[0]),sub(H[2],H[0]))==m
        if len(H)==4:
            assert cross(sub(H[2],H[0]),sub(H[3],H[1]))==m
        if len(H)==5:
            w=[sub(p,H[0]) for p in H[1:]]
            assert cross(sub(w[0],w[2]),w[1])+cross(w[2],w[3])==m
    return tested,dict(shapes)

def check_holes():
    for a in range(2,31):
        h=2*a
        H=sum(math.comb(h-r-s+2,2) for r in range(a) for s in range(a))
        assert 12*H==a*a*(6*(h+2)*(h+1)-6*(2*h+3)*(a-1)+6*(a-1)**2+a*a-1)
        E=math.comb(h*a+2,2)
        assert E>H
        if a>=3:
            assert E-H>=a**4//2
        if a<=8:
            v=[(0,0),(a,0),(0,a),(1,0),(0,1)]
            P={(0,0)}
            for _ in range(h):
                P={(x+u,y+w) for x,y in P for u,w in v}
            assert len(P)==H
    return 29

if __name__=="__main__":
    print("modular shell checks",check_shells())
    print("exact contraction checks, hull sizes",check_contraction())
    print("sharp hole-family checks",check_holes())
    print("PASS projected-area-shell diagnostics")
