from fractions import Fraction as F
from math import factorial, prod
from collections import defaultdict
N=10
def mono(*ids):
    p=[0]*N
    for i in ids:p[i]+=1
    return tuple(p)
def add(*ps):
    out=defaultdict(F)
    for p in ps:
        for k,v in p.items():out[k]+=v
    return dict(out)
def mul(p,q):
    out=defaultdict(F)
    for k,v in p.items():
        for l,w in q.items():out[tuple(a+b for a,b in zip(k,l))]+=v*w
    return dict(out)
def scale(k,p):return {m:k*v for m,v in p.items()}
def square(p):return mul(p,p)
def pair(p,q):return sum(v*q.get(k,0)*prod(factorial(i) for i in k)/48 for k,v in p.items())
c=F(88277,100000);a=F(86838,100000);C=F(3587985,100000);end=F(3,1000);be=F(13145,100000);H=1+c/(C*a);b0=be-H*end;eps=F(1,10**7);eta=F(1,10**5)
E=[{mono(i,i):F(1)} for i in range(N)];z,*_=E;s=add(*E[1:9]);u=E[9];p2=add(*(square(p) for p in E[1:9]));R=add(*E)
def polys(t):
    d=t[-1];b=b0+H*d
    f=add(mul(z,add(scale(2,p2),scale(-1,square(s)),scale(-2*c,mul(u,s)),scale(c*c,square(u)))),scale(C,mul(u,square(add(z,scale(-a,s),scale(-b,u))))))
    q=add(scale(sum(x*x for x in t),square(z)),*(scale(6*x,mul(z,E[i])) for i,x in enumerate(t,1)),*(square(v) for v in E[1:]))
    return f,q
for d in [F(0),F(1,1000),end]:
    b=b0+H*d;f,q=polys([F(1)]*8+[d])
    actual=[pair(f,mul(q,v)) for v in E]
    expected=[8+c*c+C*(6*d-2*b)]+[-8-2*d*(c+C*a)+2*C*a*b]*8+[-16*c+6*d*c*c+C*(8*(a-1)**2+d*d+15*b*b-12*d*b)]
    assert actual==expected,(actual,expected)
    print('delta=',d,'uniform diagonal=',[float(actual[i]) for i in [0,1,9]])
    t=[1+(-1)**i*eta for i in range(8)]+[d];f,q=polys(t)
    delta=[pair(f,mul(q,v))-x for v,x in zip(E,actual)]
    assert delta[0]==0
    assert all(delta[i]==6*(t[i-1]-1)-2*sum(t[j-1]-1 for j in range(1,9) if i!=j) for i in range(1,9))
    assert delta[9]==sum(C*(x-1)**2+2*(C*(1-a)-c)*(x-1) for x in t[:8])
    rad=mul(square(R),R);W=sum(x*x for x in t)
    rv=[pair(rad,mul(q,v)) for v in E]
    assert rv[0]==15*W+18*sum(t)+27
    assert all(rv[i]==3*W+18*t[i-1]+6*(sum(t)-t[i-1])+39 for i in range(1,10))
    f=add(f,scale(eps,rad))
    for i,x in enumerate(t,1):
        symbol={mono(0,0,0,i):x,mono(0,i,i,i):F(1)}
        v=pair(f,mul(symbol,{mono(0,i):F(1)}))
        assert v==(1+3*eps*(x+1) if i<9 else x*C+c*c-2*C*b+3*eps*(x+1))
print('Exact factorial-pairing identities passed.')
