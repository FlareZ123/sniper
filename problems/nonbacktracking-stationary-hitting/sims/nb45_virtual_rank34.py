"""Exact scalar certificate for the mixed 4/5 virtual-rank dual (stdlib only)."""
from fractions import Fraction as F

R = (F(1,2),F(11,20),F(3,5))
ELL = (F(2,5),F(73,205),F(11,35))
RHO,LAMBDA = F(16651,73260),F(19147,73260)
THETA,NU,MU = F(2457,10000),F(21,2500),F(8,625)
EPS = F(1,215)


def chord(r0,eta):
    A = tuple(r/(3*r0)+(1-r/r0)*(1 if r<=r0 else F(1,2)) for r in R)
    C = tuple(a*(l+1)+2*r/(9*r0) for a,l,r in zip(A,ELL,R))
    D = tuple(max((c-eta)*l,c-eta)-a*l for a,c,l in zip(A,C,ELL))
    assert min(A)>0
    return A,D


def series_constants(r0,eta,alpha,beta):
    A,D=chord(r0,eta)
    g1=[a+2*r/(9*r0)-eta-d for a,r,d in zip(A,R,D)]
    assert min(g1)<=0 and max(g1)<=0
    assert 0<=beta<=alpha
    assert max(g+r/(9*r0) for g,r in zip(g1,R))==alpha
    gamma=min(2*a+r/(3*r0)-eta for a,r in zip(A,R))
    # Kantorovich: sum p_i^2 <= 121/(120*l), l>=11.
    assert alpha+beta+max(A)*F(121,1320)<=gamma
    count=0
    for l in range(2,11):
        for m0 in range(l+1):
            for m1 in range(l-m0+1):
                m=(m0,m1,l-m0-m1)
                S=sum(n*r for n,r in zip(m,R))
                w=[1-r/S for r in R]
                G1=sum(n*(a*x*x+(r/(3*r0)-eta)*x-d)
                       for n,a,r,d,x in zip(m,A,R,D,w))
                assert max(F(0),G1)<=alpha*(l-1)-beta
                count+=1
    return count


def parameters(r0,eta,alpha,beta):
    _,D=chord(r0,eta)
    delta=F(1,2)/(18*r0)
    e=D[1]-(D[0]+D[2])/2
    beta2=beta-6*e
    a=alpha-beta
    return (eta-F(1,4)+2*D[0]-RHO-4*e,
            F(1,20)-2*D[0]+F(5,2)*D[2]+4*e,
            a+2*beta2,-beta2/2,8*e,-delta,
            -D[0]/2+delta-LAMBDA-e+beta2/2,
            1-eta-a+2*LAMBDA-2*beta2,e,D[2]-D[0])

SPECS=((F(1,2),F(31,45),F(2098,18375),F(4013,110250)),
       (F(11,20),F(373,495),F(10,99),F(13,330)))
P0,P1=(parameters(*s) for s in SPECS)
P=tuple(THETA*a+(1-THETA)*b for a,b in zip(P0,P1))
AQ,AT,AN,AD,ALOW,AR,K0,C0,ECROSS,EDIFF=P
K=K0+2*NU+MU
C=C0-6*NU


def rank(j,u,d):
    # Dense bound for j<=7; the other two terms are virtual-rank bounds.
    m=(4*j+u-d)//2
    missing=j*(j-1)//2-m
    r=0
    if 5<=j<=7:
        if missing<=j-5:r=j-1
        elif missing<=2*j-8:r=max(0,j-1-2*missing//(j-4))
    return max(F(r),F(0),F(u,2)+1-F(d,2),F(u,2)+3-d)


def local(j,u,d):
    return (AQ*j+AT*u+AN+AD*d+ALOW*int(j==1 and u==0)
            +AR*rank(j,u,d)+NU*(6-d-d*int(j==1))-MU*int(j==1 and u==1))


def verify():
    assert ECROSS<=0 and EDIFF>=0 and AR<0 and AD-NU<0
    assert K == -F(2668025199929,35918767500000)
    assert C == F(30170718182669,53878151250000)
    assert C<F(14,25) and K<-F(37,500)
    n=sum(series_constants(*s) for s in SPECS)
    print('exact series compositions:',n)
    count=0;worst=None
    for j in range(1,8):
        for u in range(j+1):
            for d in range(u%2,4*j+u+1,2):
                if d<max(2,j*(5-j)+u):continue
                gap=-local(j,u,d)/j
                assert gap>EPS,(j,u,d,gap)
                worst=gap if worst is None else min(worst,gap)
                count+=1
    print('small class states:',count,'minimum penalty/vertex:',worst)
    # For j>=8, relax u,d to real values, 0<=u<=j, d>=2.
    # Since AD-NU<0, the maximum occurs at one of the rank breakpoints.
    # For 0<=u<=2: d=2 or u/2+3. For 2<=u<=j: d=2,4,u+2.
    # On each interval the candidate is affine in u; check endpoints.
    # For each of the 6 endpoint pairs the local value + eps*j is affine in j.
    endpoints=(lambda j:(F(0),F(2)),lambda j:(F(0),F(3)),
               lambda j:(F(2),F(2)),lambda j:(F(2),F(4)),
               lambda j:(F(j),F(2)),lambda j:(F(j),F(4)),
               lambda j:(F(j),F(j+2)))
    for f in endpoints:
        def v(j):
            u,d=f(j)
            return local(j,u,d)+EPS*j
        assert v(8)<0 and v(9)-v(8)<=0,(f(8),v(8),v(9)-v(8))
    print('large-class affine endpoint checks:',len(endpoints))
    print('C =',C,'K =',K,'epsilon =',EPS)
    assert F(14,25)-F(37,500)-105*EPS<0
    assert F(14,25)-8*F(37,500)-9*EPS<0
    assert F(14,25)-F(3,4)<0
    print('strict for k=0 actual roots; k>=8; or q>=105,k>=1')
    residual=[(q,k) for k in range(1,8) for q in range(9,105) if C+K*k-EPS*q>=0]
    print('remaining order/port pairs by exact affine bound:',len(residual))
    print('largest possible q by k:',[(k,max((q for q,kk in residual if kk==k),default=0)) for k in range(1,8)])

if __name__=='__main__':verify()
