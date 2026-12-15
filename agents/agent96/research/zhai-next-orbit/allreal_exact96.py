#!/usr/bin/env python3
"""Exact polyhedral certificate for all-real equal-cost finite-cycle metrics.
Coordinates theta, omega=q*u mod 1, h=q*a, circumference 1.
Every region is continuous; rational arithmetic only. See accompanying proof.
"""
from fractions import Fraction as F
from math import floor, gcd, lcm
from functools import total_ordering
import sys

# Affine forms: constant, theta, omega, h. Points: three coordinates.
def val(f,p): return f[0]+sum(a*b for a,b in zip(f[1:],p))
def add(f,g): return tuple(a+b for a,b in zip(f,g))
def sub(f,g): return tuple(a-b for a,b in zip(f,g))
def neg(f): return tuple(-a for a in f)
def shift(f,c): return (f[0]+c,)+f[1:]
def midpoint(p,q): return tuple((a+b)/2 for a,b in zip(p,q))

def verts(poly): return set(p for face in poly for p in face)
def edges(poly):
    return {tuple(sorted((p,q))) for face in poly for p,q in zip(face,face[1:]+face[:1]) if p!=q}

def cross2(a,b): return a[0]*b[1]-a[1]*b[0]
def hull2(points, axes):
    # Exact convex hull in an injective coordinate projection of a plane.
    a,b=axes; P=sorted(set(points),key=lambda p:(p[a],p[b]))
    def turn(p,q,r): return (q[a]-p[a])*(r[b]-p[b])-(q[b]-p[b])*(r[a]-p[a])
    lo=[]; hi=[]
    for p in P:
        while len(lo)>=2 and turn(lo[-2],lo[-1],p)<=0: lo.pop()
        lo.append(p)
    for p in reversed(P):
        while len(hi)>=2 and turn(hi[-2],hi[-1],p)<=0: hi.pop()
        hi.append(p)
    return tuple(lo[:-1]+hi[:-1])


def clip(poly,f,V=None):
    """Keep f>=0. Only full-dimensional polyhedra; closures cover ties."""
    if not poly: return ()
    if V is None: V={p:val(f,p) for p in verts(poly)}
    if min(V.values())>=0: return poly
    if max(V.values())<=0: return ()
    out=[]; cap=set()
    for face in poly:
        new=[]
        for p,q in zip(face,face[1:]+face[:1]):
            v,w=V[p],V[q]
            if v>=0:
                new.append(p)
                if v==0: cap.add(p)
            if v*w<0:
                r=tuple((v*b-w*a)/(v-w) for a,b in zip(p,q))
                new.append(r); cap.add(r)
        new=tuple(dict.fromkeys(new))
        if len(new)>=3:
            # Strip collinear points using projection onto two coordinates.
            # A clipped nondegenerate face stays planar. Degenerate lines
            # may occur when all retained old vertices lie on the cut.
            for ax in [(0,1),(0,2),(1,2)]:
                h=hull2(new,ax)
                if len(h)>=3:
                    out.append(h);break
    k=next(i for i in range(3) if f[i+1])
    face=hull2(cap,tuple(i for i in range(3) if i!=k))
    assert len(face)>=3,(f,poly)
    out.append(face)
    return tuple(out)


def box(hmin=F(1,2),hmax=F(1)):
    bounds=((F(0),F(1,2)),(F(0),F(1)),(hmin,hmax))
    out=[]
    for k in range(3):
        i,j=[a for a in range(3) if a!=k]
        for fixed in bounds[k]:
            face=[]
            for x,y in [(0,0),(1,0),(1,1),(0,1)]:
                p=[None]*3;p[k]=fixed;p[i]=bounds[i][x];p[j]=bounds[j][y];face.append(tuple(p))
            out.append(tuple(face))
    return tuple(out)


def norm_plane(f):
    z=lcm(*(F(a).denominator for a in f)); g=tuple(int(a*z) for a in f)
    d=gcd(*g)
    if d: g=tuple(a//d for a in g)
    return neg(g) if next((a for a in g if a),1)<0 else g


def partition(q,K):
    root=box(F(1,K+1),F(1,K)); V=verts(root); P=set()
    # All same-level anchor differences.
    for r in range(1,(K+1)*q):
        for z in range(r//2+1):
            P.add(norm_plane((-z,r,0,0)))
    # Cross-level anchor differences, and their dominance boundaries.
    for d in range(1,K+1):
        for r in range(-(K+1-d)*q+1,(K+1)*q):
            for b in (0,-d):
                vals=[val((0,r,d,b),p) for p in V]
                for z in range(floor(min(vals)),floor(max(vals))+1):
                    P.add(norm_plane((-z,r,d,b)))
    P=sorted((f for f in P if min(val(f,p) for p in V)<0<max(val(f,p) for p in V)), key=lambda f:(bool(f[2]),bool(f[3]),f))
    cells=[root]
    for f in P:
        new=[]
        for C in cells:
            values={p:val(f,p) for p in verts(C)}
            if min(values.values())>=0 or max(values.values())<=0:
                new.append(C); continue
            a=clip(C,f,values); b=clip(C,neg(f),{p:-v for p,v in values.items()})
            assert a and b
            new.extend((a,b))
        cells=new
    return cells,len(P)


def interior(poly):
    V=verts(poly); n=len(V);return tuple(sum(p[i] for p in V)/n for i in range(3))


def formulas(q,K,C):
    p=interior(C); theta,omega,h=p
    gaps=[]; D=set()
    for n in range(q):
        active=[]; old=[]
        for k in range(K+1):
            layer=[]
            for j in range(n+k*q+1):
                f=(-floor(k*omega+j*theta),j,k,0); x=val(f,p)
                if all((x-y)%1>(k-l)*h for y,_,l in old):
                    active.append((x,f,k))
                layer.append((x,f,k))
            old.extend(layer)
        order=sorted(active)
        assert len({x for x,_,_ in order})==len(order)
        for i,(x,f,k) in enumerate(order):
            y,g,l=order[(i+1)%len(order)]
            gap=sub(g,f)
            if i+1==len(order):gap=shift(gap,1)
            assert val(gap,p)>0
            gaps.append((gap,k));D.add(add(gap,(0,0,0,F(n,q)+k)))
    return gaps,sorted(D)


def mean_coeff(q,gaps):
    # Polynomial in theta,omega,h: constant, theta,omega,h,
    # theta^2, theta*omega, omega^2, theta*h, omega*h.
    a=[F(0)]*9; a[3]=F(q-1,2)
    for (c,x,y,z),k in gaps:
        assert z==0
        for i,v in enumerate((F(c*c,2),c*x,c*y,k*c,F(x*x,2),x*y,F(y*y,2),k*x,k*y)):
            a[i]+=v
    return tuple(v/q for v in a)


def polyval(a,p):
    c,b,d,e,f,g,i,j,k=a; x,y,h=p
    return c+x*(b+f*x+g*y+j*h)+y*(d+i*y+k*h)+e*h


def mean(q,gaps,p):return polyval(mean_coeff(q,gaps),p)


def active_polys(C,D):
    V=verts(C)
    # remove affine candidates dominated by another throughout C
    vals=[{p:val(d,p) for p in V} for d in D]
    keep=[]
    for i,d in enumerate(D):
        if not any(i!=j and all(vals[i][p]<=vals[j][p] for p in V) for j in range(len(D))):keep.append(d)
    assert keep
    for f in keep:
        R=C
        for g in keep:
            if f!=g:
                R=clip(R,sub(f,g))
                if not R:break
        if R:yield R,f


def quad_min_values(f0,f1,A):
    B=f1-f0-A
    best=(f0,F(0)) if f0<=f1 else (f1,F(1))
    if A>0 and -2*A<B<0:
        t=-B/(2*A);z=f0-B*B/(4*A)
        if z<best[0]:best=z,t
    return best


def check(q,K,target):
    cells,planes=partition(q,K);print('q,K',q,K,'order/activity planes',planes,'cells',len(cells),flush=True)
    best=None; n=0; nedge=0
    for i,C in enumerate(cells):
        gaps,D=formulas(q,K,C); M=mean_coeff(q,gaps); _,_,_,_,x2,xy,y2,xh,yh=M
        means={}
        for R,f in active_polys(C,D):
            n+=1; E=edges(R);nedge+=len(E)
            vv={}
            for p in verts(R):
                if p not in means:means[p]=polyval(M,p)
                vv[p]=target*val(f,p)-means[p]
            for p,r in E:
                x,y,h=(b-a for a,b in zip(p,r))
                A=-(x2*x*x+xy*x*y+y2*y*y+xh*x*h+yh*y*h)
                z,t=quad_min_values(vv[p],vv[r],A)
                if best is None or z<best[0]:
                    pt=tuple(a+t*(b-a) for a,b in zip(p,r));best=z,pt
        if i%500==499:print('processed',i+1,'best',best,flush=True)
    print('q,K',q,K,'target',target,'best',best,'active cells',n,'edges',nedge,flush=True)
    return best,len(cells),n,nedge


@total_ordering
class Q3:
    """Exact arithmetic and order in Q(sqrt(3))."""
    def __init__(self,a=0,b=0):
        if isinstance(a,Q3):self.a,self.b=a.a,a.b
        else:self.a,self.b=F(a),F(b)
    def __add__(self,o):
        o=Q3(o);return Q3(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return Q3(-self.a,-self.b)
    def __sub__(self,o):return self+-Q3(o)
    def __rsub__(self,o):return Q3(o)+-self
    def __mul__(self,o):
        o=Q3(o);return Q3(self.a*o.a+3*self.b*o.b,self.a*o.b+self.b*o.a)
    __rmul__=__mul__
    def __truediv__(self,o):
        o=Q3(o);return self*Q3(o.a,-o.b)*(1/(o.a*o.a-3*o.b*o.b))
    def __rtruediv__(self,o):return Q3(o)/self
    def sign(self):
        a,b=self.a,self.b
        if a>=0 and b>=0:return int(a>0 or b>0)
        if a<=0 and b<=0:return -int(a<0 or b<0)
        return (1 if a>0 else -1)*(1 if a*a>3*b*b else -1)
    def __eq__(self,o):
        o=Q3(o);return self.a==o.a and self.b==o.b
    def __lt__(self,o):return (self-Q3(o)).sign()<0
    def __repr__(self):return f'Q3({self.a},{self.b})'

if __name__=='__main__':
    q,K=map(int,sys.argv[1:3])
    target=Q3(F(3,2),F(-1,2)) if len(sys.argv)>3 and sys.argv[3]=='q3' else F(sys.argv[3]) if len(sys.argv)>3 else F(2,3)-F(1,6*q*q) if q>=3 else F(2,3)
    result=check(q,K,target)
    assert result[0][0]>=0,result
