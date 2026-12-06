from math import comb
from fractions import Fraction as F
import mpmath as mp
mp.mp.dps = 65

def exact(n,k):
    cs=[comb(k,m)*comb(n-k,k-m) for m in range(k+1)]
    for m in range(k):
        assert cs[m+1]*(m+1)*(n-2*k+m+1)==cs[m]*(k-m)**2
    def w(m):
        return F(m,m+2)+F(k*(k-m)*(4*m+2),m*(m+1)*(m+2))
    def wf(m):
        return 1+k*k*F(1,m)+2*k*(k+1)*F(1,m+1)-(3*k*k+6*k+2)*F(1,m+2)
    assert w(1)==F(k*k-k)+F(1,3)
    assert all(w(m)==wf(m) for m in range(1,k+1))
    s=sum(((-1)**m*cs[m]*w(m) for m in range(2,k+1)),F(0))
    return s, cs[0],cs[1]

def entropy(a):
    u=1-a; d=1-2*a
    return u*mp.log(u)-a*mp.log(a)-d*mp.log(d)
ac=mp.findroot(lambda a:entropy(a)-mp.log(2)/2,(mp.mpf(5)/12,mp.mpf(3)/7))
sigma=mp.log(ac*(1-ac)/(1-2*ac)**2)
print('a_c=',mp.nstr(ac,20),'3/sigma=',mp.nstr(3/sigma,20))
for n in range(4,51):
    for k in range(2,n//2+1): exact(n,k)
print('exact coefficient and weight identities: passed all 4<=n<=50, 2<=k<=n/2')
def evalcase(n,k):
    s,c0,c1=exact(n,k); val=mp.mpf(s.numerator)/s.denominator
    a=mp.mpf(k)/n; u=1-a; M=mp.power(2,mp.mpf(n)/2)/mp.sqrt(n)
    atom=(mp.mpf(k*k-k)+mp.mpf(1)/3)*c1-k*k*c0*(mp.log(mp.mpf(c1)/c0)+mp.euler+mp.mpf('0.5'))
    saddle=mp.mpf(0)
    if a>mp.mpf('0.25'):
        z=(1-2*a+mp.j*mp.sqrt(8*a-8*a*a-1))/(2*u)
        B=u*z/(1+z)**2-a*z/(1-z)**2
        P=(1+z)**(n-k)*(1-z)**k*z**(-k)
        assert abs(abs(P)/mp.power(2,mp.mpf(n)/2)-1)<mp.mpf('1e-55')
        saddle=2*mp.re((2/z-1)**2*P/mp.sqrt(2*mp.pi*n*B))
    err=abs(val-atom-saddle)/(n*n*c0+(M if a>mp.mpf('0.25') else 0))
    return err, val/M, atom/M, saddle/M
for label, ratio in [('atom real',F(1,10)),('atom complex',F(1,3)),('saddle',F(3,7)),('center',F(1,2))]:
    for n in [140,560,2240]:
        k=n*ratio.numerator//ratio.denominator
        e,v,A,S=evalcase(n,k)
        print(label,n,k,'normalized error',mp.nstr(e,8))
for n in [140,560,2240,4480]:
    k=int(mp.nint(ac*n+3/sigma*mp.log(n)))
    e,v,A,S=evalcase(n,k)
    print('crossover',n,k,'error',mp.nstr(e,8),'exact/atom/saddle',*[mp.nstr(x,8) for x in (v,A,S)])
for n in [140,560,2240]:
    k=n//2-1
    e,*_=evalcase(n,k)
    print('near-center',n,k,'normalized error',mp.nstr(e,8))
