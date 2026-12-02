from fractions import Fraction as F
from math import factorial
from functools import lru_cache

A=F(1209,2000); B=F(921,4000); C0=F(73,800)

def log_upper(x):
    z=(1-x)/(1+x)
    return -2*sum(z**(2*r+1)/(2*r+1) for r in range(10))

assert 1-A+A*log_upper(A)<C0
assert F(1,2)-B+B*log_upper(2*B)<C0

@lru_cache(None)
def occ(r,u,j):
    z=r*j/u
    return u*sum((-1)**(h+1)*z**h/factorial(h) for h in range(1,12))

def certify(C,eps,eta,K):
    assert eps**2*K/18>=50 and eps*K/3>=40 and eps*K/2>=6
    beta=20*F(1,2)**40+3*F(1,2)**38
    assert beta<F(1,10**8)
    assert eta*(1-2*beta)/9-5*beta>0
    Umax=F(3,2)+F(3,2)/(C-F(3,2))
    stack=[(C,Umax,F(0),F(1,2),0)]
    passed=split=maxdepth=0
    while stack:
        ulo,uhi,xlo,xhi,depth=stack.pop()
        d=min(2*xhi,occ(2,uhi,xhi),(occ(3,uhi,xhi)+occ(1,uhi,xhi))/2,(A+2*B)*xhi+C0*uhi)+eps
        m=min(occ(3,uhi,1-xlo)+eps,occ(1,uhi,1-xlo)+eps+d,F(3,2))
        if m<C and m<ulo and m*d<=(1-eta)*(C-m)*(ulo-m):
            passed+=1
            maxdepth=max(maxdepth,depth)
            continue
        assert depth<40,(C,eps,eta,ulo,uhi,xlo,xhi)
        split+=1
        if uhi-ulo>4*(xhi-xlo):
            mid=(ulo+uhi)/2
            stack.extend([(ulo,mid,xlo,xhi,depth+1),(mid,uhi,xlo,xhi,depth+1)])
        else:
            mid=(xlo+xhi)/2
            stack.extend([(ulo,uhi,xlo,mid,depth+1),(ulo,uhi,mid,xhi,depth+1)])
    assert passed==split+1
    print('C',C,'eps',eps,'eta',eta,'K',K,'exact covering leaves',passed,'splits',split,'max depth',maxdepth)

certify(F(2),F(1,10000),F(1,2000),10**11)
certify(F(203,100),F(1,250),F(1,100),10**8)
certify(F(21,10),F(1,100),F(1,20),10**7)
