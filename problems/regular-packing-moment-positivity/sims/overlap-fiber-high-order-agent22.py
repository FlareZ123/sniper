"""Exact higher-order endpoint cancellation certificate, l=9..58.
Python standard library only. Canonical recurrence and signed inverse from
Agent 1 (overlap_fiber_positive_agent1.py); independent Newton/tail test.
Run: python overlap-fiber-high-order-agent22.py [low] [high]
"""
from fractions import Fraction as F
from functools import lru_cache as cache
from math import factorial as fac, comb
import sys
h=4;c=3
@cache(None)
def rising(a,n):
    z=F(1)
    for i in range(n): z*=a+i
    return z
def aa(j): return 1+F(j+1,h)
@cache(None)
def Q(j,q,m):
    if q==0:return F(1)
    if m==0 or q>c*m:return F(0)
    return m*sum(comb(c,r)*rising(aa(j)+m+j+q-r-1,r)*Q(j,q-r,m-1) for r in range(min(c,q)+1))/(m-F(q,h))
@cache(None)
def coef(j,q):
    vals=[Q(j,q,m) for m in range(2*q+1)];out=[]
    for s in range(2*q+1):
        out.append((-1)**s*vals[0]/fac(s));vals=[b-a for a,b in zip(vals,vals[1:])]
    return out
@cache(None)
def pv(j,q,n):
    a=aa(j); b=F(1); db=F(0); p=F(0); dp=F(0)
    for i,v in enumerate(coef(j,q)):
        p+=v*b;dp+=v*db;db=db*(n+a+i)+b;b*=n+a+i
    return p,dp
@cache(None)
def diag(l):
    return F(1) if l==0 else -sum(diag(j)*pv(j,l-j,0)[0] for j in range(l))
@cache(None)
def psi(a):
    b=F(a%1 or 1)
    u=F(0)
    v,w={F(1):(F(0),F(0)),F(1,2):(F(0),F(-2)),F(1,4):(F(-1,2),F(-3)),F(3,4):(F(1,2),F(-3))}[b]
    while b<a:u+=1/b;b+=1
    return u,v,w
@cache(None)
def polycoef(l,s):
    n=l-s; fs=F(0); u=v=w=F(0)
    for j in range(l+1):
        p,dp=pv(j,l-j,n); coeff=diag(j)*rising(aa(j),n); uu,vv,ww=psi(aa(j)+n)
        fs+=coeff*p;u+=coeff*(dp+p*uu);v+=coeff*p*vv;w+=coeff*p*ww
    assert fs==0
    den=fac(s-1)*fac(s-2)*fac(l-s)*fac(l-s+1)*rising(aa(l),l-s)
    return tuple(-z/den for z in (u,v,w))
@cache(None)
def groupQ(l,r,m):
    return sum(diag(j)*rising(-m,(j-r)//h)/rising(aa(r),(j-r)//h)*Q(j,l-j,m-(j-r)//h) for j in range(r,l+1,h) if m>=(j-r)//h)
def crat(l,r,m):
    delta=F(l-r,h)
    if delta<=0:return F(0)
    E=aa(r)+m
    return rising(1-delta,m)*groupQ(l,r,m)/(fac(m)*rising(E,l)*rising(E-1,l))
def scaleI(I,q):return (I[0]*q,I[1]*q) if q>=0 else (I[1]*q,I[0]*q)
def sumI(values):
    x=y=F(0)
    for a,b in values:x+=a;y+=b
    return x,y
def mulI(I,J):
    p=[a*b for a in I for b in J];return min(p),max(p)
def invI(I):
    assert I[0]>0;return 1/I[1],1/I[0]
def arctanI(q,N=240):
    assert N%2==0
    s=sum(F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(N));return s,s+F(1,(2*N+1)*q**(2*N+1))
def roundI(I,bits=280):
    z=2**bits; a,b=I
    return F((a*z).__floor__(),z),F((b*z).__ceil__(),z)
PI=roundI(sumI([scaleI(arctanI(5),16),scaleI(arctanI(239),-4)]))
lg=sum(F(2,(2*k+1)*3**(2*k+1)) for k in range(240))
LOG2=roundI((lg,lg+F(2,481*3**481)*F(9,8)))
def linI(t):
    a,b,c=t;return sumI([(a,a),scaleI(PI,b),scaleI(LOG2,c)])
@cache(None)
def gammaI(a):
    # Integral cutoff x=4, t=x^4=256, tail <= exp(-256).
    # Taylor remainder bound pointwise by t^N/N!, with even N.
    a=F(a)
    if a>1:return scaleI(gammaI(a-1),a-1)
    if a==1:return F(1),F(1)
    assert a in (F(1,4),F(1,2),F(3,4))
    r=int(4*a);N=1000
    s=4*sum(F((-1)**k*4**(r+4*k),fac(k)*(r+4*k)) for k in range(N))
    e=F(4*4**(r+4*N),fac(N)*(r+4*N))
    tail=1/sum(F(256**k,fac(k)) for k in range(700))
    return roundI((s,s+e+tail))
@cache(None)
def constI(l,r):
    return mulI(gammaI(aa(l)),invI(mulI(gammaI(aa(r)),gammaI(F(l-r,h)))))
def weightI(l,d,r,m):
    q=(-1)**d*crat(l,r,m)*rising(aa(r)+m,d-1)
    return scaleI(constI(l,r),q) if q else (F(0),F(0))
def diffs(v):
    z=[]
    while v:
        z.append(v[0]);v=[b-a for a,b in zip(v,v[1:])]
    return z
def newton_cert(fun,M,D):
    return all(x>=0 for x in diffs([fun(m) for m in range(M,M+D+1)]))
def ratio_num(l,d,r,m):
    E=aa(r)+m
    return (m+1-F(l-r,h))*groupQ(l,r,m+1)*(E-1)*(E+d-1)
def ratio_den(l,d,r,m):
    E=aa(r)+m
    return (m+1)*groupQ(l,r,m)*(E+l)*(E+l-1)
def rdiff(l,d,r,star,m):
    return ratio_num(l,d,star,m+1)*ratio_den(l,d,r,m)-ratio_num(l,d,r,m)*ratio_den(l,d,star,m+1)
# First admissible M values from exploratory search; proof is entirely exact.
Mvals=[5,4,5,5,7,6,7,7,10,9,9,9,13,11,11,11,15,13,13,13,18,16,15,15,21,18,17,17,23,20,20,19,26,23,22,21,29,25,24,23,32,28,26,26,34,30,28,28,37,32]
def check(l,M):
    d=(l-1)//4;star=0 if l%4 else 1
    act=[r for r in range(4) if (l-r)%h]
    neg=[r for r in act if (-1)**(d+(l-r)//h)<0]
    assert star in act and star not in neg and M>d
    p=[polycoef(l,s) for s in range(2,l+1)]
    py=[tuple(sum(p[s-2][j]*comb(l-s,i) for s in range(2,l-i+1)) for j in range(3)) for i in range(l-1)]
    assert all(linI(z)[0]>0 for z in py[d:]), ('poly',l)
    for r in range(4):
        if r not in act:assert all(crat(l,r,m)==0 for m in range((l-r)//h))
    tail=scaleI(linI(py[d-1]),fac(d-1))
    assert tail[0]>0
    for m in range(M):
        for r in range(4):
            tail=sumI([tail,scaleI(weightI(l,d,r,m),-1)])
            assert tail[0]>=0, ('prefix',l,r,m)
    for r in act:
        assert groupQ(l,r,M)>0
        assert newton_cert(lambda m:groupQ(l,r,m),M,2*(l-r)), ('Q',l,r)
    assert sumI([weightI(l,d,star,M+1)]+[weightI(l,d,r,M) for r in neg])[0]>0, ('cover',l)
    for r in neg:
        assert newton_cert(lambda m:rdiff(l,d,r,star,m),M,2*(l-r)+2*(l-star)+6), ('ratio',l,r)
    print('PASS l=%d d=%d M=%d negative=%s polynomial=%d prefix=%d'%(l,d,M,neg,l-1-d,4*M),flush=True)
if __name__=='__main__':
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 9
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 58
    assert 9<=lo<=hi<=58
    for l in range(lo,hi+1):check(l,Mvals[l-9])
