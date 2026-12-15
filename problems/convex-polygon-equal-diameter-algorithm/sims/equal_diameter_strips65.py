"""Certified rational approximation to equal-diameter parallel slabs.
For convex polygons in cyclic order with rational coordinates. The manuscript
proves exact existence and gives a separate algebraic (QE) exact algorithm.
This program implements the polynomial-precision bisection algorithm; its
output is nondegenerate, with squared diameters differing by at most delta.
"""
from fractions import Fraction as Q
from itertools import combinations


def edges(p): return zip(p,p[1:]+p[:1])


def frame(poly):
    p=[(Q(x),Q(y)) for x,y in poly]
    best=None
    for a,b in edges(p):
        u,v=b[0]-a[0],b[1]-a[1]
        if u==v==0: continue
        norm2=u*u+v*v
        q=[(u*x+v*y,-v*x+u*y) for x,y in p]
        w=max(y for x,y in q)-min(y for x,y in q)
        z=w*w/norm2
        if best is None or z<best[0]: best=(z,q,(u,v),norm2)
    assert best is not None and best[0]>0
    return best[1:]


def slab_points(p,a,b):
    out={(x,y) for x,y in p if a<=x<=b}
    for (x,y),(u,v) in edges(p):
        if x==u: continue
        for z in {a,b}:
            if min(x,u)<=z<=max(x,u): out.add((z,y+(z-x)*(v-y)/(u-x)))
    assert out, (a,b)
    return out


def diameter2(p,a,b):
    points=slab_points(p,a,b)
    return max(((x-u)**2+(y-v)**2 for (x,y),(u,v) in combinations(points,2)),default=Q(0))


def partition(poly,n,delta):
    assert n>=1 and delta>0
    p,axis,norm2=frame(poly)
    # Coordinates are scaled by |axis|; work with the transformed error.
    delta=Q(delta)*norm2
    l=min(x for x,y in p); r=max(x for x,y in p); L=r-l
    w=max(y for x,y in p)-min(y for x,y in p)
    assert L>0 and w>0
    if n==1: return axis,[l,r],[diameter2(p,l,r)/norm2]
    K=1+max((abs((v-y)/(u-x)) for (x,y),(u,v) in edges(p) if u!=x),default=Q(0))
    H=4*(L+w)*K
    e=delta/(4*L)
    eta=min(L/4,delta/(16*H))
    He=H+2*e; M=1+2*He/e; S=n*M**n
    tau=eta*e/(4*S); kappa=tau/4
    xi=min(eta/(4*S),kappa/(2*He*S))
    def cost(a,b): return diameter2(p,a,b)+e*(b-a)
    def reach(a,d,resolution=xi):
        if cost(a,r)<=d: return r
        lo,hi=a,r
        assert cost(a,a)<=d
        while hi-lo>resolution:
            mid=(lo+hi)/2
            if cost(a,mid)<=d: lo=mid
            else: hi=mid
        return lo
    def chain(d,k,resolution=xi):
        x=[l]
        for _ in range(k): x.append(reach(x[-1],d,resolution))
        return x
    lam=eta/(2*L)
    def candidate(d,resolution):
        x=chain(d,n-1,resolution)+[r]
        x=[(1-lam)*a+lam*(l+L*i/n) for i,a in enumerate(x)]
        assert x[0]==l and x[-1]==r and all(a<b for a,b in zip(x,x[1:]))
        ds=[diameter2(p,a,b) for a,b in zip(x,x[1:])]
        return x,ds
    # Fast coarse shooting is accepted only after an exact output check.
    # The conservative proved-precision fallback below guarantees termination.
    lo,hi=w*w,cost(l,r)
    res=L/2**40
    for _ in range(45):
        d=(lo+hi)/2
        if cost(chain(d,n-1,res)[-1],r)>d: lo=d
        else: hi=d
    x,ds=candidate((lo+hi)/2,res)
    if max(ds)-min(ds)<=delta:
        return axis,x,[d/norm2 for d in ds]
    low,high=w*w,cost(l,r)
    while high-low>tau:
        d=(low+high)/2
        residual=cost(chain(d,n-1)[-1],r)-d
        if abs(residual)<=kappa: break
        if residual>kappa: low=d
        else: high=d
    else: d=(low+high)/2
    x,ds=candidate(d,xi)
    assert max(ds)-min(ds)<=delta
    return axis,x,[d/norm2 for d in ds]


def main():
    cases=[([(0,0),(2,0),(1,1)],3), ([(0,0),(3,0),(1,2)],4),
           ([(0,0),(4,0),(Q(1,5),Q(1,7))],3),
           ([(0,0),(1,0),(1,1),(0,1)],5),
           ([(0,0),(4,0),(5,1),(3,3),(0,2)],4),
           ([(0,0),(5,0),(6,2),(1,2)],4)]
    for poly,n in cases:
        _,x,ds=partition(poly,n,Q(1,1000))
        print(n,len(poly),'pieces: squared diameter spread',float(max(ds)-min(ds)),flush=True)
    print('PASS: all exact rational slab spread/positive width assertions')

if __name__=='__main__': main()
