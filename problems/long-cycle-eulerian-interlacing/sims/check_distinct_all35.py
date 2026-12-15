"""Exact rational bridge for all distinct long-cycle types, n=61..256.

No numerical roots or enumeration of partitions. See accompanying proof.
The already published exact finite checker covers n<=60, and uniform theorem
covers n>=257. Only Python standard library is needed.
"""
from fractions import Fraction as Q
from math import isqrt, factorial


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

# Coefficientwise universal budget: count distinct nonconstant selections,
# recording their total length and total loss. The actual type's remaining
# lengths may contribute constants, so only the <=n length budget is needed.
dp=[[0]*(MAX+1) for _ in range(MAX+1)]
dp[0][0]=1
for j in range(3,MAX+1):
    for L in range(MAX-j,-1,-1):
        src=dp[L]; dest=dp[L+j]
        for d in range(L+1):
            v=src[d]
            if v:
                for e,_ in terms[j]:
                    dest[d+e]+=v
M=[0]*(MAX+1)
worst=(Q(0),0)
# Pole estimates: C_j <4/3 for j>=n/2, C_n-1<1/10.
# Bernoulli with six factors, then integral test on odd lattice.
for B,bound in [(16,Q(4,3)),(8,Q(11,10))]:
    q=sum(Q(l,1)*(1+Q(l*l-1,B))**(-6) for l in (1,3,5))
    q+=B**6*(Q(1,7**11)+Q(1,20*7**10))
    require(q<bound,('pole constants',B,q))
require(Q(1,30)**2+Q(9,10)**2<1,'nearest pole margin')
for n in range(MAX+1):
    M=[a+b for a,b in zip(M,dp[n])]
    if n<61: continue
    m=n-1
    # rho^2 <= 25*m/4 + 10, pi > 31/10. Use a rational upper rho.
    r=Q(isqrt((25*m+40)*250000)+1,1000)
    require(r*r>Q(25*m+40,4),'rho upper')
    require(n*Q(31,10)**2/(Q(25*m,4)+10)>Q(3,2),'n s^2')
    require(n>=24,'Bernoulli exponent')
    # Normalized leading gap exceeds 4s/5. Quadratic loss is favorable.
    # For 3<=d<=m/2: |V_{n+1-d}| <= (d-1) s C_{n-d+2}.
    # For larger d: |V_j|/s <= rho^3/(8*pi).
    E=Q(0); b=Q(1)
    for d in range(1,n):
        b*=r/(n-d+1)
        if d<3: continue
        K=Q(4*(d-1),3) if 2*d<=m else r**3/Q(248,10)
        E+=M[d]*b*K
    require(E<Q(4,5),('central',n,E))
    if E>worst[0]: worst=(E,n)
require(worst[0]<Q(56,100),('reported central margin',worst))
print('PASS central n=61..256; max error/s < 14/25, attained bound at n=',worst[1])

# Exact factor-product increment bounds for q=1..5 and both reciprocal signs.
# Tail sum of j 2^-ceil(j/2) (j>=81) is below the generous T.
T=16*Q(41*41+2*41+3,2**40)
require(T<Q(1,10000000),'tail bound size')

def G(j,q,sig):
    return 1+sum(c*Q(sig,q)**e for e,c in terms[j])

lo=Q(7,10); hi=Q(11,5)
for sig in (1,-1):
    for q in range(1,6):
        A=Q(1);B=Q(1);R=Q(1);S=Q(1)
        for j in range(3,81):
            g=G(j,q+1,sig)
            require(g>0,('factor positivity',j,q+1,sig))
            A*=min(1,g);B*=max(1,g)
            if q>1:
                v=G(j,q,sig)
                require(v>0,('factor positivity',j,q,sig))
                R*=min(1,v/g);S*=max(1,v/g)
        if q==1:
            lower=2*A*(1-T);upper=2*B/(1-T)
        else:
            lower=A*(1-T)*((q+1)-q*S/(1-T)**2)
            upper=B/(1-T)*((q+1)-q*R*(1-T)**2)
        require(lo<lower<=upper<hi,('increment',sig,q,lower,upper))
print('PASS both signs, q=1..5, exact increments in (7/10,11/5)')

# Recheck previous uniform derivative constants needed for q>=6.
def exp_upper(x):
    return (1-x/256)**(-256)
for sig in (1,-1):
    pos=Q(0);absd=Q(0);up=Q(0)
    for j in range(3,81):
        t=[(e,c*sig**e) for e,c in terms[j]]
        neg=sum(Q(1,2**e) for e,c in t if c<0)
        require(neg<1,('lower factor',j,sig))
        pos+=sum(Q(e,2**e) for e,c in t if c>0)/(1-neg)
        absd+=sum(Q(e,2**e) for e,c in t)/(1-neg)
        up+=sum(Q(1,2**e) for e,c in t if c>0)
    require(pos+T<Q(7,10) and absd+T<4 and up+T<Q(17,100),('derivative',sig))
require((1-Q(7,90))/exp_upper(Q(2,9))>lo,'q>=6 increment lower')
require(exp_upper(Q(17,900))*(1+Q(4,9))<hi,'q>=6 increment upper')
print('PASS all q>=6, uniform derivative increments')

# Exterior mode restriction and ratios for all integer m=60..255.
def log_upper(a):
    t=Q(1,2*a-1)
    return 2*(sum(t**(2*k+1)/(2*k+1) for k in range(8))
              +t**17/(17*(1-t*t)))
def exp_lower(x):
    return sum(x**k/factorial(k) for k in range(16))
possible=0; max_mode=1
for m in range(60,256):
    # a <= 1+sqrt(m)*2/5 < 8, since a>1 and w_a>=w_{a-1}.
    require(Q(4*m,25)<49,'mode cap')
    for a in range(1,8):
        if a>1 and m*log_upper(a)**2<Q(25,4): continue
        possible+=1; max_mode=max(a,max_mode)
        if a>1:
            require(exp_lower(Q(m,2*a*a))>10,('other-neighbor',m,a))
        require(exp_lower(Q(m,(a+1)**2))>20,('outward ratio',m,a))
r=Q(1,20)
Lbad=(r*(1+r*r)+r*r*(4-2*r*r))/(1-r*r)**2
require(lo>hi*(Q(1,5)+Lbad),'exterior signed margin')
print('PASS exterior possible (m,a) pairs=',possible,'max mode=',max_mode,'margin >',float(lo-hi*(Q(1,5)+Lbad)))
print('PASS distinct-type analytic bridge n=61..256')
