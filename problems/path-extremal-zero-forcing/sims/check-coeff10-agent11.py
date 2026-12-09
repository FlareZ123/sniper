"""Exact finite coefficient certificate; Python 3, standard library only."""
from math import comb
from functools import lru_cache

def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0

def force_gap(n, k):
    return C(n, k)-C(n-k-1, k)-3*n*C(n-4, k-3)

def tail_check(n0, k):
    a = [force_gap(n0+i, k) for i in range(k)]
    while a:
        assert a[0] >= 0
        a = [y-x for x, y in zip(a, a[1:])]

def degrees(a, cap, h, q, m):
    d = m-2*(a-h)-3*(h-q)
    if q == 0:
        return [(2, a-h), (3, h)] if d == 0 and (h == 0 or cap >= 3) else None
    u, r = divmod(d, q)
    if u < 4 or u+bool(r) > cap:
        return None
    return [(2, a-h), (3, h-q), (u, q-r), (u+1, r)]

def side(a, b, k, r, ds):
    den = C(b, r)
    if not den:
        return 0
    num = sum(c*C(b-d, r) for d, c in ds)
    u, v = divmod(num, den)
    return (den-v)*C(u, k-r)+v*C(u+1, k-r)

def side_bound(a, b, k, da, db):
    return sum(max(side(a,b,k,r,da),side(b,a,k,k-r,db)) for r in range(k+1))

@lru_cache(None)
def comp_pol(l,e):
    if e == l-1:
        return tuple(C(l-k+1,k) for k in range(l+1))
    assert e == l and l >= 4 and l%2 == 0
    return tuple(1 if k==0 else C(l-k,k)+C(l-k-1,k-1) for k in range(l+1))

@lru_cache(None)
def dp(l,e):
    if l == 0:
        return (1,) if e == 0 else None
    if not 0 <= e <= l:
        return None
    best = None
    for x in range(1,l+1):
        for y in [x-1]+([x] if x>=4 and x%2==0 else []):
            p = dp(l-x,e-y)
            if p is None:
                continue
            q = comp_pol(x,y)
            v = [sum(q[j]*p[k-j] for j in range(max(0,k-len(p)+1),min(k,len(q)-1)+1)) for k in range(l+1)]
            best = v if best is None else list(map(min,best,v))
    return None if best is None else tuple(best)

@lru_cache(None)
def low(l,m):
    vals = [p for e in range(min(l,m)+1) if (p:=dp(l,e)) is not None]
    return tuple(min(p[k] for p in vals) for k in range(l+1))

def hull(points):
    pts = []
    for x,y in sorted(points.items()):
        while len(pts)>=2:
            x1,y1=pts[-2]; x2,y2=pts[-1]
            if (y-y2)*(x2-x1)<=(y2-y1)*(x-x2):
                pts.pop()
            else:
                break
        pts.append((x,y))
    return pts

def interp(pts,num,den):
    assert pts[0][0]*den <= num <= pts[-1][0]*den
    for (x,y),(xx,yy) in zip(pts,pts[1:]):
        if num <= xx*den:
            return y*den+((num-x*den)*(yy-y))//(xx-x)
    return pts[-1][1]*den

@lru_cache(None)
def low_hull(l,m,k):
    points={};best=0
    for x in range(l+1):
        best=max(best,low(x,m)[k] if x>=k else 0)
        points[x]=best
    return hull(points)

@lru_cache(None)
def highlow(n,h,m,k):
    L=n-h;D=2*m-2*L;mlow=m-D
    assert D==2*L-2*mlow and 0<=mlow<=L
    l2=max(0,D-L);l1=D-2*l2;l0=L-l1-l2
    out=0
    for q in range(min(k,h)+1):
        den=C(h,q)
        num=l0*den+l1*C(h-1,q)+l2*C(h-2,q)
        if h==0:
            num=L
        out+=interp(low_hull(L,mlow,k-q),num,den)
    return out

@lru_cache(None)
def after(l0,l1,l2,r1,r2,k):
    L=l0+l1-r1; I=l2-r2; m=l0+l1//2-(r1+1)//2
    p=low(L,m)
    return sum(C(I,i)*p[k-i] for i in range(max(0,k-L),min(I,k)+1))

@lru_cache(None)
def after_hull(l0,l1,l2,k,w1,w2):
    points={}
    for r1 in range(l1+1):
        for r2 in range(l2+1):
            x=w1*r1+w2*r2; y=after(l0,l1,l2,r1,r2,k)
            points[x]=min(points.get(x,y),y)
    return hull(points)

@lru_cache(None)
def highlow_refined(n,h,m,k):
    L=n-h; D=2*m-2*L; mlow=m-D
    best=None
    for l1 in range(0,min(D,2*mlow)+1,2):
        l2=(D-l1)//2; l0=L-l1-l2
        if min(l0,l1,l2)<0 or (h==0 and l1) or (h<2 and l2):
            continue
        total=0
        for q in range(min(k,h)+1):
            den=C(h,q)
            if q==0:
                total+=after(l0,l1,l2,0,0,k)
                continue
            num1=l1*(den-C(h-1,q)); num2=l2*(den-C(h-2,q))
            total+=max(interp(after_hull(l0,l1,l2,k-q,w1,w2),w1*num1+w2*num2,den)
                       for w1,w2 in [(0,1),(1,0),(1,1),(1,2),(2,3),(3,4),(1,3),(2,1)])
        best=total if best is None else min(best,total)
    return best if best is not None else C(n,k)

def certify(n,k):
    goal=C(n-k-1,k);target=C(n,k)-goal
    p=3*C(n-4,k-3);q=4*C(n-5,k-4)
    if n*p<=target:
        return (0,0,0,0)
    hmax=min(n,(n*p-target-1)//(p-q))
    profiles=coarse=sidepass=refined=0
    for a in range(2,n//2+1):
        b=n-a
        for ha in range(a+1):
            for hb in range(b+1):
                for m in range(2*max(a,b),2*(n-ha-hb)+1):
                    if m-2*(a-ha)>2*(b-hb) or m-2*(b-hb)>2*(a-ha):
                        continue
                    for qa in range(min(ha,hmax)+1):
                        da=degrees(a,b-hb,ha,qa,m)
                        if da is None:
                            continue
                        for qb in range(min(hb,hmax-qa)+1):
                            db=degrees(b,a-ha,hb,qb,m)
                            if db is None:
                                continue
                            profiles+=1
                            if highlow(n,ha+hb,m,k)>=goal:
                                coarse+=1
                            elif side_bound(a,b,k,da,db)>=goal:
                                sidepass+=1
                            else:
                                v=highlow_refined(n,ha+hb,m,k)
                                assert v>=goal,(n,k,a,ha,hb,qa,qb,m,v,goal)
                                refined+=1
    assert profiles==coarse+sidepass+refined
    return profiles,coarse,sidepass,refined

if __name__=='__main__':
    for k,n0 in [(6,19),(7,25),(8,31),(9,38),(10,45)]:
        tail_check(n0,k)
        rows=[certify(n,k) for n in range(2*k+1,n0)]
        print(k,n0,tuple(map(sum,zip(*rows))),flush=True)
    print('PASS all universal coefficients through k=10')
