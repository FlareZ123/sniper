#!/usr/bin/env python3
"""Independent high-precision contact brackets using the global one-dimensional theorem.
Only integer/Fraction arithmetic. mpmath was used to choose trial decimal
endpoints, but it is not imported or trusted by this checker.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial
import global_critical_agent6 as g

# Reuse the directed interval primitives, not the low-precision tables.
g.S=1<<320; g.NLOG=110; g.BISECT=250
S=g.S; I=g.I; g.log_grid.cache_clear(); g.chi.cache_clear()
g.LOG2=g.log_reduced(2,1)

def atan(n):
    p=sum((Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(80)),Q(0))
    return I(I.of(p).a,I.of(p+Q(1,161*n**161)).b)
C=g.log(2*(16*atan(5)-4*atan(239)))/2
B=[Q(1)]
for m in range(1,43):
    B.append(-sum((comb(m+1,k)*B[k] for k in range(m)),Q(0))/(m+1))
assert B[2]==Q(1,6) and B[4]==Q(-1,30) and B[6]==Q(1,42)

@lru_cache(maxsize=32)
def gamma_point(a):
    x=I.point(a);z=x+256;w=z.inv();lz=g.log(z)
    ans=[(z-Q(1,2))*lz-z+C,lz-w/2,w+w*w/2,-w*w-w*w*w]
    for r in range(4):
        for j in range(1,22):
            c=B[2*j]*Q((-1)**r*factorial(2*j-2+r),factorial(2*j))
            term=c*w**(2*j-1+r)
            if j<21:ans[r]+=term
            else:ans[r]+=I(min(0,term.a),max(0,term.b))
    for k in range(256):
        t=x+k;v=t.inv()
        ans[0]-=g.log(t);ans[1]-=v;ans[2]+=v*v;ans[3]-=2*v*v*v
    return tuple(ans)

def gamma_box(x):
    a,b=gamma_point(x.a),gamma_point(x.b)
    return tuple(I(b[j].a,a[j].b) if j==2 else I(a[j].a,b[j].b) for j in range(4))

def box(a,b):return I(I.of(Q(a)).a,I.of(Q(b)).b)

def data(x):
    L,P,P1,P2=gamma_box(x);h=x*(x-1);q=h*P/L
    y=g.y_bounds(x,q);assert y is not None and y.a>0
    v=1+y;k=2*x-1-y;p=2*h*v+y*(v*v-4*x*x)
    s1=P1*h*v*k-P*p
    return L,P,P1,P2,h,y,s1

def bracket(z,a,b):
    assert Q(z.a,S)>Q(a) and Q(z.b,S)<Q(b),(a,b,Q(z.a,S),Q(z.b,S))
    print('PASS',a,'< value <',b,flush=True)

def show(z,digits):
    m=10**digits;l=z.a*m//S;r=g.ceil(z.b*m,S)
    def s(a):
        sign='-' if a<0 else '';a=abs(a);return f'{sign}{a//m}.{a%m:0{digits}d}'
    print(s(l),s(r),flush=True)

if __name__=='__main__':
    xl='8.89141040515242185656769335038365452258593696599144007985163500'
    xh='8.89141040515242185656769335038365452258593696599144007985163501'
    assert data(I.of(Q(xl)))[-1].b<0
    assert data(I.of(Q(xh)))[-1].a>0
    print('PASS contact slope signs at',xl,xh,flush=True)
    x=box(xl,xh);L,P,P1,P2,h,y,_=data(x);t=h/y-x
    bracket(t,'212.437324847311952800326567222603703404266754733500080859','212.437324847311952800326567222603703404266754733500080860')
    print('contact parameter 54-digit enclosure:',end=' ');show(t,54)
    D=g.log(1+y);v=1+y
    Dt=-y*y/(h*v);Dxt=y*y/(h*h)*(1-2*x/(v*v))
    Gt=P*Dt-L*Dxt
    D3=y*y*(4*x*((x*x+3*x)*y-3*h)-2*y*v*v*v)/(h*h*h*v*v*v)
    Gxx=P2*D-L*D3
    assert Gt.b<0<Gxx.a
    c2=-2*Gt/Gxx
    from math import isqrt
    c=I(isqrt(c2.a*S),isqrt(c2.b*S)+1)
    print('fold coefficient enclosure:',end=' ');show(c,50)
    print('critical-value-gap coefficient enclosure:',end=' ');show(-Q(4,3)*Gt*c/(D*D),50)
    al='5.59597317193764184685243084369515160139778934313418487287185064'
    ah='5.59597317193764184685243084369515160139778934313418487287185065'
    def J(a):
        L,P,*_=gamma_box(a);return L*(2*a-1)-a*(a-1)*P
    assert J(I.of(Q(al))).b<0<J(I.of(Q(ah))).a
    a=box(al,ah);L,P,P1,_=gamma_box(a);h=a*(a-1);jp=2*L-h*P1
    assert jp.a>0
    print('PASS limiting lower root bracket',al,ah,flush=True)
    print('lower branch 1/tau coefficient enclosure:',end=' ');show(h*L*(a+Q(1,2))/jp,50)
    yl='3.92155363456750509245676231175447874159442761734990834159239559'
    yh='3.92155363456750509245676231175447874159442761734990834159239560'
    def chi(y):return (1+y)*g.log(1+y)/y
    assert chi(I.of(Q(yl))).b<2*S<chi(I.of(Q(yh))).a
    Y=box(yl,yh);beta=I(isqrt(Y.a*S),isqrt(Y.b*S)+1)
    print('PASS limiting upper squared scale bracket',yl,yh,flush=True)
    print('upper beta enclosure:',end=' ');show(beta,50)
    print('PASS high-precision one-dimensional contact certificate',flush=True)
