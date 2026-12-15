"""Exact finite corroboration of scalar-detector local examples.
Field elements are a+b*u+c*i+d*u*i, u^2=t(1-t), i^2=-1.
For k>=3, 2^k-1 is nonsquare, so these four basis elements are independent.
"""
from fractions import Fraction as F
from itertools import product

class Q:
    rad = F(0)
    def __init__(self, x=0):
        self.x = x.x if isinstance(x, Q) else (tuple(map(F,x)) if isinstance(x, (tuple,list)) else (F(x), F(0), F(0), F(0)))
    def __add__(self, other):
        y = Q(other).x
        return Q(tuple(a+b for a,b in zip(self.x,y)))
    __radd__=__add__
    def __neg__(self):
        return Q(tuple(-a for a in self.x))
    def __sub__(self, other):
        return self + (-Q(other))
    def __rsub__(self, other):
        return Q(other) + (-self)
    def __mul__(self, other):
        y = Q(other).x
        z = [F(0)]*4
        for a,b in product(range(4), repeat=2):
            c = self.x[a]*y[b]
            if a&b&1: c *= self.rad
            if a&b&2: c = -c
            z[a^b] += c
        return Q(z)
    __rmul__=__mul__
    def conj(self):
        a,b,c,d=self.x
        return Q((a,b,-c,-d))
    def __eq__(self, other):
        return self.x == Q(other).x
    def __repr__(self):
        return str(self.x)

def mat(a):
    return tuple(tuple(Q(x) for x in row) for row in a)
def ident(n):
    return mat([[int(i==j) for j in range(n)] for i in range(n)])
def add(a,b):
    return tuple(tuple(x+y for x,y in zip(r,s)) for r,s in zip(a,b))
def sub(a,b):
    return add(a,scale(-1,b))
def scale(c,a):
    return tuple(tuple(c*x for x in row) for row in a)
def mul(a,b):
    return tuple(tuple(sum(x*y for x,y in zip(row,col)) for col in zip(*b)) for row in a)
def adj(a):
    return tuple(tuple(x.conj() for x in col) for col in zip(*a))
def kron(a,b):
    return tuple(tuple(a[i][j]*b[k][l] for j in range(len(a[0])) for l in range(len(b[0]))) for i in range(len(a)) for k in range(len(b)))
def tr(a):
    return sum(a[i][i] for i in range(len(a)))
def msum(xs):
    a=xs[0]
    for b in xs[1:]: a=add(a,b)
    return a
def v2(n):
    n=abs(n)
    assert n
    return (n & -n).bit_length()-1
def val(q):
    a,b,c,d=q.x
    assert b==c==d==0 and a
    return v2(a.numerator)-v2(a.denominator)

def check(k,r):
    t=F(1,2**k)
    Q.rad=t*(1-t)
    u=Q((0,1,0,0))
    i=Q((0,0,1,0))
    I=ident(2)
    P=mat([[1,0],[0,0]])
    R=mat([[t,u],[u,1-t]])
    C=scale(F(1,2),mat([[1,-i],[i,1]]))
    H=scale(F(1,2),mat([[1,1],[1,1]]))
    z=Q(2*t-1)+2*i*u
    J=scale(F(1,2),mat([[1,z.conj()],[z,1]]))
    U=[P,sub(I,P),R,sub(I,R)]
    V=[C,sub(I,C)]
    Up=[P,sub(I,P)]
    Vp=[H,sub(I,H),J,sub(I,J)]
    for S in (U,V,Up,Vp):
        for a in S:
            assert mul(a,a)==a and adj(a)==a and tr(a)==1
        assert msum(S)==scale(F(len(S),2),I)
        assert all(a!=b for x,a in enumerate(S) for b in S[x+1:])
    for A,B in ((U,V),(Up,Vp)):
        for a,b in product(A,B):
            assert tr(mul(a,b))==F(1,2)
    assert tr(mul(U[0],U[2]))==t and tr(mul(Vp[0],Vp[2]))==t
    assert tr(mul(U[0],U[2]))!=0 and tr(mul(U[0],U[2]))!=1
    assert tr(mul(Vp[0],Vp[2]))!=0 and tr(mul(Vp[0],Vp[2]))!=1
    # Off-diagonal entry in the first basis is nonzero: equivalent to
    # P R (I-P) != 0; this verifies independence of I,P,R.
    assert mul(mul(P,R),sub(I,P))!=scale(0,I)
    assert mul(mul(H,J),sub(I,H))!=scale(0,I)
    X=[kron(kron(a,b),ident(r)) for a,b in product(U,Up)]
    Y=[kron(kron(a,b),ident(r)) for a,b in product(V,Vp)]
    m=4*r
    for S in (X,Y):
        assert len(S)==8 and msum(S)==scale(2,ident(m))
        for a in S:
            assert mul(a,a)==a and adj(a)==a and tr(a)==r
        dens=[scale(F(1,r),a) for a in S]
        assert msum(dens)==scale(F(8,m),ident(m))
    for a,b in product(X,Y):
        assert mul(mul(a,b),a)==scale(F(1,4),a)
        assert mul(mul(b,a),b)==scale(F(1,4),b)
    # Pair traces on each side are exact rational t/r after density normalization.
    xx=tr(mul(scale(F(1,r),X[0]),scale(F(1,r),X[4])))
    yy=tr(mul(scale(F(1,r),Y[0]),scale(F(1,r),Y[2])))
    assert xx==yy==F(t,r)
    assert val(xx)==-k-v2(r) and 2*val(Q(m))==4+2*v2(r)
    assert val(xx)<=-6-2*v2(r)
    print(f"PASS k={k} r={r} m={m}: 16 projectors, 128 cross-compressions, trace val={val(xx)}")

def check_rich(k,free=False):
    a= -F(2**k-1,2**k)
    Q.rad=1-a*a
    b=Q((0,1,0,0))
    i=Q((0,0,1,0))
    I=ident(2)
    I4=ident(4)
    Z=mat([[1,0],[0,-1]])
    X=mat([[0,1],[1,0]])
    Wplus=add(scale(a,Z),scale(b,X))
    Wminus=sub(scale(a,Z),scale(b,X))
    W=[Z,scale(-1,Z),Wplus,scale(-1,Wplus)] if free else [Z,Wplus,Wminus]
    w=[F(1,4)]*4 if free else [-a/(1-a),F(1,2)/(1-a),F(1,2)/(1-a)]
    phase=[Q(1),Q(a)+i*b,Q(a)-i*b]
    weights=[-a/(1-a),F(1,2)/(1-a),F(1,2)/(1-a)]
    forward=[kron(scale(F(1,2),mat([[1,z.conj()],[z,1]])),I) for z in phase]
    backward=[scale(F(1,2),add(I4,kron(Z,u))) for u in W]
    for u in W:
        assert mul(u,u)==I and adj(u)==u and tr(u)==0
    assert msum([scale(v,u) for v,u in zip(w,W)])==scale(0,I)
    for S,ws in ((forward,weights),(backward,w)):
        assert sum(ws)==1
        assert msum([scale(v,u) for v,u in zip(ws,S)])==scale(F(1,2),I4)
        for u in S:
            assert mul(u,u)==u and adj(u)==u and tr(u)==2
    for u,v in product(forward,backward):
        assert mul(mul(u,v),u)==scale(F(1,2),u)
        assert mul(mul(v,u),v)==scale(F(1,2),v)
    if not free:
        assert k==2
        assert scale(1/(2*a),add(Wplus,Wminus))==Z
        assert val(Q(1/(2*a)))==1
        assert tr(mul(Wplus,Wminus))==F(1,4)
        overlap=tr(mul(backward[1],backward[2]))*F(1,2)
        assert overlap==F(9,16) and val(overlap)==-4
        assert all(val(tr(mul(u,v))*F(1,2))>=-4 for j,u in enumerate(backward) for v in backward[j+1:])
        print("PASS rich threshold: W0 in 2L, normalized overlap 9/16, valuation -4")
    else:
        assert k>=5
        assert Wplus[0][1]!=0
        assert val(Q(weights[0]))==0 and val(Q(weights[1]))==k-1
        assert tr(mul(backward[0],backward[2]))==F(1,2**k)
        assert val(tr(mul(backward[0],backward[2]))*F(1,4))==-k-2
        assert val(tr(mul(forward[1],forward[2]))*F(1,4))==-2*k-1
        print(f"PASS rich free antipodal k={k}: both old entry budgets fail; scalar detector applies")

if __name__=="__main__":
    for r in (1,2,3):
        check(8+v2(r),r)
    check_rich(2)
    check_rich(5,True)
    check_rich(8,True)
