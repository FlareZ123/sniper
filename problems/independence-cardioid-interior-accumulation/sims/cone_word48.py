"""Exact rational certificate for Moebius images of a translated cone.
No external dependencies. Run this file to replay the explicit witness.
Complex numbers are pairs of Fractions; matrices are tuples of rows.
"""
from fractions import Fraction as F
from itertools import combinations


def C(x=0, y=0):
    return (F(x), F(y))


def add(a, b): return (a[0]+b[0], a[1]+b[1])
def neg(a): return (-a[0], -a[1])
def sub(a,b): return add(a,neg(b))
def mul(a,b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
def conj(a): return (a[0],-a[1])
def scale(a,s): return (a[0]*s,a[1]*s)
def abs2(a): return a[0]**2+a[1]**2

def div(a,b):
    return scale(mul(a,conj(b)),1/abs2(b))


def csum(xs):
    z=C()
    for x in xs: z=add(z,x)
    return z


def unit(t):
    t=F(t)
    return C((1-t*t)/(1+t*t),2*t/(1+t*t))


def G(t): return ((C(1),t),(C(1),C()))


def mm(A,B):
    return tuple(tuple(csum(mul(A[i][k],B[k][j]) for k in range(2)) for j in range(2)) for i in range(2))


def eval_m(M,z):
    return div(add(mul(M[0][0],z),M[0][1]),add(mul(M[1][0],z),M[1][1]))


def cone_forms(M,e,f):
    """e,f are rational unit vectors on lower and upper cone rays.
    Assumes cone aperture in (0,pi], both rays straddle positive axis.
    Input homogeneous lift x*(1,1)+y*(e,0)+z*(f,0).
    In the half-plane, add the inward ray (1,0).
    """
    X=(C(1),e,f); Y=(C(1),C(),C())
    if add(e,f)==C():
        X+=(C(1),); Y+=(C(),)
    k=len(X)
    N=[add(mul(M[0][0],x),mul(M[0][1],y)) for x,y in zip(X,Y)]
    D=[add(mul(M[1][0],x),mul(M[1][1],y)) for x,y in zip(X,Y)]
    Q=tuple(tuple(scale(add(mul(N[i],conj(D[j])),mul(N[j],conj(D[i]))),F(1,2)) for j in range(k)) for i in range(k))
    return tuple(tuple(tuple(s*mul(conj(v),Q[i][j])[1] for j in range(k)) for i in range(k)) for v,s in [(e,1),(f,-1)])


def solve(A,b):
    """Exact Gauss-Jordan; return None for singular square system."""
    M=[list(map(F,row))+[F(x)] for row,x in zip(A,b)]
    n=len(M)
    for j in range(n):
        k=next((k for k in range(j,n) if M[k][j]),None)
        if k is None: return None
        M[j],M[k]=M[k],M[j]
        v=M[j][j]; M[j]=[x/v for x in M[j]]
        for k in range(n):
            if k!=j:
                v=M[k][j]
                M[k]=[x-v*y for x,y in zip(M[k],M[j])]
    return [row[-1] for row in M]


def qval(Q,x):
    return sum(Q[i][j]*x[i]*x[j] for i in range(len(x)) for j in range(len(x)))


def min_simplex(Q):
    """Exact minimum x^T Q x on x>=0,sum x=1; Q symmetric.
    Singular stationary faces reduce to a smaller face with same value.
    """
    n=len(Q); best=None
    for k in range(1,n+1):
        for I in combinations(range(n),k):
            A=[[Q[i][j] for j in I]+[-1] for i in I]+[[1]*k+[0]]
            s=solve(A,[0]*k+[1])
            if s is None or min(s[:-1])<=0: continue
            x=[F(0)]*n
            for i,v in zip(I,s[:-1]): x[i]=v
            m=s[-1]
            assert qval(Q,x)==m
            if best is None or m<best[0]: best=(m,tuple(x))
    assert best is not None
    return best


def check(M,e,f):
    return tuple(min_simplex(Q) for Q in cone_forms(M,e,f))


def in_cone(z,e,f):
    return mul(conj(e),z)[1]>=0 and mul(conj(f),z)[1]<=0


def word(*ts):
    M=((C(1),C()),(C(),C(1)))
    for t in ts:M=mm(M,G(t))
    return M


def old_scalar(t,u):
    # A16 two-letter bound and A75 rotated projection, with no radicals.
    v=mul(t,conj(u)); k=1+u[0]+v[0]
    return k>=0 and abs2(t)<=k*k and t[0]+v[0]>=-(1+u[0])/2


def demo():
    e=unit(F(-27,200)); f=unit(F(21,10)); u=mul(e,f)
    a=C(F(4,5),F(-1,5)); b=C(F(19,100),F(1,10)); lam=neg(mul(a,b))
    c=sub(C(1),div(a,b)); d=sub(C(1),div(b,a))
    ts=(neg(a),neg(b),lam,div(lam,c),div(lam,d))
    assert all(in_cone(z,e,f) for z in [a,b,sub(C(1),a),sub(C(1),b),c,d])
    assert in_cone(mul(lam,conj(u)),e,f) # root direction after positive normalization
    assert all(old_scalar(t,u) for t in ts)
    for t in ts:
        assert all(m>=0 for m,x in check(G(t),e,f))
    for t in ts:
        for s in ts:
            M=word(t,s)
            assert in_cone(eval_m(M,C(1)),e,f)
            assert in_cone(div(M[0][0],M[1][0]),e,f)
    M=word(ts[0],ts[0]); mins=check(M,e,f)
    assert mins[1][0]<0
    z=add(C(1),scale(e,F(3,5)))
    out=eval_m(M,z)
    assert mul(conj(f),out)[1]>0
    # The half-plane's two opposite boundary rays alone generate a line.
    # The inward generator must be present in its exact form.
    eh,fh=C(0,-1),C(0,1)
    assert len(cone_forms(G(C(1)),eh,fh)[0])==4
    assert all(m>=0 for m,x in check(G(C(1)),eh,fh))
    print('e,f,a,b,lambda:',e,f,a,b,lam)
    print('all 5 single-letter maps pass; all 25 two-letter endpoint pairs pass')
    print('exact minima for g_-a squared:',mins)
    print('witness input:',z,'output:',out,'upper-side violation:',mul(conj(f),out)[1])

if __name__=='__main__': demo()
