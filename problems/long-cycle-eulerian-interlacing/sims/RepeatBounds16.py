"""Exact rational and integer certificates for twofold cycle-type interlacing.
No numerical roots, floating point inputs, optimizers or probabilistic tests.
"""
from fractions import Fraction as Q
from math import isqrt, factorial
from collections import Counter

def mu(n):
    p=2;ans=1
    while p*p<=n:
        if n%p==0:
            ans=-ans;n//=p
            if n%p==0:return 0
        p+=1
    return -ans if n>1 else ans

def G(j,r):
    a=Counter({0:1})
    for d in range(2,j+1):
        if j%d==0 and mu(d):a[j-j//d]+=mu(d)
    if r:a[j]+=j*r
    return a

def mul(A,B):
    C=Counter()
    for a,v in A.items():
        for b,w in B.items():C[a+b]+=v*w
    return C

def evaluate(A,x):return sum(c*x**d for d,c in A.items())

def max_coeff_envelope(N):
    # M[n,d] majorizes each absolute loss-d coefficient of any allowed type
    # of total length <= n using factors processed so far.
    M=[[1]+[0]*n for n in range(N+1)]
    for j in range(3,N+1):
        a=G(j,0);b=mul(a,G(j,1));new=[v[:] for v in M]
        for k,C in ((1,a),(2,b)):
            l=k*j
            if l>N:continue
            terms=[(d,abs(c)) for d,c in C.items() if c]
            for n in range(l,N+1):
                prev=M[n-l];candidate=[0]*(n+1)
                for d,c in terms:
                    assert d<=l
                    for t,z in enumerate(prev):
                        candidate[t+d]+=c*z
                new[n]=[max(u,v) for u,v in zip(new[n],candidate)]
        M=new
    return M

def pole_bounds():
    # rho^2<4(n-1)+10; (31/10)^2 n/rho^2>3/2 for all n>=70.
    assert Q(31,10)**2*70 > Q(3,2)*(4*69+10)
    assert Q(31,10)**2 > 6
    def C(B):
        return sum(Q(l,1)*(1+Q(l*l-1,B))**(-6) for l in (1,3,5))+B**6*(Q(1,7**11)+Q(1,20*7**10))
    assert C(16)<Q(4,3) and C(8)<Q(11,10)
    assert Q(1,30)**2+Q(9,10)**2<1

def central_finite():
    M=max_coeff_envelope(256)
    worst=Q(0);arg=0
    for n in range(70,257):
        m=n-1;rho=Q(isqrt((4*m+10)*10**6)+1,1000)
        assert rho*rho>4*m+10
        b=Q(1);E=Q(0)
        for d in range(1,n):
            b*=rho/(n-d+1)
            if d<3:continue
            K=Q(4*(d-1),3) if 2*d<=m else rho**3/(8*Q(31,10))
            E+=M[n][d]*b*K
        assert E<Q(4,5),(n,float(E))
        if E>worst:worst=E;arg=n
    print('PASS 187 central sizes 70..256; max error <',float(worst),'at',arg,flush=True)
    assert worst<Q(79,100)

def series_sum(r,N):
    return r**N*(Q(N,1)/(1-r)+r/(1-r)**2)

def norm_product(v,r):
    # For j>=81, v^ceil(j/2)<=r^j, and the two factor errors
    # have total <=3j*r^j. Product tail <=1/(1-sum errors).
    assert v<=r*r and v<=r
    tail=3*series_sum(r,81);assert 0<=tail<1
    prod=Q(1)
    for j in range(3,81):
        for k in (0,1):prod*=sum(abs(c)*v**d for d,c in G(j,k).items())
    return prod/(1-tail)

def central_infinite():
    v=Q(2,5);w=Q(3,5);R=Q(41,20);n=257;m=n-1
    assert norm_product(v,Q(2,3))<1+4*v*v+2
    assert norm_product(w,Q(4,5))<130
    assert R*R*n>4*m+10 and R*R>4
    # For short losses d>=3, (d-1)b_d decreases: successive ratio
    # <= 3 R/(v sqrt(n)) <1. Bound at d=3 after squaring.
    assert (3*R/v)**2<n
    assert (2*(R/v)**3)**2*n**3 < Q(7,100)**2*(n*(n-1)*(n-2))**2
    assert Q(4,3)*2*Q(7,100)<Q(1,5)
    # For long losses b_d<=(e rho/(w n))^d <(3/5)^d.
    assert (Q(11,4)*R/w)**2 < Q(3,5)**2*n
    # rho^3/(8*pi) < R^3*n^(3/2)/(8*(31/10)); check squared bound
    # and decreasing ratio as n increases.
    assert (130*R**3/(8*Q(31,10)))**2*n**3*Q(3,5)**m<Q(1,100)**2
    assert Q(3,5)*(Q(n+1,n))**3<1
    print('PASS infinite central norm and factorial bounds n>=257',flush=True)

# Exact independent bounds for adjacent increments h(q+1)-h(q), both signs.
# q=1..7; q>=8 uses the derivative bound below.
LO=[None,Q(23,100),Q(33,100),Q(65,100),Q(78,100),Q(85,100),Q(89,100),Q(82,100)]
HI=[None,Q(252,100),Q(275,100),Q(187,100),Q(150,100),Q(132,100),Q(123,100),Q(120,100)]
def lo(q):return LO[q] if q<=7 else Q(82,100)
def hi(q):return HI[q] if q<=7 else Q(118,100)

def increments():
    # Uniform tail at |s|<=1/2: for j>=81 each factor differs
    # from 1 by <=2j*(3/4)^j. For both factors total <=3j*(3/4)^j.
    T=3*series_sum(Q(3,4),81);assert T<Q(1,1000000)
    for sigma in (1,-1):
        for q in range(1,8):
            A=B=R=S=Q(1)
            for j in range(3,81):
                z=Q(sigma,q+1);g0=evaluate(G(j,0),z);g1=evaluate(G(j,1),z)
                gs=(Q(1),g0,g0*g1);assert g0>0 and g1>0
                A*=min(gs);B*=max(gs)
                if q>=2:
                    z=Q(sigma,q);v0=evaluate(G(j,0),z);v1=evaluate(G(j,1),z)
                    assert v0>0 and v1>0
                    rs=tuple(a/b for a,b in zip((Q(1),v0,v0*v1),gs));R*=min(rs);S*=max(rs)
            A*=1-T;B/=1-T
            if q==1:L=2*A;U=2*B
            else:
                R*=(1-T)**2;S/=(1-T)**2
                assert q+1-q*S>0
                L=A*(q+1-q*S);U=B*(q+1-q*R)
            assert lo(q)<L<=U<hi(q),(sigma,q,float(L),float(U))
    # At |s|<=1/8 bound |h'-1| <= sum d |c_d| |s|^d
    # by derivative of nonnegative full product. Bound log derivative by
    # sum d a_d v^d and multiply by the product norm.
    v=Q(1,8);r=Q(3,8);assert v<r*r
    derivative_sum=Q(0)
    for j in range(3,81):
        for k in (0,1):derivative_sum+=sum(d*abs(c)*v**d for d,c in G(j,k).items())
    # sum_{j>=N} j^2 r^j
    N=81;tail2=r**N*(Q(N*N,1)/(1-r)+2*N*r/(1-r)**2+r*(1+r)/(1-r)**3)
    derivative_sum+=3*tail2
    assert norm_product(v,r)*derivative_sum<Q(18,100)
    print('PASS discrete increments q=1..7 and derivative q>=8, both reciprocal signs',flush=True)

def exp_upper_neg(x):
    # e^(-x) <= 1/sum_{k=0}^{20} x^k/k!, exact rational
    assert x>=0
    return 1/sum(x**k/factorial(k) for k in range(21))

def log_upper(a):
    assert a>=2;t=Q(1,2*a-1)
    return 2*sum(t**(2*k+1)/(2*k+1) for k in range(8))+2*t**17/(17*(1-t*t))

def ceil(q):return -((-q.numerator)//q.denominator)

def lbad(r):return (r*(1+r*r)+r*r*(4-2*r*r))/(1-r*r)**2

def margin(a,m,p_exp=None,r_exp=None):
    p=exp_upper_neg(Q(m,a*a) if p_exp is None else p_exp)
    r=exp_upper_neg(Q(m,(a+1)**2) if r_exp is None else r_exp)
    s0=1-2*r*r/(1-r*r);assert s0>0
    other=0 if a==1 else 2*p/s0
    amin=lo(1) if a==1 else min(lo(a-1),lo(a))
    twohi=hi(1) if a==1 else hi(a-1)+hi(a)
    return amin-twohi*other-Q(275,100)*lbad(r)

def exterior():
    worst=Q(10)
    # m>=69, x>=2 sqrt(m). Admitted mode a satisfies
    # m log(a/(a-1))^2>=4. Log upper -> lower m.
    for a in range(1,11):
        m=69 if a==1 else max(69,ceil(4/log_upper(a)**2))
        e=margin(a,m);assert e>Q(1,10),(a,m,float(e))
        worst=min(worst,e)
    # a>=11: log(a/(a-1))<=1/(a-1), so m>=4(a-1)^2.
    # Thus m/a^2>=400/121 and m/(a+1)^2>=400/144;
    # use increment bounds q>=8 for both neighboring increments.
    e=margin(11,69,Q(400,121),Q(400,144));assert e>Q(1,10)
    worst=min(worst,e)
    print('PASS all exterior modes; margin >',float(worst),flush=True)

if __name__=='__main__':
    pole_bounds();central_finite();central_infinite();increments();exterior();print('ALL EXACT BOUNDS PASS')
