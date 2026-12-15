"""Exact scalar and coefficient certificates for the two maximal cap families.

Family 0: m_3<=1, m_4<=2, every m_j<=3 for j>=5.
Family 1: m_3<=1, m_4<=3, every m_j<=2 for j>=5.
Small n<=69 separately checked by finite_cap_families35.cpp.
"""
from fractions import Fraction as Q
from math import isqrt, factorial, prod


def require(p, message):
    if not p:
        raise ArithmeticError(message)


def mu(n):
    s=1; p=2
    while p*p<=n:
        if n%p==0:
            n//=p; s=-s
            if n%p==0: return 0
        p+=1
    return -s if n>1 else s


MAX=256
terms=[[] for _ in range(MAX+1)]
for j in range(3,MAX+1):
    terms[j]=[(j-j//d,mu(d)) for d in range(2,j+1) if j%d==0 and mu(d)]
require([(j,e,c) for j in range(3,MAX+1) for e,c in terms[j] if e<=2]
        ==[(3,2,-1),(4,2,-1)], 'quadratic sign')


def cap(j,family):
    return 1 if j==3 else (3 if family else 2) if j==4 else (2 if family else 3)


def factor(j,r):
    return terms[j]+([(j,j*r)] if r else [])


def groups(j,family):
    """Signed normalized product for each positive allowed multiplicity."""
    f={0:1}
    for r in range(min(MAX//j,cap(j,family))):
        g=[(0,1)]+factor(j,r); z={}
        for a,b in f.items():
            for e,c in g:z[a+e]=z.get(a+e,0)+b*c
        f=z
        yield [(e,abs(c)) for e,c in f.items() if c]


# Bernoulli and odd-lattice integral bounds for the pole tails.
for B,bound in [(16,Q(4,3)),(8,Q(11,10))]:
    q=sum(Q(l,1)*(1+Q(l*l-1,B))**(-6) for l in (1,3,5))
    q+=B**6*(Q(1,7**11)+Q(1,20*7**10))
    require(q<bound,('pole constants',B,q))
require(Q(1,30)**2+Q(9,10)**2<1,'nearest pole margin')

# For n<=256, use a coefficientwise MAX over the actual total type size,
# not the sum over all types. Within each j-group the signs are retained
# before taking absolute coefficients. The recurrence overestimates only
# by allowing earlier types attaining different individual coefficients.
for family in (0,1):
    A=[[0]*(MAX+1) for _ in range(MAX+1)];A[0][0]=1
    for j in range(3,MAX+1):
        opts=list(groups(j,family))
        for n in range(MAX,j-1,-1):
            dst=A[n]
            for r,poly in enumerate(opts,1):
                L=n-j*r
                if L<0:break
                src=A[L]
                if not src[0]:continue
                for d in range(n+1):
                    z=sum(c*src[d-e] for e,c in poly if e<=d and d-e<=L)
                    if z>dst[d]:dst[d]=z
    worst=(Q(0),0)
    for n in range(70,MAX+1):
        m=n-1;rho=Q(isqrt((4*m+10)*10**6)+1,1000)
        require(rho*rho>4*m+10,'rho upper')
        require(n*Q(31,10)**2/(4*m+10)>Q(3,2),'n s^2')
        E=Q(0);b=Q(1)
        for d in range(1,n):
            b*=rho/(n-d+1)
            if d<3:continue
            K=Q(4*(d-1),3) if 2*d<=m else rho**3/Q(248,10)
            E+=A[n][d]*b*K
        require(E<Q(4,5),('central bridge',family,n,E))
        if E>worst[0]:worst=(E,n)
    print('PASS central bridge family',family,'n=70..256; max error/s',float(worst[0]),'at',worst[1],flush=True)

# Uniform tail: at |s|<=1/2 each factor's absolute mass is bounded
# by 3*j*2^-ceil(j/2), and its weighted derivative mass by 3*j^2 times
# the same power. At most three factors per length, denominator >=1/2.
# Group j=2r-1,2r; sum of all derivative tails <=144*sum r^2/2^r.
T=256*Q(41*41+2*41+3,2**40)
require(T<Q(1,10**6),'tail size')
require(3*81*Q(1,2**41)<Q(1,2),'tail denominators')

# Absolute coefficient norm at v=2/5, and analytic central n>=257.
v=Q(2,5)
for family in (0,1):
    mass=prod(1+sum(abs(c)*v**e for e,c in factor(j,r))
              for j in range(3,81) for r in range(cap(j,family)))
    require(mass/(1-T)-1<Q(11,4),('coefficient norm',family))
R=Q(41,20);m=256;n=m+1
require(4*m+10<R**2*n,'rho bound')
require(Q(31,10)/R>Q(3,2),'s bound')
require((R/v)**6*n < Q(m*m*(m-1)**2,30**2),'b3 bound')
require((R/v)**2*n < Q(4,9)*(Q(m,2)**2),'short ratio')
require((Q(11,4)*R/v)**2*n < Q(81,100)*m*m,'long ratio')
require(n*m*m*Q(9,10)**m < Q(3,200)**2,'long tail')
require(Q(9,10)*Q((m+1)*(m+2),m*m)<1,'monotone long tail')
require(Q(11,4)*(Q(4,3)*Q(2,30)+Q(1,100))<Q(4,5),'large central sign')
print('PASS uniform central n>=257 both families')


def H(j,r,q,sig):
    return 1+sum(c*Q(sig,q)**e for e,c in factor(j,r))


# Exact factor-product increment bounds at the first five adjacent pairs.
# Use prefix products of H_j,r, not independent selections of repetitions.
L=[Q(0),Q(3,10),Q(1,25),Q(13,20),Q(4,5),Q(4,5)]
U=[Q(0),Q(13,4),Q(13,4),Q(7,4),Q(7,5),Q(7,5)]
for family in (0,1):
    for sig in (1,-1):
        for q in range(1,6):
            A=B=R0=S=Q(1)
            for j in range(3,81):
                g=[Q(1)];w=[Q(1)]
                for r in range(cap(j,family)):
                    h=H(j,r,q+1,sig);require(h>0,('H positive',family,sig,j,r,q+1));g.append(g[-1]*h)
                    if q>1:
                        h=H(j,r,q,sig);require(h>0,('H positive',family,sig,j,r,q));w.append(w[-1]*h)
                A*=min(g);B*=max(g)
                if q>1:
                    rs=[a/b for a,b in zip(w,g)];R0*=min(rs);S*=max(rs)
            if q==1:lo=2*A*(1-T);hi=2*B/(1-T)
            else:
                lo=A*(1-T)*((q+1)-q*S/(1-T)**2)
                hi=B/(1-T)*((q+1)-q*R0*(1-T)**2)
            require(L[q]<lo<=hi<U[q],('increments',family,sig,q,lo,hi))
        # For q>=6 bound the logarithmic derivative directly at |s|=1/6;
        # the same bounds hold uniformly on the whole smaller interval.
        low=Q(1);pos=absd=up=Q(0)
        for j in range(3,81):
            for r in range(cap(j,family)):
                t=[(e,c*sig**e) for e,c in factor(j,r)]
                neg=sum(Q(-c,6**e) for e,c in t if c<0)
                require(neg<1,('factor lower',family,sig,j,r))
                low*=1-neg
                pos+=sum(Q(e*c,6**e) for e,c in t if c>0)/(1-neg)
                absd+=sum(Q(e*abs(c),6**e) for e,c in t)/(1-neg)
                up+=sum(Q(c,6**e) for e,c in t if c>0)
        require(pos+T<1 and up+T<1,'derivative range')
        lo=low*(1-T)*(1-pos-T)
        hi=(1+absd+T)/(1-up-T)
        require(Q(4,5)<lo<=hi<Q(7,5),('large q increments',family,sig,lo,hi))
print('PASS both families and reciprocal signs, all adjacent increments')


# Exterior sign comparisons at a mode a. Bound smaller immediate neighbor
# by p^2/(1-r-p) at a zero of the alternating base sum.
def exp_lower(x):return sum(x**k/factorial(k) for k in range(64))
def Lbad(r):return (r*(1+r*r)+r*r*(4-2*r*r))/(1-r*r)**2
def C(p,r):return p*p/(1-r-p)
def check(p,r,mp,mr,lo,near):
    require(exp_lower(mp)>1/p and exp_lower(mr)>1/r,('exponential margins',p,r))
    require(lo>near*C(p,r)+Q(13,4)*Lbad(r),('exterior margin',p,r))
# a>=5: log(a/(a-1)) <= (2a-1)/(2a(a-1)); hence both exponents
# are increasing lower functions of a and attain their minima at 5.
check(Q(21,100),Q(23,200),Q(128,81),16*Q(25,36)*Q(16,81),Q(4,5),Q(14,5))
# a=4, m>=66 (our bridge actually uses m>=69)
check(Q(13,100),Q(3,40),Q(66,32),Q(66,25),Q(13,20),Q(7,2))
# a=3, larger neighbor b=4.
p=Q(27,1000);r=Q(17,1000)
check(p,r,Q(66,18),Q(66,16),Q(13,20),Q(13,2))
# a=3, b=2: on b-side only q=1; on the other side the bad tail
# starts at distance three and carries the smaller neighbor mass C.
require(exp_lower(Q(66,4))>10**6,'left tail at a=3')
require(Q(1,25)>Q(13,4)*(2*C(p,r)+Q(1,10**6)+C(p,r)*r*r*(4-2*r*r)/(1-r*r)**2),'a=3 b=2 margin')
# a=1,2: use p directly (there is no smaller neighbor when a=1).
p=Q(1,3000);r=Q(1,1000)
require(exp_lower(Q(66,8))>1/p and exp_lower(Q(66,9))>1/r,'a<=2 exponents')
require(Q(1,25)>Q(13,4)*(2*p+Lbad(r)),'a<=2 margin')
print('PASS exterior all modes n>=70')

# Sharp cap exclusions: each finite core has h(2)>h(3), leading to
# asymptotic failure upon adjoining a sufficiently long single cycle.
for core in [[(4,4)],[(5,4)],[(4,3),(5,3),(7,3)]]:
    ratio=prod(H(j,r,2,1)/H(j,r,3,1) for j,mult in core for r in range(mult))
    require(ratio>Q(3,2),('obstruction',core,ratio))
    print('PASS core',core,'exact ratio',ratio)
print('PASS complete analytic cap classification certificate')
