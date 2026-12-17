"""Exact scalar and coefficient certificates for multiplicity-at-most-two theorem.
No numerical roots. Finite n<=60 are checked separately in double_cycle85.cpp.
All inequalities use Fraction or integer arithmetic.
"""
from fractions import Fraction as Q
from math import isqrt, factorial


def require(ok, name):
    if not ok:
        raise ArithmeticError(name)


def mobius(n):
    # Divisor-sum recurrence, independent of prime factorization.
    mu=[0]*(n+1); mu[1]=1
    for j in range(2,n+1):
        mu[j]=-sum(mu[d] for d in range(1,j) if j%d==0)
        require(mu[j] in (-1,0,1), ('mu',j))
    return mu


N=255
mu=mobius(N)
terms=[[]]+[[(j-j//d,mu[d]) for d in range(2,j+1) if j%d==0 and mu[d]] for j in range(1,N+1)]
require([(j,e,c) for j in range(3,N+1) for e,c in terms[j] if e<=2]==[(3,2,-1),(4,2,-1)],'quadratic coefficients')

# Pole bounds at x<=2 sqrt(n-1), n>=61.  n*s^2 > 24/11 and >2.
require(Q(61)*Q(31,10)**2/(4*61+6)>Q(24,11),'pole width n=61')
require(Q(31,10)**2>Q(24,11)*4,'pole width monotonic')
for B,bound in [(11,Q(9,8)),(6,Q(51,50))]:
    v=sum(Q(l)*(1+Q(l*l-1,B))**(-6) for l in (1,3,5))
    v+=B**6*(Q(1,7**11)+Q(1,20*7**10))
    require(v<bound,('pole majorant',B))
require(1-Q(1,150)**2>Q(99,100)**2,'nearest pole imaginary part')
require(Q(99,100)-Q(1,50)==Q(97,100),'leading gap')

# Coefficientwise maximum DP, using unsigned factor polynomials.
# dp[L][d] >= every loss-d coefficient magnitude from types of length L
# using only lengths processed so far, each with multiplicity 0,1,2.
# For a length j, unsigned factors A_j=1+sum |mu|Y^loss and
# B_j=A_j+jY^j. Use A_j or A_j B_j for one or two cycles.
dp=[[0]*(N+1) for _ in range(N+1)]; dp[0][0]=1
for j in range(3,N+1):
    a=[(0,1)]+[(e,abs(c)) for e,c in terms[j]]
    b=a+[(j,j)]
    c={}
    for e,v in a:
        for f,w in b:
            c[e+f]=c.get(e+f,0)+v*w
    c=list(c.items())
    # Descending total length: all sources remain from the previous j.
    for L in range(N,j-1,-1):
        one=[0]*(L+1);two=[0]*(L+1)
        for d,v in enumerate(dp[L-j][:L-j+1]):
            if v:
                for e,w in a: one[d+e]+=v*w
        if L>=2*j:
            for d,v in enumerate(dp[L-2*j][:L-2*j+1]):
                if v:
                    for e,w in c: two[d+e]+=v*w
        for d in range(L+1):
            dp[L][d]=max(dp[L][d],one[d],two[d])

worst=(Q(0),0)
for n in range(61,N+1):
    require(dp[n][0]==1 and dp[n][1]==0,'leading and first loss')
    # r_n strictly above sqrt(4(n-1)+10).
    r=Q(isqrt((4*n+6)*10**6)+1,1000)
    require(r*r>4*n+6,('rho bound',n))
    E=Q(0); b=Q(1)
    for d in range(1,n):
        b*=r/(n-d+1)
        if d<3:continue
        K=Q(9*(d-1),8) if 2*d<=n-1 else r**3/Q(248,10)
        E+=dp[n][d]*b*K
    require(E<Q(97,100),('central error',n,E))
    if E>worst[0]:worst=E,n
require(worst[0]<Q(19,20),('reported maximum',worst))
print('PASS central coefficientwise-max bridge n=61..255; max error/s < 19/20 at n=',worst[1])

# For j>=81, each factor error <=2j*2^-ceil(j/2), and each derivative
# numerator <=2j^2*2^-ceil(j/2); denominators >=1/2. For both factors and
# j=2r-1,2r, the aggregate derivative bound is <=64 r^2 2^-r.
T=64*Q(41*41+2*41+3,2**40)
require(T<Q(1,10**6),'geometric tail')
for j in (81,82):
    require(Q(2*j,2**((j+1)//2))<Q(1,2),'tail denominator')
# j*2^-ceil(j/2) decreases along each parity sequence for j>=81.
require(Q(83,81)<2 and Q(84,82)<2,'tail monotonic')

# Infinite uniform coefficient norm for n>=256.
P=Q(1)
for j in range(3,81):
    A=sum(Q(abs(c),2**e) for e,c in terms[j])
    P*=(1+A)*(1+A+Q(j,2**j))
require(P/(1-T)<13,'uniform absolute coefficient norm')
# rho/v < (21/5)*sqrt(n); factorial multiplier at d=3, successive
# short ratios, and long-loss geometric mean bound.
n=256; R=Q(21,10);v=Q(1,2)
require(4*n+6<R*R*n and 4<R*R,'rho large n')
require((R/v)**6*n**3/(n*(n-1)*(n-2))**2<Q(19,1000)**2,'b3')
require(4*(R/v)**2/n<Q(4,9),'short ratio')
require((Q(11,4)*R/v)**2/n<Q(3,4)**2,'long ratio')
require(R**6/(8*Q(31,10))**2<n,'rho cubed bound')
require(n**4*Q(3,4)**(n-1)<Q(1,10**6),'long tail at n=256')
require(Q(n+1,n)**4*Q(3,4)<1,'long tail monotonic')
require(12*(Q(9,8)*Q(38,1000)+Q(1,1000))<Q(97,100),'large central sign')
print('PASS uniform central n>=256 (norm <12, loss two favorable)')

# Exterior multiplier increments. For both signs, q>=2 and multiplicity
# m=0,1,2, H_{j,m} is respectively 1,G_j,G_j(G_j+j*s^j).
def H(j,q,sig,m):
    s=Q(sig,q)
    g=1+sum(c*s**e for e,c in terms[j])
    return 1 if m==0 else g if m==1 else g*(g+j*s**j)

lo=[Q(0),Q(1,5),Q(3,10),Q(13,20),Q(3,4),Q(4,5)]
hi=[Q(0),Q(3),Q(3),Q(19,10),Q(3,2),Q(7,5)]
for sig in (1,-1):
    for q in range(1,6):
        A=B=R0=S=Q(1)
        for j in range(3,81):
            g=[H(j,q+1,sig,m) for m in range(3)]
            require(min(g)>0,('factor positivity',sig,j,q+1))
            A*=min(g);B*=max(g)
            if q>1:
                old=[H(j,q,sig,m) for m in range(3)]
                require(min(old)>0,('factor positivity',sig,j,q))
                ratios=[old[m]/g[m] for m in range(3)]
                R0*=min(ratios);S*=max(ratios)
        if q==1:
            lower=2*A*(1-T);upper=2*B/(1-T)
        else:
            lower=A*(1-T)*((q+1)-q*S/(1-T)**2)
            upper=B/(1-T)*((q+1)-q*R0*(1-T)**2)
        require(lo[q]<lower<=upper<hi[q],('discrete increment',sig,q,lower,upper))

# For q>=6, bounds on log U and its derivative at |s|<=1/6,
# scaled by (6/q)^2. Negative log mass bounded using beta/(1-beta).
def exp_upper(x):
    require(0<=x<256,'exp upper domain')
    return (1-x/256)**(-256)
for sig in (1,-1):
    pos=ab=up=neglog=Q(0)
    for j in range(3,81):
        for r in (0,1):
            t=[(e,c*sig**e) for e,c in terms[j]]+([(j,j*sig**j)] if r else [])
            neg=sum(Q(-c,6**e) for e,c in t if c<0)
            require(neg<1,('positive denominator',j,r,sig))
            pos+=sum(Q(e*c,6**e) for e,c in t if c>0)/(1-neg)
            ab+=sum(Q(e*abs(c),6**e) for e,c in t)/(1-neg)
            up+=sum(Q(c,6**e) for e,c in t if c>0)
            neglog+=neg/(1-neg)
    require(pos+T<Q(1,16) and ab+T<Q(7,20) and up+T<Q(1,50) and neglog+T<Q(7,50),('derivative bounds',sig))
require((1-Q(1,16))/exp_upper(Q(7,50))>Q(4,5),'q>=6 derivative lower')
require(exp_upper(Q(1,50))*(1+Q(7,20))<Q(7,5),'q>=6 derivative upper')
print('PASS exterior increments at every integer q>=1, both reciprocal signs')

# Exterior alternating-zero improvement: c+d>=1-r^2, cd<=p,
# c=min normalized adjacent weight, d=max. Hence c<=2p/(1-r^2).
def exp_lower(x):
    require(x>=0,'exp lower domain')
    return sum(x**k/factorial(k) for k in range(32))
def log_upper(a):
    t=Q(1,2*a-1)
    return 2*(sum(t**(2*k+1)/(2*k+1) for k in range(8)) + t**17/(17*(1-t*t)))
def ceilq(x):return -((-x.numerator)//x.denominator)
def Lbad(r):return (r*(1+r*r)+r*r*(4-2*r*r))/(1-r*r)**2

def lod(q):return lo[min(q,5)]
def hid(q):return hi[min(q,5)]
for a in range(1,10):
    m=60 if a==1 else max(60,ceilq(4/log_upper(a)**2))
    r=1/exp_lower(Q(m,(a+1)**2))
    p=0 if a==1 else 1/exp_lower(Q(m,a*a))
    c=2*p/(1-r*r)
    other=0 if a==1 else (hid(a-1)+hid(a))*c
    margin=lod(max(1,a-1))-other-3*Lbad(r)
    require(margin>Q(1,25),('small mode exterior margin',a,m,margin))
# For a>=10, m>=4(a-1)^2; ratios increase monotonically with a.
require(exp_lower(Q(324,121))>Q(100,7),'large mode outward')
require(exp_lower(Q(81,25))>25,'large mode adjacent product')
r=Q(7,100);c=Q(2,25)/(1-r*r)
require(c<Q(1,10),'large mode lesser neighbor')
require(Q(4,5)-Q(14,5)*c-3*Lbad(r)>Q(1,25),'large mode margin')
print('PASS exterior cancellation-refined signs, all n>=61 and all modes')
print('PASS all exact rational and coefficient certificates')
