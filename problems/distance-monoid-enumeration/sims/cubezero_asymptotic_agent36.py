"""Numerical check of sharp cube-zero asymptotic (mpmath, 60 digits)."""
import mpmath as mp
mp.mp.dps = 60
log=mp.log
B=lambda x: ((1+x)**2*log(1+x)-(2*x)**2*log(2*x)+2*x*x*log(x)+(1-x)**2*log(1-x))/4
Bp=lambda x: ((1+x)*log(1+x)-(1-x)*log(1-x))/2-x*log(x)-2*x*log(2)
x=mp.findroot(Bp,(mp.mpf('.5'),mp.mpf('.75')))
lam=-log(mp.sqrt(1-x*x)/(4*x))
L=x*log(2)/2
Lp=(-lam+log(2))/2
delta=Lp/lam
C=mp.power(2,-mp.mpf(1)/4)*mp.exp(mp.diff(mp.zeta,-1)/2+Lp**2/(2*lam))*mp.power(x*(1-x*x)/2,-mp.mpf(1)/24)
def logP(g,p):
    if g==0 or p==0:return mp.mpf(0)
    H=lambda t:log(mp.barnesg(t+1))
    M=H(2*g+p)+H(p)+2*H(g)-2*H(g+p)-H(2*g)
    D=mp.loggamma(g+(mp.mpf(p)+1)/2)+mp.loggamma(mp.mpf(1)/2)-mp.loggamma((mp.mpf(p)+1)/2)-mp.loggamma(g+mp.mpf(1)/2)
    return (M+D)/2
def theta(y):
    y-=mp.floor(y)
    return mp.fsum(mp.exp(-lam*(j-y)**2/2) for j in range(-30,31))
def S(c):
    return mp.fsum(mp.exp(logP(g,c-g)) for g in range(c+1)) if c>=0 else mp.mpf(0)
print('x*',mp.nstr(x,22),'B*',mp.nstr(B(x),22),'lambda',mp.nstr(lam,22))
print('L*',mp.nstr(L,22),'delta',mp.nstr(delta,22),'C',mp.nstr(C,22))
for c in (5,10,20,40,80,160):
    b=S(c)-S(c-1)
    pred=C*mp.power(c,-mp.mpf(1)/24)*mp.exp(c*c*B(x)+c*L)*theta(c*x+delta)
    print(c,mp.nstr(b/pred,14),mp.nstr(c*(b/pred-1),12))
