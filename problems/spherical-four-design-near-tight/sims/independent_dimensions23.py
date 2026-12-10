"""Independent exact rational review of A87's corank-two dimension exclusions.
No external numerical libraries. All comparison decisions use Fraction/integer.
The determinant and Fourier arguments linking these inequalities to the
mathematical statement are proved in the companion review.
"""
from fractions import Fraction as F
from math import comb, isqrt, gcd

M=10**15

def require(p, *args):
    if not p: raise ValueError(args)

def sqrt_bounds(x):
    x=F(x); a=isqrt(x.numerator*M*M//x.denominator)
    l=F(a,M); u=l if l*l==x else F(a+1,M)
    require(l*l<=x<=u*u,'sqrt',x)
    return l,u

def up(x, m=10**12):
    return F(-((-x.numerator*m)//x.denominator),m)

def a(k):return F(comb(2*k,k),4**k)

def pars(d):
    h=d+3;b=d+2;n=d*h//2+2;eps=F(4*b,d*h)
    require(0<eps<1,'epsilon',d)
    alpha2=F(h)/(1-eps)
    return n,b,h,eps,alpha2

def coarse(eps,L):
    rho=eps/(2-eps*eps)
    require(0<rho<1,'rho',eps)
    return 2*a(L+1)*rho**(L+1)/(1-rho*rho)

def refined(eps,L):
    l,u=sqrt_bounds(1-eps*eps)
    rm=eps/(1+u);rp=eps/(1+l)
    lower=(1-rp)*sum((1 if m==0 else 2)*rm**m*sum(a(j+m)*a(j)*rm**(2*j) for j in range(17)) for m in range(L+1))
    return min(coarse(eps,L),1-lower)

def block_prod_lt(factors,limit):
    # Round upwards to a rational grid first; the resulting exact rational
    # product is compared to the integer threshold by cross-multiplication.
    num=1;den=1
    for v,m in factors:
        require(v>=0 and m>0,'factor',v,m)
        q=up(v)
        num*=q.numerator**m;den*=q.denominator**m
    return num<limit*den

# Large dimensions: uniform analytic estimate, exact endpoint check.
require(F(36)*F(9,8)**2*F(5,2)**9 < 68**3,'uniform bound')
require(68>=28 and 34*2<=68 and F(2)*a(9)<=F(3,4),'uniform premises')
print('d >= 68: analytic threshold arithmetic PASS')

# 32..67: square-polynomial determinant, block AM-GM.
for d in range(32,68):
    n,b,h,eps,alpha2=pars(d);p,q=alpha2.numerator,alpha2.denominator
    require(q>1,'nonintegral square',d)
    ends=[0]+[r for L in range(n) if (r:=(2*L+1)*(d+1))<n]+[n]
    factors=[]
    for j,(lo,hi) in enumerate(zip(ends,ends[1:])):
        gamma=F(1) if j==0 else min(F(1),coarse(eps,j-1))
        factors.append((3*p*n*gamma/(hi-lo),hi-lo))
    detmin=2**(n-1) if p%2 and q%2 else 1
    require(block_prod_lt(factors,detmin),'square determinant bound',d)
print('d=32..67: 36 independent square-polynomial determinant checks PASS')

# 10..16 and 18..31: rational-shift determinant majorization.
shifts={**{d:(5,1) for d in range(10,17)},18:(31,6),19:(21,4),20:(16,3),21:(27,5),22:(11,2),23:(95,17),24:(17,3),25:(23,4),26:(35,6),27:(71,12),28:(6,1),29:(79,13),30:(197,32),31:(399,64)}
for d,(k,q) in shifts.items():
    n,b,h,eps,alpha2=pars(d);al,au=sqrt_bounds(alpha2)
    require(gcd(k,q)==1 and (q>1 or k>au),'nonsingular shift',d,k,q)
    last=F(1);prev=0;psum=F(0);blocks=[]
    for L in range(n):
        r=(2*L+1)*(d+1)
        if r>=n: r=n;gamma=F(0)
        else:gamma=min(last,refined(eps,L))
        require(0<=gamma<=last,'tail monotone',d,L,gamma)
        endsum=n*(1-gamma)
        blocks.append((r-prev,endsum-psum))
        # Pool adjacent increasing slopes. The resulting block vector
        # is majorized by the actual sorted normalized eigenvalues.
        while len(blocks)>=2 and blocks[-2][1]*blocks[-1][0]<blocks[-1][1]*blocks[-2][0]:
            b2,s2=blocks.pop();b1,s1=blocks.pop();blocks.append((b1+b2,s1+s2))
        prev=r;psum=endsum;last=gamma
        if r==n:break
    require(sum(s for _,s in blocks)==n and sum(m for m,_ in blocks)==n,'block totals',d)
    delta=max(abs(k-q*al),abs(k-q*au))
    factors=[(delta+q*au*s/m,m) for m,s in blocks]
    detmin=2**(n-1) if k%2 and q%2 else 1
    require(block_prod_lt(factors,detmin),'shift determinant bound',d)
print('d=10..16,18..31: 21 independent rational-shift determinant checks PASS')

# Modal row-sum inequalities and regularity for d=7.
def fourier_coeff(eps,m,L=64):
    # cos^k(theta) Fourier coefficient at frequency m, times a_k eps^k.
    lo=sum(a(k)*eps**k*F(comb(k,(k-m)//2),2**k) for k in range(m,L+1,2))
    return lo,lo+eps**(L+1)/(1-eps)

for d in (7,8,9,17):
    n,b,h,eps,alpha2=pars(d)
    rl,ru=sqrt_bounds(h);al,au=sqrt_bounds(alpha2)
    c0l,c0u=fourier_coeff(eps,0);c1l,c1u=fourier_coeff(eps,1)
    f0l,f0u=sqrt_bounds(1/(1-eps));fpl,fpu=sqrt_bounds(1/(1+eps))
    ml=n*c0l/ru-au;mu=n*c0u/rl-al
    tail=(f0u-c0l-2*c1l) if d in (8,17) else ((f0u+fpu)/2-c0l)
    E=F(n*b,d)/rl*tail
    if d==7:
        require(F(7846,1000)<ml<=mu<F(7847,1000) and E<F(984,1000),'d7 bounds')
        C=F(154,1000)*(F(984,1000)-F(153,1000))
        require(F(1846,1000)*(F(1846,1000)+F(984,1000))>36*C,'low rows')
        require(F(4153,1000)*(F(4153,1000)-F(984,1000))>36*C,'high rows')
        require(2*F(2153,1000)*(F(2153,1000)-F(984,1000))>35*C,'two rows')
        require((8*n-n*(n-1))%4==0 and (8*n+2-n*(n-1))%4!=0,'row parity')
    else:
        lo,hi={8:(9,11),9:(11,13),17:(33,35)}[d]
        require(lo<ml and mu+E<hi and (lo-(n-1))%2==0 and hi==lo+2,'row exclusion',d)
    print('d=',d,'row bound PASS (mu,E decimal display)',float(ml),float(mu),float(E))

# d=6: independent continuous Bernstein verification of both sign polynomials.
# Bernstein coefficients of monomial x^i, degree elevated to 4, computed
# with exact rational endpoints, and direct subdivision if necessary.
def C(n,k):return comb(n,k) if 0<=k<=n else 0

def bern(poly,l,r):
    return tuple(sum(poly[i]*sum(C(j,k)*C(4-j,i-k)*l**(i-k)*r**k for k in range(i+1))/C(4,i) for i in range(5)) for j in range(5))

def positive(poly,l,r):
    stack=[(l,r,0)];boxes=0
    while stack:
        l,r,depth=stack.pop();boxes+=1
        p=bern(poly,l,r)
        if min(p)>=0:continue
        require(depth<30 and max(p)>0,'sign polynomial unresolved',l,r,p)
        m=(l+r)/2;stack.extend([(l,m,depth+1),(m,r,depth+1)])
    return boxes

pl=[F(x,100000) for x in (17004,174173,-67309,-59608,35481)]
pu=[F(x,100000) for x in (44029,148530,-78808,-47977,35842)]
l=F(638,1000);r=F(1262,1000)
require(l*l<=F(11,27) and r*r>=F(43,27),'signed y intervals')
boxes=0
for s,x,y in [(1,l,r),(-1,-r,-l)]:
    p=[-v for v in pl];p[0]+=s;boxes+=positive(p,x,y)
    p=list(pu);p[0]-=s;boxes+=positive(p,x,y)
mom=[F(1),F(0),F(1,6),F(0),F(1,16)]
my=[29*sum(F(comb(k,j)*8**j,3**k)*mom[j] for j in range(k+1))-3**k for k in range(5)]
low=sum(p*m for p,m in zip(pl,my));high=sum(p*m for p,m in zip(pu,my))
require(4<low<=high<8 and (29*6-29*28)%4!=0,'d6 row bounds')
print('d=6 continuous sign-polynomial bounds PASS',boxes,'Bernstein boxes',low,high)
print('PASS: all A87 dimensions and d=7 sign regularity arithmetic')
