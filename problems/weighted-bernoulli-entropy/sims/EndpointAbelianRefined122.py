#!/usr/bin/env python3
"""Exact scalar certificate for refined uniform abelian endpoint bound.
All interval endpoints are integers divided by 2**80. No floats.
"""
from fractions import Fraction
S=1<<80
class I:
    __slots__=('l','u')
    def __init__(self,l,u=None):self.l=l;self.u=l if u is None else u;assert self.l<=self.u
    def __add__(a,b):
        if not isinstance(b,I):b=I(b*S)
        return I(a.l+b.l,a.u+b.u)
    __radd__=__add__
    def __neg__(a):return I(-a.u,-a.l)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+(-b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):return I(a.l*b,a.u*b) if b>=0 else I(a.u*b,a.l*b)
        v=(a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u)
        return I(min(v)//S,-((-max(v))//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):
            assert b>0
            return I(a.l//b,-((-a.u)//b))
        assert b.l>0
        v=(a.l*S//b.l,a.l*S//b.u,a.u*S//b.l,a.u*S//b.u)
        w=(-((-a.l*S)//b.l),-((-a.l*S)//b.u),-((-a.u*S)//b.l),-((-a.u*S)//b.u))
        return I(min(v),max(w))
    def sq(a):
        return I((0 if a.l<=0<=a.u else min(a.l*a.l,a.u*a.u))//S,-((-max(a.l*a.l,a.u*a.u))//S))
    def __repr__(a):return str((a.l,a.u))
one=I(S)
def rat(a,b):return I(a*S//b,-((-a*S)//b))
def check(x,w,c):
    a=1-w;b=1-2*w;d=1-3*w;e=1-4*w;q=1-w*x
    xx=x.sq();xxx=x*xx;qq=q.sq();qqq=q*qq
    U=1-b*x+b*d*xx/2;L=U-b*d*e*xxx/6
    M=1-a*x+a*b*xx/2-a*b*d*xxx/6
    # Fisher baseline r1=1,r2=1-c,r3=c,r4=1-c.
    v2=(1-c)*a*x/(2*q);v3=c*a*b*xx/(6*qq);v4=(1-c)*a*b*d*xxx/(24*qqq)
    T=1+v2+v3+v4;V=1-x+(2-x)*v2+(3-x)*v3+(4-x)*v4
    den=qq*T*(1-x*M*T)
    if den.l<=0 or M.l<=0:return False
    F=M*V.sq()/den
    # Upper bound on grouped-count cross entropy and singleton comparison.
    base=rat(7,10)+rat(3,10)*w-a*d*x*L/4
    y=v2+a*b*xx/(6*qq*(1-x/(4*q)))
    y=I(max(0,y.l),y.u)
    # Polynomial P3(y) is increasing on y>=0, evaluate at upper endpoint.
    y=I(y.u);P=y-y.sq()/2+y*y.sq()/3
    E1=x*U*(1+b*(1-x)/q)*P
    # Retain collision savings from zero class and all removable-zero-pair vectors.
    z=c*a*xx/(2*qq);z=I(max(0,z.l),min(S,z.u))
    z=I(z.l);P0=z-z.sq()/2
    E0=x*a*L*P0
    E2=rat(15,8)*x*c*L*(w+b*(1-x)/q)
    J=x*base+E1-E0-E2
    return (F-J).l>rat(1,50).u

def main():
    # log(387/59)>15/8 via upper Taylor bound for exp(15/8).
    y=Fraction(15,8);term=sm=Fraction(1)
    for k in range(1,25):term*=y/k;sm+=term
    tail=term*y/25/(1-y/26)
    assert sm+tail<Fraction(387,59)
    root=(I(0,rat(293,500).u),I(0,S//2),I(0,S));stack=[(root,0)]
    nodes=leaves=depth=0
    while stack:
        B,d=stack.pop();nodes+=1;depth=max(depth,d)
        if check(*B):leaves+=1;continue
        assert d<100 and nodes<10000000,(nodes,d,B)
        # Split weighted widths to balance x, w, c sensitivities.
        j=max(range(3),key=lambda j:(B[j].u-B[j].l)*(4,2,1)[j]);a=B[j];m=(a.l+a.u)//2
        assert a.l<m<a.u
        for b in (I(a.l,m),I(m,a.u)):
            C=list(B);C[j]=b;stack.append((tuple(C),d+1))
    assert nodes==2*leaves-1
    print('PASS',nodes,leaves,depth)
if __name__=='__main__':main()
