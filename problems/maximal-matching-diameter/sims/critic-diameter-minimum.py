#!/usr/bin/env python3
"""Exact certificate for Engbers--Erey Conjecture 7.1.
All sign decisions use integers or fractions, never floating point.
The manuscript proves the real-root error bounds and the graph reductions.
Run: python3 critic-diameter-minimum.py
"""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError('Run without -O: assertions are the certificate.')

N, D = [1, 1, 1], [0, 0, 1]
for j in range(3, 151):
    N.append(N[j-2]+N[j-3])
    D.append(N[j]+D[j-2]+D[j-3])
alpha = [F(d,n) for n,d in zip(N,D)]
t = [F(0)]+[F(N[j-1],N[j]) for j in range(1,len(N))]
delta = [F(0)]+[alpha[j]-alpha[j-1] for j in range(1,len(N))]

class I:
    """Closed rational interval, enclosing each elementary operation."""
    def __init__(self,l,h=None):
        self.l=F(l); self.h=F(l if h is None else h)
        assert self.l<=self.h
    @staticmethod
    def cv(x): return x if isinstance(x,I) else I(x)
    def __add__(x,y):
        y=I.cv(y); return I(x.l+y.l,x.h+y.h)
    __radd__=__add__
    def __neg__(x): return I(-x.h,-x.l)
    def __sub__(x,y): return x+-I.cv(y)
    def __rsub__(x,y): return I.cv(y)+-x
    def __mul__(x,y):
        y=I.cv(y); v=[x.l*y.l,x.l*y.h,x.h*y.l,x.h*y.h]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=I.cv(y); assert y.l>0; return x*I(1/y.h,1/y.l)

r=I(F(132471795,10**8),F(132471796,10**8))
assert r.l**3-r.l-1<0<r.h**3-r.h-1 and r.l+1>F(9,4)
ell=(r+1)/(2*r+3)
gamma=2*ell+r/(r+1)*ell-1-(2*r)/(2*r+3)*ell
assert (r*r*(r+1)/(2*r+3)).l>F(1,2)
assert -1<ell.l<=ell.h<1 and -1<gamma.l<=gamma.h<1
q=F(2,3); eps=F(1,100000); e=I(-eps,eps)
assert 4*q**49*(7+2*49)/(1-4*q**49)<eps
assert 4*(q**49+q**50)/(1-4*q**50)<eps
T=I(1)/r+e; E=ell+2*e

# Polynomial arithmetic in (value at 1, derivative at 1).
def add(x,y): return x[0]+y[0],x[1]+y[1]
def mul(x,y): return x[0]*y[0],x[1]*y[0]+x[0]*y[1]
def z(x): return x[0],x[0]+x[1]
def times(x,k): return k*x[0],k*x[1]
def f(j): return N[j],D[j]
def det(x,y): return x[1]*y[0]-y[1]*x[0]
def mean(x): return F(x[1],x[0])

def one_site_checks():
    # The Director's single-center shifted quadratic, independently replayed.
    for a in range(2,50):
        for b in range(2,50):
            X=mul(f(a),f(b))
            Y=add(mul(f(a-1),f(b)),mul(f(a),f(b-1)))
            U=f(a+b-1); V=add(U,f(a+b-2))
            A=det(X,U); B=det(X,V)+det(Y,U); C=det(Y,V)
            assert A>=0 and 2*A+B>=0 and A+B+C>0,(a,b)
    def signs(L,ta,tb,tp,da,db,dp):
        S=ta+tb; R=1+tp; U=ta*da+tb*db; V=tp*dp
        H=L*(2+S+R)+V-U
        G=L+V/(1+R)-U/(1+S)
        assert L.l>=0 and H.l>=0 and G.l>0
    for a in range(2,50):
        signs(alpha[a]-(a-1)*ell+2*e,I(t[a]),T,T,I(delta[a]),E,E)
    signs(ell+gamma+3*e,T,T,T,E,E,E)
    print('single-site: 2304 finite pairs, 48 mixed, 1 infinite quadrant PASS')

# a,c count vertices outside the two support sites; b counts between them.
def two_site(a,b,c):
    fa,fc=f(a),f(c); A=add(fa,f(a-1)); C=add(fc,f(c-1))
    if b==0: return add(z(mul(fa,fc)),z(z(mul(A,C))))
    X=mul(mul(A,C),f(b))
    Y=mul(add(mul(fa,C),mul(A,fc)),f(b-1))
    Z=(0,0) if b==1 else mul(mul(fa,fc),f(b-2))
    return z(z(add(add(X,Y),Z)))

def gap_interval(a,b,c):
    # None denotes all lengths >=50 for a,c, >=51 for b.
    jj=(a,b,c); m=jj.count(None); assert m>=1
    L=sum((alpha[j]-j*ell for j in jj if j is not None),I(0))+(m-1)*gamma+(m+1)*e
    def td(j): return (T,E) if j is None else (I(t[j]),I(delta[j]))
    ta,da=td(a); tc,dc=td(c); A=1+ta; C=1+tc; A1=ta*da; C1=tc*dc
    if b==0: return L+(A*C-A1*C-A*C1)/(1+A*C)
    tb,db=td(b)
    if b==1: u=I(0); dp=I(0)
    else:
        tprev,dp=td(None if b is None else b-1); u=tb*tprev
    Q=A*C+(A+C)*tb+u
    W=A1*C+A*C1+tb*((A+C)*db+A1+C1)+u*(db+dp)
    return 1+L-W/Q

def threshold_checks():
    n=0; best=None; where=None
    for a in range(1,50):
        for c in range(a,50):
            if a==c==1: continue
            for b in range(51):
                if a+b+c<8: continue
                x=two_site(a,b,c); y=z(f(a+b+c)); assert det(x,y)>0,(a,b,c)
                g=mean(x)-mean(y)
                if best is None or g<best: best,where=g,(a,b,c)
                n+=1
    assert (n,best,where)==(62396,F(1,306),(1,4,4))
    print('two-site finite:',n,'PASS, minimum gap',best,'at',where)
    n=0; best=None; where=None
    for a in list(range(1,50))+[None]:
        for c in (list(range(a,50))+[None] if a is not None else [None]):
            for b in list(range(51))+[None]:
                if None not in (a,b,c) or a==c==1: continue
                g=gap_interval(a,b,c); assert g.l>0,(a,b,c)
                if best is None or g.l<best: best,where=g.l,(a,b,c)
                n+=1
    assert n==3824 and best>F(35,1000)
    print('two-site tail:',n,'boxes PASS, lower gap > 0.035 at every box')

# Independent left-to-right caterpillar polynomial recurrence, including
# arbitrary leaf multiplicities.  No tree census is needed.
def caterpillar(ks):
    older=(1,0); A=(ks[0],ks[0]); total=add(A,(int(ks[0]==0),0))
    for k in ks[1:]:
        newA=z(add(times(total,k),older))
        newTotal=add(newA,A if k==0 else (0,0))
        older,A,total=total,newA,newTotal
    return total

def short_checks():
    negatives=[]; n=0
    for p in range(3,8):
        for a in range(1,p):
            for c in range(a,p):
                b=p-a-c
                if b<0 or a==c==1: continue
                ks=[0]*(p+2); ks[a]=1; ks[p+1-c]=1
                x=two_site(a,b,c); assert x==caterpillar(ks)
                g=mean(x)-1-alpha[p]
                if g<0: negatives.append((a,b,c,g))
                n+=1
    assert negatives==[(1,2,4,F(-1,45))]
    ks=[0]*9;ks[1]=ks[4]=1
    broom=[0]*9;broom[1]=2
    assert mean(caterpillar(ks))-mean(caterpillar(broom))==F(16,171)
    gaps=[]
    for i in range(1,8):
        ext=ks.copy();ext[i]+=1
        gaps.append(mean(caterpillar(ext))-1-alpha[7])
    assert gaps==[F(1,30),F(18,65),F(18,65),F(3,40),F(11,30),F(29,120),F(4,45)]
    print('short distinct sites:',n,'cases, sole negative handled by 7 positive extensions')

if __name__=='__main__':
    one_site_checks();threshold_checks();short_checks()
    print('ALL EXACT CERTIFICATE OBLIGATIONS PASS')
