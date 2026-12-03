"""Exact rotation-number comparison and all-weight small-denominator certificates."""
from fractions import Fraction as F
from math import gcd,isqrt

class Surd:
    """a+b*sqrt(D), with exact rational coefficients; D>=1 fixed per computation."""
    def __init__(self,a,b,D):
        a,b=F(a),F(b); r=isqrt(D)
        if r*r==D:a,b=a+b*r,F(0)
        self.a,self.b,self.D=a,b,D
    def coerce(self,x):
        if isinstance(x,Surd):
            assert x.D==self.D
            return x
        return Surd(x,0,self.D)
    def __add__(self,x):
        x=self.coerce(x);return Surd(self.a+x.a,self.b+x.b,self.D)
    __radd__=__add__
    def __neg__(self):return Surd(-self.a,-self.b,self.D)
    def __sub__(self,x):return self+-self.coerce(x)
    def __rsub__(self,x):return self.coerce(x)+-self
    def __mul__(self,x):
        x=self.coerce(x);return Surd(self.a*x.a+self.D*self.b*x.b,self.a*x.b+self.b*x.a,self.D)
    __rmul__=__mul__
    def __truediv__(self,x):
        x=self.coerce(x);den=x.a*x.a-self.D*x.b*x.b
        if not den:raise ZeroDivisionError
        return self*Surd(x.a/den,-x.b/den,self.D)
    def __rtruediv__(self,x):return self.coerce(x)/self
    def sign(self):
        a,b=self.a,self.b
        sa=(a>0)-(a<0);sb=(b>0)-(b<0)
        if not sa:return sb
        if not sb or sa==sb:return sa
        d=a*a-self.D*b*b
        return sa*((d>0)-(d<0))
    def __lt__(self,x):return (self-x).sign()<0
    def __le__(self,x):return (self-x).sign()<=0
    def __eq__(self,x):return (self-x).sign()==0
    def __repr__(self):return f'({self.a})+({self.b})sqrt({self.D})'

def balanced_word(P,q):
    assert P>0 and q>0 and gcd(P,q)==1
    return [((i+1)*P+q-1)//q-(i*P+q-1)//q for i in range(q)]

def period_exists(w,P,q):
    assert w>0
    # Sharp elementary bounds are necessary for the candidate.
    if P*P<4*w*q*q or P*P>(1+4*w)*q*q:return False
    alpha=Surd(F(-1,2),F(1,2),1+4*w);high=alpha+1
    lo,hi=alpha,high
    a,b,c,d=1,0,0,1
    for k in balanced_word(P,q):
        lo,hi=max(alpha,k-w/lo),min(high,k-w/hi)
        if hi<lo:return False
        a,b,c,d=k*a-w*c,k*b-w*d,a,b
    def inv(t):return (d*t-b)/(a-c*t)
    L,U=inv(lo),inv(hi)
    assert L<=U
    def Q(t):return c*t*t+(d-a)*t-b
    vals=[Q(L),Q(U)]
    if c:
        v=alpha.coerce(F(a-d,2*c))
        if L<=v<=U:vals.append(Q(v))
    return min(vals).sign()<=0<=max(vals).sign()

def intercept(w,q):
    c=F(0)
    for _ in range(q):
        p,d=c.numerator,c.denominator
        s0=(p+isqrt(w*d*d))//d
        c=min(F(s)+w/(s-c) for s in [s0,s0+1] if s>c)
    return c

def compare(w,P,q):
    """Return sign(rho_w - P/q), exactly, including equality."""
    if period_exists(w,P,q):return 0
    d=intercept(w,q)-P
    assert d
    return (d>0)-(d<0)

# Integer polynomials in a nonnegative indeterminate x (coefficient list, low first).
def trim(a):
    a=list(a)
    while len(a)>1 and a[-1]==0:a.pop()
    return tuple(a)
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
def scale(a,n):return trim(n*x for x in a)
def power(a,n):
    out=(1,)
    while n:
        if n&1:out=mul(out,a)
        a=mul(a,a);n//=2
    return out

def psgn(a):
    """Certified strict sign for all x>=0 (or identically zero), else None."""
    if all(x==0 for x in a):return 0
    if a[0]>0 and all(x>=0 for x in a):return 1
    if a[0]<0 and all(x<=0 for x in a):return -1
    return None
Z=(0,);O=(1,)
# Pairs (A,B) represent A+B*alpha, alpha^2+alpha=w, where w is polynomial.
def qa(x,y):return add(x[0],y[0]),add(x[1],y[1])
def qn(x):return neg(x[0]),neg(x[1])
def qs(x,y):return qa(x,qn(y))
def qm(x,y,w):
    return add(mul(x[0],y[0]),mul(w,mul(x[1],y[1]))),sub(add(mul(x[0],y[1]),mul(x[1],y[0])),mul(x[1],y[1]))
def qsc(x,a):return mul(x[0],a),mul(x[1],a)
def qsgn(x,w):
    A,B=x;R=sub(scale(A,2),B);sr,sb=psgn(R),psgn(B)
    if sr==0:return sb
    if sb==0:return sr
    if sr==sb and sr is not None:return sr
    if sr is not None and sb is not None:
        ds=psgn(sub(mul(R,R),mul(mul(B,B),add(O,scale(w,4)))))
        if ds is not None:return sr*ds
    return None

def step(k,w,M):
    a,b,c,d=M
    return sub(mul(k,a),mul(w,c)),sub(mul(k,b),mul(w,d)),a,b

def certify_progression(q,p0,m0):
    """Certify equality/non-equality at every m>=m0 for the class
    P=p0+2*q*q*m, w=(P*P-delta)/(4*q*q), delta=p0^2 mod 4*q*q.
    Returns a proof method or None; no numerical sampling is used.
    """
    delta=p0*p0%(4*q*q);P0=p0+2*q*q*m0
    assert gcd(p0,q)==1 and delta<=q*q
    w=((P0*P0-delta)//(4*q*q),P0,q*q)
    assert w[0]>0
    k=(P0//q,2*q);r=p0%q
    digits=[add(k,(((i+1)*r+q-1)//q-(i*r+q-1)//q,)) for i in range(q)]
    mats=[(O,Z,Z,O)]
    for d in digits:mats.append(step(d,w,mats[-1]))
    a,b,c,d=mats[-1];disc=sub(mul(add(a,d),add(a,d)),scale(power(w,q),4))
    sd=psgn(disc)
    if sd==-1:return 'no-discriminant'
    # Any canonical orbit starts at its least point; rank q-1 occurs at l.
    L,one,H=(Z,O),(O,Z),(O,O)
    l=next(i for i in range(q) if (-i*r)%q==q-1)
    a0,b0,c0,d0=mats[l]
    X=qs(qsc(H,d0),(b0,Z));Y=qs((a0,Z),qsc(H,c0))
    if qsgn(Y,w)!=1:return None
    if qsgn(qs(X,qm(L,Y,w)),w)==-1:return 'no-empty'
    def Q(x,y):return qa(qa(qsc(qm(x,x,w),c),qsc(qm(x,y,w),sub(d,a))),qsc(qm(y,y,w),neg(b)))
    qL,qU,cs=qsgn(Q(L,one),w),qsgn(Q(X,Y),w),psgn(c)
    if cs==1 and qL==qU==-1:return 'no-convex'
    if cs==-1 and qL==qU==1:return 'no-concave'
    # For positive certificates, every proper iterate must stay in the interval.
    for ai,bi,ci,di in mats[:-1]:
        for x,y in [(L,one),(X,Y)]:
            den=qa(qsc(x,ci),qsc(y,di));num=qa(qsc(x,ai),qsc(y,bi))
            if qsgn(den,w)!=1 or qsgn(qs(num,qm(L,den,w)),w) not in [0,1] or qsgn(qs(qm(H,den,w),num),w) not in [0,1]:return None
    if qL is not None and qU is not None and qL*qU<=0:return 'yes-cross'
    if cs not in [-1,1]:return None
    VX,VY=(sub(a,d),Z),(scale(c,2),Z)
    if cs<0:VX,VY=qn(VX),qn(VY)
    if qsgn(qs(VX,qm(L,VY,w)),w) in [0,1] and qsgn(qs(qm(X,VY,w),qm(VX,Y,w)),w) in [0,1] and sd in [0,1] and (qL==cs or qU==cs):return 'yes-vertex'
    return None

def all_weight_census(Q=12,cap=128):
    """Complete classification if every progression obtains a sign proof by cap.
    Any initial omitted m is checked by the independent exact fixed-weight test.
    """
    counts={};families=[];exceptions=[];unresolved=[]
    for q in range(2,Q+1):
        counts[q]={}
        for p0 in range(2*q*q):
            delta=p0*p0%(4*q*q)
            if gcd(p0,q)!=1 or delta>q*q:continue
            start=0 if p0*p0-delta>=4*q*q else 1
            shifts=[0]+[2**i for i in range(cap.bit_length()) if 2**i<=cap]
            for shift in shifts:
                proof=certify_progression(q,p0,start+shift)
                if proof is not None:break
            else:
                unresolved.append((q,p0,delta));continue
            counts[q][proof]=counts[q].get(proof,0)+1
            for m in range(start,start+shift):
                P=p0+2*q*q*m;w=(P*P-delta)//(4*q*q)
                if period_exists(w,P,q):exceptions.append((q,p0,m,w,P))
            if proof.startswith('yes'):families.append((q,p0,delta,start+shift))
    return counts,families,exceptions,unresolved

if __name__=='__main__':
    import sys,time
    Q=int(sys.argv[1]) if len(sys.argv)>1 else 12
    t=time.monotonic();counts,families,exceptions,unresolved=all_weight_census(Q)
    print('counts:',counts);print('families (q,p0,delta,start):',families);print('finite exceptions (q,p0,m,w,P):',exceptions);print('unresolved:',unresolved);print('seconds:',time.monotonic()-t)
    assert not unresolved
