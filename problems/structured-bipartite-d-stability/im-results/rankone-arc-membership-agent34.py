"""Exact complex semicircle-sum and rank-one impedance membership (standard library).
All inputs rational; no floating-point tolerance. This evaluates specified points,
not the outer algebraic sign decomposition from the accompanying theorems.
"""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
from math import isqrt
class Field:
    """Formal square-root monomials, with exact real sign even if dependent."""
    def __init__(self, radicands):
        self.r=tuple(map(Q,radicands))
        assert all(x>0 for x in self.r)
    def const(self,x):return Rad(self,{0:Q(x)})
    def root(self,i):
        x=self.r[i];a,b=isqrt(x.numerator),isqrt(x.denominator)
        if a*a==x.numerator and b*b==x.denominator:return self.const(Q(a,b))
        return Rad(self,{1<<i:Q(1)})
    @lru_cache(None)
    def factor(self,mask):
        z=Q(1)
        while mask:
            bit=mask&-mask;z*=self.r[bit.bit_length()-1];mask^=bit
        return z
    @lru_cache(None)
    def sign(self,terms):
        if not terms:return 0
        mask=0
        for m,_ in terms:mask|=m
        if not mask:
            v=terms[0][1];return (v>0)-(v<0)
        bit=1<<(mask.bit_length()-1)
        A=Rad(self,{m:v for m,v in terms if not m&bit})
        B=Rad(self,{m^bit:v for m,v in terms if m&bit})
        sa,sb=A.sign(),B.sign()
        if not sa:return sb
        if not sb or sa==sb:return sa
        diff=A*A-self.r[bit.bit_length()-1]*B*B
        return sa*diff.sign()
class Rad:
    def __init__(self,F,d):
        self.F=F;self.d={m:Q(v) for m,v in d.items() if v}
    def coerce(self,x):
        if isinstance(x,Rad):assert x.F is self.F;return x
        return self.F.const(x)
    def __add__(self,other):
        other=self.coerce(other);d=self.d.copy()
        for m,v in other.d.items():d[m]=d.get(m,0)+v
        return Rad(self.F,d)
    __radd__=__add__
    def __neg__(self):return Rad(self.F,{m:-v for m,v in self.d.items()})
    def __sub__(self,x):return self+-self.coerce(x)
    def __rsub__(self,x):return self.coerce(x)+-self
    def __mul__(self,other):
        other=self.coerce(other);d={}
        for m,v in self.d.items():
            for n,w in other.d.items():
                k=m^n;d[k]=d.get(k,0)+v*w*self.F.factor(m&n)
        return Rad(self.F,d)
    __rmul__=__mul__
    def sign(self):return self.F.sign(tuple(sorted(self.d.items())))
    def __lt__(self,x):return (self-x).sign()<0
    def __gt__(self,x):return (self-x).sign()>0
    def __le__(self,x):return (self-x).sign()<=0
    def __ge__(self,x):return (self-x).sign()>=0
    def __eq__(self,x):return (self-x).sign()==0
# Branch tuple: lower y, upper y, endpoint inclusion flags, real branch sign,
# and rational real coordinates at lower and upper endpoints.
def branches(a,b,R):
    if a>0:
        m=b/2-R
        return [(m,b,True,False,1,a/2,a),(m,0,True,False,-1,a/2,Q(0))]
    if a<0:
        m=b/2+R
        return [(b,m,False,True,-1,a,a/2),(0,m,False,True,1,Q(0),a/2)]
    return [(min(b,0),max(b,0),False,False,1 if b>0 else -1,Q(0),Q(0))]
def signq(x):return (x>0)-(x<0)
def sign_plus_root(d,sgn,T):
    """Sign of rational d + sgn*sqrt(T), T a positive Rad."""
    sd=signq(d)
    if not sd:return sgn
    if sd==sgn:return sd
    return sd*(d*d-T).sign()
def attains_arc_sum(coefficients,target):
    """Exact rational complex arc-sum membership; pairs (real,imag).

    Return True iff sum_i k_i/(1+i*tau_i) = target for finite tau_i>0.
    Zero coefficients, real coefficients and arbitrary complex target allowed.
    """
    X,Y=map(Q,target)
    terms=[(Q(a),Q(b)) for a,b in coefficients if a or b]
    if not terms:return X==0 and Y==0
    a,b=map(list,zip(*terms));n=len(a)
    sq=[(x*x+y*y)/4 for x,y in zip(a,b)]
    F=Field(sq);R=[F.root(i) for i in range(n)];zero=F.const(0)
    for br in product(*(branches(a[i],b[i],R[i]) for i in range(n))):
        sl=(sum((v[0] for v in br),zero)-Y).sign();su=(sum((v[1] for v in br),zero)-Y).sign()
        if sl>0 or su<0 or (sl==0 and not all(v[2] for v in br)) or (su==0 and not all(v[3] for v in br)):continue
        below=above=False
        for states in product((-1,0,1),repeat=n):
            I=[i for i in range(n) if states[i]==0]
            C=F.const(-Y);E=Q(0);admissible=True;S=zero
            for i,k in enumerate(states):
                lo,hi,lc,hc,sig,xlo,xhi=br[i]
                if k==-1:C+=lo;E+=xlo;admissible &= lc
                elif k==1:C+=hi;E+=xhi;admissible &= hc
                else:C+=b[i]/2;E+=a[i]/2;S+=sig*R[i]
            if not I:
                if C.sign():continue
                val=signq(E-X)
            elif S.sign():
                ss=S.sign();T=S*S-C*C
                if T.sign()<=0:continue
                good=True
                for i in I:
                    lo,hi,_,_,sig,_,_=br[i]
                    yl=(b[i]/2-lo)*S-sig*R[i]*C
                    yu=(hi-b[i]/2)*S+sig*R[i]*C
                    if yl.sign()!=ss or yu.sign()!=ss:good=False;break
                if not good:continue
                val=sign_plus_root(E-X,ss,T)
            else:
                if C.sign():continue
                qlo=F.const(-1);qhi=F.const(1)
                for i in I:
                    lo,hi,_,_,sig,_,_=br[i]
                    invR=R[i]*(1/sq[i]);center=b[i]/2
                    if sig==1:L=(center-hi)*invR;U=(center-lo)*invR
                    else:L=(lo-center)*invR;U=(hi-center)*invR
                    qlo=max(qlo,L);qhi=min(qhi,U)
                if not qlo<qhi:continue
                val=signq(E-X)
            if val==0 and admissible:return True
            below |= val<0
            above |= val>0
            if below and above:return True
    return False
def impedance(r,w,times):
    r=Q(r);w=list(map(Q,w));times=list(map(Q,times));c=1-r
    x=[(1/(1+t*t),-t/(1+t*t)) for t in times]
    A=c+r*sum(u for u,v in x);B=r*sum(v for u,v in x)
    C=sum(z*u for z,(u,v) in zip(w,x));D=sum(z*v for z,(u,v) in zip(w,x))
    return ((A*C+B*D)/(C*C+D*D),(B*C-A*D)/(C*C+D*D))
if __name__=='__main__':
    import random
    rng=random.Random(34)
    for n in range(1,5):
        for _ in range(15):
            r=Q(rng.randrange(1,10),10)
            w=[Q(rng.randrange(1,10),10) for i in range(n)]
            times=[Q(rng.randrange(1,10),rng.randrange(1,10)) for i in range(n)]
            g,h=impedance(r,w,times)
            if h:assert attains_impedance(r,w,g,h),(n,r,w,times,g,h)
        print(n,'generated exact impedances passed',flush=True)
    for _ in range(150):
        r=Q(rng.randrange(1,10),10);q=Q(rng.randrange(1,10),10)
        g=Q(rng.randrange(1,30),20);h=-Q(rng.randrange(1,20),20)
        Lam=(1+r)/(1+q);u2=(h/g)**2
        expected=1<g<Lam and u2<(g-1)*(1+r-(1+q)*g)/(g*g*(1+q))
        assert attains_impedance(r,[1,q],g,h)==expected,(r,q,g,h,expected)
        h=-h;gmax=min(1,(1+r)/(1+q))
        if not g<gmax:continue
        g0=(4*q-r*r*(1+q)**2)/(4*(1-r)*q*(1+q))
        expected=r/(2-r)<q<1 and g0<g<gmax and u2>=(1+r-(1+q)*g)*(1-q*g)*(1-g)/(g*g*(1+q)*q*(g-g0))
        assert attains_impedance(r,[1,q],g,h)==expected,(r,q,g,h,expected)
    print('Exact two-weight regression against analytic lead/lag formulas passed.')def attains_impedance(r,weights,g,h):
    """Is (g+i h) exactly attainable by a rank-one group?"""
    r,g,h=map(Q,(r,g,h));w=list(map(Q,weights))
    assert 0<=r<1 and g>0 and h and min(w)>0
    return attains_arc_sum([(g*x-r,h*x) for x in w],(1-r,0))



    # General complex coefficients, including zeros and real coefficients.
    def mul(z,t):return (z[0]*t[0]-z[1]*t[1],z[0]*t[1]+z[1]*t[0])
    for n in range(1,5):
        for _ in range(35):
            ks=[(Q(rng.randrange(-3,4),2),Q(rng.randrange(-3,4),3)) for i in range(n)]
            ts=[Q(rng.randrange(1,8),rng.randrange(1,8)) for i in range(n)]
            pts=[mul(k,(1/(1+t*t),-t/(1+t*t))) for k,t in zip(ks,ts)]
            target=tuple(map(sum,zip(*pts)))
            assert attains_arc_sum(ks,target),(ks,ts,target)
    assert attains_arc_sum([], (0,0))
    assert not attains_arc_sum([(0,0)], (1,0))
    assert not attains_arc_sum([(1,0)], (1,0))
    assert not attains_arc_sum([(1,0)], (0,0))
    assert attains_arc_sum([(1,0)],(Q(1,2),-Q(1,2)))
    assert attains_arc_sum([(0,1)],(Q(1,2),Q(1,2)))
    assert not attains_arc_sum([(0,1)],(-Q(1,2),Q(1,2)))
    print('General complex arc-sum regressions passed.')
