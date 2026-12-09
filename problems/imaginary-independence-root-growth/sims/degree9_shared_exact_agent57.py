from fractions import Fraction as F

class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo,I): self.lo,self.hi=lo.lo,lo.hi; return
        self.lo=F(lo);self.hi=F(lo if hi is None else hi)
        assert self.lo<=self.hi
    def __add__(a,b):
        b=I(b);return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-I(b)
    def __rsub__(a,b):return I(b)+-a
    def __mul__(a,b):
        b=I(b);t=[a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi];return I(min(t),max(t))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b);assert b.lo*b.hi>0;return a*I(1/b.hi,1/b.lo)
    def __rtruediv__(a,b):return I(b)/a
    def __pow__(a,n):
        assert n>=0
        if n==0:return I(1)
        if n%2==0 and a.lo<=0<=a.hi:return I(0,max(abs(a.lo),abs(a.hi))**n)
        t=[a.lo**n,a.hi**n];return I(min(t),max(t))
    def root(a,k,scale=10**30):
        assert a.lo>0
        def floor_root(x):
            v=x.numerator*scale**k//x.denominator;hi=1
            while hi**k<=v:hi*=2
            lo=hi//2
            while hi-lo>1:
                m=(lo+hi)//2
                if m**k<=v:lo=m
                else:hi=m
            return lo
        return I(F(floor_root(a.lo),scale),F(floor_root(a.hi)+1,scale))

def G(A,s):
    A,s=I(A),I(s);B=1/A;u=(A+B)/2;ux=(A-B)/2
    R=6*u;Rx=6*ux;C=3*(A**2+B**2)+9;Cx=6*(A**2-B**2)
    L=s*u.root(5);Lx=L*ux/(5*u)
    T=C*R-R**2/L;Tx=Cx*R+C*Rx-2*R*Rx/L+R**2*Lx/L**2
    Y=T-B**3-9*(A+B);Yx=Tx+3*B**3-9*(A-B)
    y=Y.root(3)
    value=T/L+L/R-9-3*B**2-3*y**2
    derivative=Tx/L-T*Lx/L**2+Lx/R-L*Rx/R**2+6*B**2-2*Yx/y
    return value,derivative

slo=F('378.5498827220');shi=F('378.5498827222');a0=F('1.028551125326')
g,gx=G(a0,slo)
assert g.hi+max(abs(gx.lo),abs(gx.hi))**2/8<0
assert G(a0,shi)[0].lo>0
assert G(F('1.0285511253'),I(slo,shi))[1].lo>0
assert G(F('1.0285511254'),I(slo,shi))[1].hi<0
assert F(6)/shi**5>F('0.00000087855273537')**2
assert F(6)/slo**5<F('0.00000087855273538')**2
assert F(89,125)**5>F(3,4)**6
assert F(4,5)*347/(8**2*12)>F(33,347)
assert F(363,347)<F(4,3)
assert 8*(33*12+363**2+12*33)<110**3
assert 3*5**2-F(2,3)*5-F(125,347)-F(24,347*25)>F(379,6)
assert F(347,6)*F(3,4)*F(4,5)*F(17,80)-F(6,347)*(62*F(4,3)+2*29+25*F(11,10))>4
assert F(1,8)-F(232,347**2)>0
print('PASS: strict balancing and concavity constants; isolated optimum s and A; constant brackets')
print('s in',float(slo),float(shi),'A in',1.0285511253,1.0285511254)
