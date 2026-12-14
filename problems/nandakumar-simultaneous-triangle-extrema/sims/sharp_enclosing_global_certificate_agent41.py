"""Exact rational interval certificates for A41's sharp enclosing theorem.
Run with Python 3 and assertions enabled. No nonstandard libraries.
All interval comparisons are exact; displayed decimal values are summaries.
"""
from fractions import Fraction as F
from math import isqrt
from itertools import combinations, permutations
D=10**14
class I:
    def __init__(self,l,u=None):
        self.l,self.u=F(l),F(l if u is None else u)
        assert self.l<=self.u
    def __add__(a,b):
        b=b if isinstance(b,I) else I(b)
        return I(a.l+b.l,a.u+b.u)
    __radd__=__add__
    def __neg__(a): return I(-a.u,-a.l)
    def __sub__(a,b): return a+-b
    def __rsub__(a,b): return -a+b
    def __mul__(a,b):
        b=b if isinstance(b,I) else I(b)
        v=[a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=b if isinstance(b,I) else I(b)
        assert b.l>0 or b.u<0
        return a*I(1/b.u,1/b.l)
    def sq(a):
        return I(0 if a.l<=0<=a.u else min(a.l*a.l,a.u*a.u),max(a.l*a.l,a.u*a.u))
    def sqrt(a):
        assert a.l>=0
        k=isqrt(a.l.numerator*D*D//a.l.denominator)
        j=isqrt(a.u.numerator*D*D//a.u.denominator)+1
        return I(F(k,D),F(j,D))
    def __repr__(a): return f'[{float(a.l):.12g},{float(a.u):.12g}]'
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def mul(s,p): return tuple(s*x for x in p)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def mix(a,b,t): return add(a,mul(t,sub(b,a)))
def zero(iv): assert iv.l<=0<=iv.u

def pentagon():
    a=I(F(9,10));b=I(F(3,10))*(1+I(7).sqrt())
    h=(9-6*a).sqrt();k=(9-6*b).sqrt();area=a*h
    assert b.l>1 and area.l>F(17,10)
    # Exact area equality follows from the quadratic for b, not intervals.
    assert h.l>0 and k.l>0
    m=h*k-a*b;p=h*k+a*b
    assert m.l>0 and p.l>0
    X=a*k*(h-b)/m;Y=b*h*(k-a)/m
    O=(I(0),I(0));C=(X,Y)
    R=(a*k*(h-2*Y)/p,h*(2*k*Y+a*b)/p)
    S=(-a*k*(h-2*Y)/m,h*(2*k*Y-a*b)/m)
    L=(-a*h*k/p,a*b*h/p)
    V=[O,C,R,S,L]
    N=[(h,a),(-h,a),(-b,k),(-b,-k),(Y,-X)]
    B=[a*h,a*h,2*k*Y,I(0),I(0)]
    inc=[{3,4},{0,4},{0,2},{1,2},{1,3}]
    def slack(j,q): return B[j]-dot(N[j],q)
    mins=[]
    for v,eq in zip(V,inc):
        for j in range(5):
            s=slack(j,v)
            if j in eq: zero(s) # exact identities by construction
            else:
                assert s.l>0
                mins.append(s.l)
    for i,j,l in combinations(range(5),3):
        assert cross(sub(V[j],V[i]),sub(V[l],V[i])).l>0
    for i,v in enumerate(V):
        if i!=0: assert v[1].l>0
        if i!=1: assert (X-v[0]).l>0
    T1=[(-a,I(0)),(a,I(0)),(I(0),h)]
    T2=[(X,Y-b),(X,Y+b),(X-k,Y)]
    triangles=[(T1,[2*a,3-a,3-a],[None,0,1]),(T2,[2*b,3-b,3-b],[None,2,3])]
    for t,sides,facets in triangles:
        for i in range(3):
            j=(i+1)%3;other=sides[(i+2)%3]
            mid=mix(t[i],t[j],I(F(1,2)))
            ext=mix(t[i],t[j],(3-other)/sides[i])
            f=facets[i]
            if f is None:
                target=O if t is T1 else C
                for z in [mid,ext]:
                    for x,y in zip(z,target): zero(x-y)
            else:
                for z in [mid,ext]:
                    zero(slack(f,z)) # affine combinations on an arm
                    for g in range(5):
                        if g!=f:
                            s=slack(g,z)
                            assert s.l>0
                            mins.append(s.l)
    f=I(F(7,10))
    def heightnum(q): return cross(C,q)
    tR=f/heightnum(R);tL=f/heightnum(L)
    assert 0<tR.l<=tR.u<1 and 0<tL.l<=tL.u<1
    Q=mix(C,R,tR);P=mix(O,L,tL)
    zero(heightnum(Q)-f);zero(heightnum(P)-f)
    slicebound=2*f*dot(sub(Q,P),C)/(X.sq()+Y.sq())
    assert slicebound.l>2 and min(mins)>F(1,100)
    print('pentagon area',area,'vertices',V)
    print('minimum strict nonincident slack',float(min(mins)))
    print('extra-edge area lower bound',slicebound)

def det(A):
    ans=I(0)
    for p in permutations(range(len(A))):
        term=I((-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p))))
        for i,j in enumerate(p): term=term*A[i][j]
        ans=ans+term
    return ans

def three_seed():
    s3=I(3).sqrt()
    def rot(p):
        x,y=p
        return ((-x-s3*y)/2,(s3*x-y)/2)
    def orbit(p): return [p,rot(p),rot(rot(p))]
    N=[orbit((I(F(351,449)),I(F(280,449)))),
       orbit((I(F(19,181)),I(F(180,181)))),orbit((I(1),I(0)))]
    missing={0:2,1:0}
    bracket={0:[(2,2),(1,2)],1:[(0,0),(2,1)]}
    M=[];rhs=[]
    for i in [0,1]:
        b=missing[i];left,right=bracket[i]
        l=N[left[0]][left[1]];r=N[right[0]][right[1]];n=N[i][b]
        assert cross(l,n).l>0 and cross(n,r).l>0 and cross(l,r).l>0
        for j,k in bracket[i]:
            assert missing.get(j)!=k
            v=N[j][k];row=[I(0) for _ in range(4)]
            row[2*i:2*i+2]=v
            if j<2: row[2*j:2*j+2]=[-x for x in v]
            M.append(row);rhs.append(1-dot(v,n))
    den=det(M)
    assert den.l>0
    z=[det([[rhs[i] if j==k else M[i][j] for j in range(4)] for i in range(4)])/den for k in range(4)]
    C=[tuple(z[:2]),tuple(z[2:]),(I(0),I(0))]
    sl=[];os=[]
    for i in range(3):
        for k in range(3):
            o=1+dot(N[i][k],C[i]);assert o.l>0;os.append(o.l)
            point=add(C[i],N[i][k])
            for j in range(3):
                if i==j: continue
                for l in range(3):
                    s=1-dot(N[j][l],sub(point,C[j]))
                    if missing.get(i)==k and (j,l) in bracket[i]:
                        zero(s) # exact equalities by Cramer's rule
                    else:
                        assert s.l>0
                        sl.append(s.l)
    assert min(sl)>F(3,50) and min(os)>F(7,10)
    print('three-seed determinant',den,'centers',C)
    print('minimum strict cross slack',float(min(sl)),'minimum offset',float(min(os)))

if __name__=='__main__':
    pentagon()
    three_seed()
