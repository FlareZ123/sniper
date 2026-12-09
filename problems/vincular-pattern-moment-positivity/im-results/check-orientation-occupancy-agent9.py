from fractions import Fraction as F
from math import factorial,isqrt
from functools import lru_cache

A=F(1209,2000); B=F(921,4000); C0=F(73,800)
def log_upper(x):
    z=(1-x)/(1+x)
    return -2*sum(z**(2*r+1)/(2*r+1) for r in range(10))
assert 1-A+A*log_upper(A)<C0
assert F(1,2)-B+B*log_upper(2*B)<C0
def exp_upper(x,N=14):
    return sum(x**j/factorial(j) for j in range(N))+x**N/factorial(N)/(1-x/F(N+1))

rho=F(199,200)
for z,c,t,eb in [(F(3,5),F(81,100),5,F(8,3)),(F(3,4),F(85,100),7,F(3)),(F(1),F(9,10),10,F(3))]:
    assert exp_upper(t*(1-c))<eb
    a=z/F(39,20)
    assert (eb/t)**a.denominator*F(15,2)**a.numerator<rho**a.denominator
assert (1-F(3,2)/F(9,20)**2)/F(39,20)>-4
assert F(3,2)+2*F(3,2)/F(9,20)+1<10
assert 24/F(39,20)**2<7
assert F(81,100)*F(39,20)>F(3,2)

def cap(z):
    if z<=F(3,5):return F(81,100)
    if z<=F(3,4):return F(85,100)
    return F(9,10)
@lru_cache(None)
def occ(r,u,j):
    z=r*j/u
    return u*sum((-1)**(h+1)*z**h/factorial(h) for h in range(1,12))
@lru_cache(None)
def sqrt_upper(x):
    M=10**8
    s=isqrt(x.numerator*M*M//x.denominator)
    out=F(s+1,M) if s*s*x.denominator<x.numerator*M*M else F(s,M)
    assert out*out>=x
    return out
def certify(C,p,eta,K):
    assert F(39,20)<=C<=F(27,10) and 0<p<=F(3,10) and K>=100
    assert 9*(p/4)**3 <=p*p
    assert (p/4)**3 <=p*p
    assert (2-A-2*B)*p/4<=F(39,20)*C0
    beta=5*F(1,2)**min(100,2*p*p*K//9)+40*F(1,2)**min(100,p*K//4)+156*F(1,2)**min(100,39*K//4000)
    assert eta*(1-beta)/10-4*beta>0
    Umax=F(3,2)+F(3,2)/(C-F(3,2))
    stack=[(C,Umax,F(0),F(1,2),0)]
    passed=split=maxdepth=0
    while stack:
        ulo,uhi,xlo,xhi,depth=stack.pop()
        x=xhi;y=1-xlo
        d=min(2*x,occ(2,uhi,x),(occ(3,uhi,x)+occ(1,uhi,x))/2,(A+2*B)*x+C0*uhi)+p*sqrt_upper(x)+(6+21*x*x)/K
        e=occ(1,cap(y)*uhi,y)+p*sqrt_upper(y)/3+(2+7*y*y)/K
        m=min(occ(3,uhi,y)+p*sqrt_upper(y)+(6+21*y*y)/K,e+d,F(3,2))
        if m<C and m<ulo and m*d<=(1-eta)*(C-m)*(ulo-m):
            passed+=1;maxdepth=max(maxdepth,depth);continue
        assert depth<40,(C,p,eta,K,ulo,uhi,xlo,xhi)
        split+=1
        if uhi-ulo>4*(xhi-xlo):
            mid=(ulo+uhi)/2;stack.extend([(ulo,mid,xlo,xhi,depth+1),(mid,uhi,xlo,xhi,depth+1)])
        else:
            mid=(xlo+xhi)/2;stack.extend([(ulo,uhi,xlo,mid,depth+1),(ulo,uhi,mid,xhi,depth+1)])
    assert passed==split+1
    print('PASS C',C,'p',p,'eta',eta,'K',K,'leaves',passed,'depth',maxdepth)

for C,p,eta,K in [(F(397,200),F(1,15000),F(1,10000),10**11),(F(199,100),F(1,500),F(1,1000),30000000),(F(2),F(1,180),F(1,200),3000000),(F(203,100),F(1,60),F(1,200),300000),(F(21,10),F(1,25),F(1,100),50000),(F(22,10),F(7,100),F(1,100),15000),(F(23,10),F(1,10),F(1,50),7000),(F(24,10),F(13,100),F(1,50),4500),(F(25,10),F(4,25),F(1,50),3000),(F(26,10),F(19,100),F(1,50),2300),(F(27,10),F(9,40),F(1,25),2000)]:
    certify(C,p,eta,K)
