"""Exact rational interval certificate: two residual pentagons of minimum four."""
from fractions import Fraction as Q
from math import isqrt

SCALE = 10**12

class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo,I): self.lo,self.hi=lo.lo,lo.hi
        else: self.lo,self.hi=Q(lo),Q(lo if hi is None else hi)
        assert self.lo<=self.hi
    def __add__(a,b):
        b=I(b); return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a): return I(-a.hi,-a.lo)
    def __sub__(a,b): return a+-I(b)
    def __rsub__(a,b): return I(b)+-a
    def __mul__(a,b):
        b=I(b); v=[a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi]; return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b); assert b.lo>0 or b.hi<0
        return a*I(1/b.hi,1/b.lo)
    def sq(a):
        lo=0 if a.lo<=0<=a.hi else min(a.lo*a.lo,a.hi*a.hi)
        return I(lo,max(a.lo*a.lo,a.hi*a.hi))
    def sqrt(a):
        assert a.lo>=0
        def floorroot(q): return isqrt(q.numerator*SCALE*SCALE//q.denominator)
        return I(Q(floorroot(a.lo),SCALE),Q(floorroot(a.hi)+1,SCALE))
    def __repr__(a): return f'[{float(a.lo):.10f}, {float(a.hi):.10f}]'

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def mul(a,t): return tuple(x*t for x in a)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def norm(a): return sum(x.sq() for x in a).sqrt()
def gap(a,b,s,t): return (norm(sub(b,a))-s-t)/2

def gaptest(a,b,c,s,t,u):
    v=sub(b,a); L=norm(v); m=(L-s-t)/2
    M=add(a,mul(v,(s+m)/L))
    return norm(sub(M,c))-u-m

def tests(p,s):
    return [gaptest(p[i],p[j],p[k],s[i],s[j],s[k]) for i,j,k in [(0,1,2),(1,2,0),(2,0,1)]]

def certificate(points,rotation,y,left,right,diagonal_mode):
    P=[tuple(I(Q(z,1000)) for z in a) for a in points]
    L=[norm(sub(P[(i+1)%5],P[i])) for i in range(5)]
    s=[sum((-1)**j*L[(i+j)%5] for j in range(5))/2 for i in range(5)]
    assert all(cross(sub(P[(i+1)%5],P[i]),sub(P[j],P[i])).lo>0 for i in range(5) for j in range(5) if j not in (i,(i+1)%5))
    assert all(a.lo>0 for a in s)
    G=[gap(P[i],P[(i+2)%5],s[i],s[(i+2)%5]) for i in range(5)]
    assert all(g.lo>0 for g in G)
    print('radii',s,'diagonal half-gaps',G)
    for i in range(5):
        a,b,c,d,e=[(i+j)%5 for j in range(5)]
        T=tests([P[a],P[c],P[d]],[s[a],s[c],s[d]])
        assert min(t.hi for t in T)<0
        X=add(P[d],mul(sub(P[e],P[d]),s[d]/L[d]))
        U=tests([P[a],P[c],X],[s[a],s[c],I(0)])
        assert min(u.hi for u in U)<0
        print('rotation',i,'one-edge blocked upper',float(min(t.hi for t in T)),'three-piece blocked upper',float(min(u.hi for u in U)))
        if diagonal_mode=='inside' and i==0: assert U[0].hi<0
        if diagonal_mode=='outside':
            u=mul(sub(P[c],P[a]),I(1)/norm(sub(P[c],P[a])))
            v=mul(sub(P[d],P[e]),I(1)/L[d]); w=add(u,v)
            M=add(P[a],mul(u,s[a]+G[i]))
            # Squared distance to the entire line X-M-t*w exceeds gap^2.
            H=cross(sub(X,M),w).sq()-G[i].sq()*dot(w,w)
            assert H.lo>0
            print('  all seam shifts excluded, determinant-square margin',H)
    p=P[rotation:]+P[:rotation]; q=s[rotation:]+s[:rotation]; l=L[rotation:]+L[:rotation]
    e=[mul(sub(p[(i+1)%5],p[i]),I(1)/l[i]) for i in range(5)]
    contacts=[add(p[i],mul(e[i],q[i])) for i in range(1,4)]
    def star(x):
        O=(I(x),I(y)); r=norm(sub(O,p[0]))-q[0]
        U,W=sub(O,contacts[0]),sub(O,contacts[2])
        tx=(dot(U,U)-r.sq())/(2*(dot(U,e[1])+r))
        tz=(dot(W,W)-r.sq())/(2*(dot(W,e[3])-r))
        ty=-tx-tz; t=[tx,ty,tz]
        E=[p[0]]+[add(c,mul(e[i],v)) for i,c,v in zip(range(1,4),contacts,t)]
        assert all((q[i+1]+t[i]).lo>0 and (q[i+2]-t[i]).lo>0 for i in range(3))
        assert all(v.lo>0 for v in [r+tx,r+tx-tz,r-tz])
        det=[cross(sub(E[(i+1)%4],E[i]),sub(O,E[i])) for i in range(4)]
        assert all(v.lo>0 for v in det)
        return norm(sub(O,E[2]))-(r+tx-tz),t,det
    F0,_,_=star(I(left)); F1,_,_=star(I(right)); _,T,D=star(I(left,right))
    assert (F0.lo>0 and F1.hi<0) or (F0.hi<0 and F1.lo>0)
    print('F(left)',F0,'F(right)',F1,'offset brackets',T,'determinants',D)

if __name__=='__main__':
    certificate([(0,0),(1288,-2172),(1000,0),(960,127),(568,744)],2,Q(-77,1000),Q(3,5),Q(6001,10000),'inside')
    certificate([(0,0),(788,-605),(1000,0),(1042,125),(900,4000)],0,Q(3,20),Q(6988,10000),Q(6989,10000),'outside')
    print('PASS: both exact interval certificates, full IVT brackets and strict exclusions.')
