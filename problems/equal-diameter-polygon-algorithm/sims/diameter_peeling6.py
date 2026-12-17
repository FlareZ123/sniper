"""Exact-rational grid implementation of A6's ordered-cut diameter algorithm.

All geometric predicates and squared-distance comparisons use Fraction.
The output is a genuine convex partition with the proved diameter tolerance,
not a claim that the rational grid realizes exact equal diameters.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import floor, ceil, sqrt


def det(a,b):
    return a[0]*b[1]-a[1]*b[0]


def dot(a,b):
    return a[0]*b[0]+a[1]*b[1]


def twice_area(poly):
    return abs(sum(det(poly[i],poly[(i+1)%len(poly)]) for i in range(len(poly))))


def polygon_constraints(points):
    p=tuple((F(x),F(y)) for x,y in points)
    if len(p)<3 or len(set(p))!=len(p):
        raise ValueError('need at least three distinct boundary vertices')
    twice=sum(det(p[i],p[(i+1)%len(p)]) for i in range(len(p)))
    if twice==0:
        raise ValueError('degenerate polygon')
    if twice<0:
        p=p[::-1]
    cs=[]
    for a,b in zip(p,p[1:]+p[:1]):
        nx,ny=b[1]-a[1],a[0]-b[0]
        if nx==ny==0:
            raise ValueError('repeated consecutive vertex')
        h=nx*a[0]+ny*a[1]
        if any(nx*x+ny*y>h for x,y in p):
            raise ValueError('vertices must be in convex boundary order')
        cs.append((nx,ny,h))
    return p,tuple(cs)


@lru_cache(maxsize=100000)
def clip(poly,a,b,c):
    if not poly:
        return ()
    out=[]
    def emit(p):
        if not out or p!=out[-1]:
            out.append(p)
    prev=poly[-1]
    f0=a*prev[0]+b*prev[1]-c
    for cur in poly:
        f1=a*cur[0]+b*cur[1]-c
        if (f0<0<f1) or (f1<0<f0):
            q=f0/(f0-f1)
            emit((prev[0]+q*(cur[0]-prev[0]),prev[1]+q*(cur[1]-prev[1])))
        if f1<=0:
            emit(cur)
        prev,f0=cur,f1
    if len(out)>1 and out[0]==out[-1]:
        out.pop()
    return tuple(out)


@lru_cache(maxsize=100000)
def diameter2(poly):
    return max(((a-c)**2+(b-d)**2 for (a,b),(c,d) in combinations(poly,2)),default=F(0))


def power2_below(x):
    if x<=0:
        raise ValueError('positive target required')
    k=x.numerator.bit_length()-x.denominator.bit_length()
    v=F(2)**k
    return v if v<=x else v/2


class Peeling:
    def __init__(self,points,n,eps=F(1,1000)):
        if n<1:
            raise ValueError('n must be positive')
        self.points,self.base_constraints=polygon_constraints(points)
        self.base=self.points
        self.n=n
        self.eps=min(F(eps),F(1,8*n))
        if self.eps<=0:
            raise ValueError('eps must be positive')
        xs,ys=zip(*self.points)
        self.D0=max(xs)-min(xs)+max(ys)-min(ys)
        normals=[c[:2] for c in self.base_constraints]
        self.dirs=[]
        k=0
        while len(self.dirs)<n-1:
            v=(F(1),F(k))
            k+=1
            if all(det(v,w)!=0 for w in normals):
                self.dirs.append(v)
                normals.append(v)
        M=max(abs(a)+abs(b) for a,b in normals)
        m=min(max(abs(a),abs(b)) for a,b in normals)
        Delta=min(abs(det(a,b)) for a,b in combinations(normals,2) if det(a,b)!=0)
        C=max(1/m,2*M/Delta)
        self.L=2*C
        self.e=self.eps*self.D0/(4*n)
        self.delta=self.e/2
        self.h=power2_below(self.e/(2*self.L))
        self.grids=[]
        for v in self.dirs:
            z=[dot(v,p) for p in self.points]
            self.grids.append((floor(min(z)/self.h)-1,ceil(max(z)/self.h)+1))
        self.feas_calls=0
        self.balance_calls=0

    def cut(self,cs,i,j):
        a,b=self.dirs[i]
        r=self.h*j
        return clip(cs,a,b,r),clip(cs,-a,-b,-r)

    def feasible(self,cs,i,d):
        self.feas_calls+=1
        d2=d*d
        for k in range(i,self.n-1):
            lo,hi=self.grids[k]
            while lo<hi:
                mid=(lo+hi+1)//2
                a,_=self.cut(cs,k,mid)
                if diameter2(a)<=d2:
                    lo=mid
                else:
                    hi=mid-1
            _,cs=self.cut(cs,k,lo)
        return diameter2(cs)<=d2

    def value_interval(self,cs,i):
        if self.feasible(cs,i,F(0)):
            return F(0),F(0)
        lo,hi=F(0),self.D0
        while hi-lo>self.delta:
            mid=(lo+hi)/2
            if self.feasible(cs,i,mid):
                hi=mid
            else:
                lo=mid
        return lo,hi

    def balance(self,cs,i):
        lo,hi=self.grids[i]
        while hi-lo>1:
            mid=(lo+hi)//2
            a,b=self.cut(cs,i,mid)
            self.balance_calls+=1
            x=diameter2(a)
            l,u=self.value_interval(b,i+1)
            if x<l*l:
                lo=mid
            elif x>u*u:
                hi=mid
            else:
                return a,b,mid
        a,b=self.cut(cs,i,lo)
        return a,b,lo

    def partition(self):
        cs=self.base
        out=[]
        offsets=[]
        for i in range(self.n-1):
            a,cs,j=self.balance(cs,i)
            out.append(a)
            offsets.append(j*self.h)
        out.append(cs)
        ds=[diameter2(c) for c in out]
        assert all(d>0 for d in ds), 'degenerate output'
        assert all(twice_area(p)>0 for p in out)
        assert sum(twice_area(p) for p in out)==twice_area(self.base)
        tol=self.eps*self.D0/2
        a,b=min(ds),max(ds)
        lhs=b-a-tol*tol
        assert lhs<=0 or lhs*lhs<=4*tol*tol*a
        return out,offsets,ds


def test():
    cases=[
        ('square',[(0,0),(1,0),(1,1),(0,1)],2),
        ('square5',[(0,0),(1,0),(1,1),(0,1)],5),
        ('triangle4',[(0,0),(5,0),(1,3)],4),
        ('skinny',[(0,0),(20,0),(F(1,3),F(1,50))],4),
        ('pentagon',[(0,0),(4,0),(5,2),(2,5),(0,3)],4),
    ]
    for name,p,n in cases:
        clip.cache_clear();diameter2.cache_clear()
        algo=Peeling(p,n,F(1,200))
        out,offsets,ds=algo.partition()
        print(name,n,'diameter range',min(map(lambda x:sqrt(float(x)),ds)),max(map(lambda x:sqrt(float(x)),ds)),
              'feasibility calls',algo.feas_calls,'balance queries',algo.balance_calls,'grid step',algo.h,flush=True)
    print('Exact rational positive-diameter and spread assertions PASS',flush=True)


if __name__=='__main__':
    test()
