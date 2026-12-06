from math import comb,lcm,gcd
from fractions import Fraction as F
from functools import lru_cache
import mpmath as mp
mp.mp.dps=50

@lru_cache(maxsize=256)
def weights(k):
    L=lcm(*range(1,k+3))
    return [L+k*k*(L//m)+2*k*(k+1)*(L//(m+1))-(3*k*k+6*k+2)*(L//(m+2)) for m in range(2,k+1)]

def signed_numerator(n,k):
    D=n-2*k
    c=comb(n-k,k)
    t=0; ws=weights(k)
    for m in range(k):
        c,rem=divmod(c*(k-m)**2,(m+1)*(D+m+1))
        assert rem==0
        j=m+1
        if j>=2: t+=(-1 if j&1 else 1)*c*ws[j-2]
    return t

low=0; no_negative=0; first={}
for n in range(4,221):
    for k in range(2,n//2+1):
        s=signed_numerator(n,k)
        if 8*k*(n-k)<=n*n:
            assert s>0; low+=1
        if s<0 and n not in first: first[n]=k
    if n not in first: no_negative+=1
print('exact positive low-density pairs:',low,'n<=220')
print('exact first negative examples:',[(n,first.get(n)) for n in (20,40,60,100,150,200,220)])
print('n with no negative in lower half in tested range:',no_negative)

def entropy(a):
    return (1-a)*mp.log(1-a)-a*mp.log(a)-(1-2*a)*mp.log(1-2*a)
ac=mp.findroot(lambda x:entropy(x)-mp.log(2)/2,(mp.mpf(5)/12,mp.mpf(3)/7))
sigma=mp.log(ac*(1-ac)/(1-2*ac)**2)
for n in (500,1000,2000,4000,8000):
    K=ac*n+3/sigma*mp.log(n)
    c=int(mp.floor(K))
    lo=max(2,c-6);hi=min(n//2,c+24)
    neg=[k for k in range(lo,hi+1) if signed_numerator(n,k)<0]
    print('window',n,'K0',mp.nstr(K,10),'first negative tested',neg[0] if neg else None,'block',lo,hi)

def phase(p,q):
    d=q*q-8*p*(q-p)
    def mul(a,b): return (a[0]*b[0]+d*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
    def powi(a,e):
        r=(1,0)
        while e:
            if e&1:r=mul(r,a)
            a=mul(a,a);e//=2
        return r
    a,b=mul(powi((3*q-4*p,1),q-p),powi((q-4*p,-1),p))
    den=2**q*(q-p)**(q-p)*p**p
    assert a*a-d*b*b==2**q*den*den
    return F(2*a,den)
phasecount=0
for q in range(3,101):
    for p in range(1,(q+1)//2):
        if gcd(p,q)==1 and 8*p*(q-p)>q*q:
            tr=phase(p,q);assert tr.denominator!=1;phasecount+=1
print('exact primitive complex phase trace/norm pairs:',phasecount,'q<=100')
print('exceptional traces',phase(1,3),phase(1,5))
for k in range(2,21):
    H=F(0)
    for r in range(1,41):
        H+=F(1,r)
        W=lambda m: 0 if m<2 else F(m,m+2)+F(k*(k-m)*(4*m+2),m*(m+1)*(m+2))
        exact=sum((-1)**m*comb(r,m)*W(m) for m in range(r+1))
        G=r-2*H+F(6*r,(r+1)*(r+2));B=-(r-1)*(1-F(2,(r+1)*(r+2)));D=F(r,3)-F(2,(r+1)*(r+2))
        assert exact==F(k*(k-2),2)*(G-B)+k*G+D
        assert (exact>0)==(r>=2)
print('exact Bernstein finite differences:',19*40)
