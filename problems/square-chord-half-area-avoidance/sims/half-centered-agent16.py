#!/usr/bin/env python3
"""Exact interval checks for the centered theorem and local unrestricted graph."""
from pathlib import Path
from runpy import run_path
ns=run_path(str(Path(__file__).with_name("half-symmetric-agent16.py")))
for name in ("I","Q","log","exp","tau_bracket","constants","area_probability"):
    globals()[name]=ns[name]

def atan_point(x):
    x=I(x);assert 0<=x.lo()<=x.hi()<=Q(1,4)
    x2=x*x;v=x;acc=I(0)
    for j in range(50):
        acc+=v/(2*j+1);v=-v*x2
    err=Q(1,4)**101/101
    return acc+I(-err,err)
def atan(x):
    x=I(x);a=atan_point(x.lo());b=atan_point(x.hi());return I.raw(a.l,b.u)
pi=16*atan(I(Q(1,5)))-4*atan(I(Q(1,239)))
assert pi.lo()>Q('3.14159265358979') and pi.hi()<Q('3.14159265358980')
klo=I('4.4880048');khi=I('4.4880049');tlo=tau_bracket(klo);thi=tau_bracket(khi)
k=I(klo.lo(),khi.hi());t=I(tlo.lo(),thi.hi());v,lt,C,c=constants(k,t)
assert area_probability(klo,tlo)[0].lo()>Q(1,2)
assert area_probability(khi,thi)[0].hi()<Q(1,2)

# Candidate mean: composite trapezoid, |(H/(1+s^2)^1.5)''| <23.
N=1000
m=I('0.5')+v;n=I('0.5')-v
mean_int=I(0)
for j in range(N+1):
    s=I(Q(j,N))
    H1=c+s*s/(2*k)
    if s.hi()<=t.lo():H=H1
    else:
        ls=log(s);H2=(1+s)/2-C*(exp(m*ls)+exp(n*ls))/2
        if s.lo()>=t.hi():H=H2
        else:H=I.raw(min(H1.l,H2.l),max(H1.u,H2.u))
    z=H/((1+s*s)*(1+s*s).sqrt())
    mean_int+=z/(2*N if j==0 or j==N else N)
err=Q(23,12*N*N)
mean=4/pi*(mean_int+I(-err,err));D0=pi*mean**2-Q(1,2)
assert D0.hi()<Q('0.00155'),D0

Dmax=(2+I(2).sqrt())**2/(4*pi)-Q(1,2)
assert Dmax.hi()<Q('0.428')
a=I('0.428').sqrt();b=I('0.00155').sqrt()
q=(a+b)/(pi.sqrt()*((I('0.5')+a*a).sqrt()+(I('0.5')+b*b).sqrt()))
assert q.hi()<Q('0.2342'),q

I0=8*(1/t-t)
assert I0.hi()<Q('39.51')
beta0=(1/pi-Q(1,8))*I0-(1/t+t-2-2*log(t))
assert beta0.hi()<Q('1.04'),beta0
assert ((2/pi)*I0*(Q(1,2)-pi/8)).hi()<Q('4.56')
assert (I0/(4*pi)).hi()<Q('4.56')
assert ((2/pi)*I0*(pi/8-Q(1,3))).hi()<Q('1.5')

phi=2*atan(t);cotphi=(1-t*t)/(2*t)
cs=(1-6*t*t+t**4)/(1+t*t)**2
sn=4*t*(1-t*t)/(1+t*t)**2
cos=[I(1)];sin=[I(0)]
for j in range(1,14):
    cos.append(cos[-1]*cs-sin[-1]*sn)
    sin.append(sin[-1]*cs+cos[-2]*sn)
coeff={0:I0}
for j in range(1,14):
    coeff[4*j]=16*(cotphi*cos[j]-2*j*(pi/2-phi)+sin[j]+2*j*sum(sin[i]/i for i in range(1,j)))
D=lambda n: pi/2*(n*n-1)
Wt=(1+t*t)**2/(t*t)
assert (8*(2*Wt-4)).hi()<430
assert Q(430)*54**2/(54**2-4)<432
assert (I(432**2)*4/(3*pi*pi)/(1-Q(1,54**2))).hi()<26000
tail=Q(26000)*(Q(1,54**4)+Q(1,12*54**3))
for sign in [1,-1]:
    diag=(I0+sign*coeff[4])/(2*D(2))
    cross=sum(((coeff[n-2]+sign*coeff[n+2])/2)**2/(D(2)*D(n)) for n in range(6,51,4))
    assert diag.hi()<Q('4.36'),diag
    assert cross.hi()+tail<Q('0.54'),(cross,tail)
    assert (Q('4.56')-Q('4.36'))*(Q('4.56')-Q('1.5'))>Q('0.54')
    print('block',sign,'diag upper',diag.hi(),'cross squared upper',cross.hi()+tail)
q=Q('0.2342');b0=Q('1.04');b1=Q('4.56');w=Q('39.51')
margin=2*klo.lo()-b1-(2*pi.hi()*khi.hi()+w)*q*q-w*b0*q*q/(b1-b0)
assert margin>Q('0.06'),margin
print('PASS: Steiner-centered global Fourier-energy certificate')
print('mean interval',mean,'D0 upper',D0.hi())
print('beta0 upper',beta0.hi(),'margin',margin)

gamma=(1/t-1)/(I('0.5')+t/k)
a0=k/(2*t)-1-gamma
p=k/t
J=t/(k*v*v*C*C)
q2=k/J
B=I(2).sqrt()/C
M=p+q2/(t*t)-a0
ax=2*(p-p*p/M)
di=2*(q2*B*B-(q2*B/t)**2/M)
cross=p*q2*B/(t*M)
assert M.lo()>0 and ax.lo()>0 and di.lo()>0
assert (ax*di-2*cross*cross).lo()>26
print('PASS: unrestricted local kink graph Schur complement margin >26')
