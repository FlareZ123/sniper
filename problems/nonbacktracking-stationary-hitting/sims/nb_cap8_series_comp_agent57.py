"""Exact arithmetic for D8 direct series compensation and two-port lemma."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from nb_cap8_highcut_mixed_agent57 import G, CONST, R, C, TAU, ell
from nb_cap8_highcut_metric_agent57 import S as S0
D0=F(41,108)
EPS=F(1,100)
B0=1-TAU
c=3-3*R
ds=(4,6,8)
rho=lambda d:F(d+4,7*d-8)
beta=lambda d:1-F(2,d)
def reserve(l,w,d):
    return B0*(1-w)-(1-w)**2/l+(l-1)*beta(d)*w
def margin(L,degrees,rs):
    T=L+sum(rs)
    return sum(reserve(T-r,r/T,d)-D0+EPS for d,r in zip(degrees,rs))-(len(rs)-1)*(c-1/T)
def main():
    assert (2+F(1,4))*(2-F(3,4))/2+F(5,32)-2*B0>0
    assert 2-F(1,4)-B0>0
    assert F(10,7)>1
    assert all(F(1,4)<=rho(d)<=F(2,5) and beta(d)*rho(d)>=F(3,16) for d in ds)
    m=[]
    for pair in combinations_with_replacement(ds,2):
        x=margin(F(2),pair,[rho(d) for d in pair])
        assert x>0
        m.append((x,pair))
        print("class pair",pair,"margin",x)
    assert min(m)==(F(1,50)-F(1011647,63143280),(8,8))
    a=B0-c+F(3,16)-D0+EPS
    assert a>0
    lower=lambda k:(k-1)*(B0-c+F(3,16))-k*(D0-EPS)+F(5,7)*(B0-F(4,5*k))
    assert lower(3)>0
    print("class size >=3: lower at 3",lower(3),"positive linear slope",a)
    for d in ds:
        r=rho(d)
        assert r<2
        assert min(reserve(F(2),r/(2+r),d),beta(d))>=D0
    theta=F(3,200)
    phi=lambda d,x:((d-x)/(d-1))**(d-1)
    for d in ds:
        x=d*(C if d==8 else ell(d,8))
        assert x<=d-1
        secant=(F(2,d)-F(1,5))*(phi(d,x)-phi(d,x+1))
        assert secant>=theta
        print("leaf secant",d,secant)
    g={d:G[d]+theta*(1-C*F(d,2)-(d*(ell(d,8)-C) if d<8 else 0)) for d in ds}
    co=CONST-theta
    ss=S0-theta*(F(1,2)-C)
    assert g=={4:F(49233579296821,236654699112000),6:F(12234807245507871726814780642046299,137325081696208499946722360400000000),8:F(865038232474940705955413,399180499552532224800000000)}
    assert co==-F(1442854327,1824139200)
    assert ss==F(191942582106287377813967,1035767116416614400000000)
    assert min(g.values())==g[8]>0 and ss>EPS
    assert 285*g[8]+co+ss-EPS>0
    assert 284*g[8]+co+ss-EPS<=0
    print("affine threshold 285",285*g[8]+co+ss-EPS)
    from collections import defaultdict
    class P:
        def __init__(self,x):
            self.c=x if isinstance(x,dict) else {(0,0):F(x)}
        def __add__(self,x):
            if not isinstance(x,P):x=P(x)
            c=defaultdict(F,self.c)
            for k,v in x.c.items():c[k]+=v
            return P({k:v for k,v in c.items() if v})
        __radd__=__add__
        def __neg__(self):return P({k:-v for k,v in self.c.items()})
        def __sub__(self,x):return self+-x
        def __rsub__(self,x):return -self+x
        def __mul__(self,x):
            if not isinstance(x,P):x=P(x)
            c=defaultdict(F)
            for (i,j),v in self.c.items():
                for (k,l),w in x.c.items():c[i+k,j+l]+=v*w
            return P({k:v for k,v in c.items() if v})
        __rmul__=__mul__
        def __pow__(self,n):
            p=P(1)
            for _ in range(n):p=p*self
            return p
    r,s=P({(1,0):F(1)}),P({(0,1):F(1)})
    a,b,t=r+2,s+2,r+s+2
    def numer(x,y):
        return (1+x)**2+(1+y)**2+x*x+y*y+F(2,3)*(x**3+y**3)-(x+x*x+y+y*y)*(2+x+y)
    num=3*(numer(r,0)*b*b*t*t+numer(0,s)*a*a*t*t-numer(r,s)*a*a*b*b)-a*a*b*b*t*t
    expected=2*(r**4+2*r**3*s+8*r**3+r*r*s*s+12*r*r*s+24*r*r+2*r*s**3+12*r*s*s+32*r*s+32*r+s**4+8*s**3+24*s*s+32*s+16)
    assert num.c==expected.c and all(v>0 for v in num.c.values())
    print("two-port polynomial: all",len(num.c),"coefficients positive")
    print("PASS: direct class compensation, oriented affine tail and sharp 1/3 gluing")
if __name__=="__main__":main()
