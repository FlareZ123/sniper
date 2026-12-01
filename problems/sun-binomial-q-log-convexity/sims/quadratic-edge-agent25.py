from math import comb
from fractions import Fraction as F

# Exact leading-weight moment checks, using aggregate group moments rather
# than four-dimensional enumeration. All proof bounds in the manuscript
# follow from stochastic domination, so this is not a finite-range proof.
def stats(p,s):
    T=[sum(comb(r,k)**p for k in range(r+1)) for r in range(s+1)]
    A=[sum(comb(r,k)**p*(2*k-r)**2 for k in range(r+1)) for r in range(s+1)]
    B=[sum(comb(r,k)**p*(2*k-r)**4 for k in range(r+1)) for r in range(s+1)]
    return T,A,B

def moments(m,p,s,stats):
    T,A,B=stats
    Z=Z2=Z4=V=V2=ZV=0
    for r in range(s+1):
        u=s-r; z=s-2*r
        w=comb(s,r)**m
        P=T[r]*T[u]; A1=A[r]*T[u]+A[u]*T[r]; B1=B[r]*T[u]+B[u]*T[r]
        Z+=w*P; Z2+=w*P*z*z; Z4+=w*P*z**4
        V+=w*(z*z*P+2*A1) # 4V
        V2+=w*(z**4*P+4*z*z*A1+4*B1+8*A[r]*A[u]) # 16V^2
        ZV+=w*z*z*(z*z*P+2*A1)
    assert 4*Z2<=5*s*Z and 4*Z4<=15*s*s*Z
    assert V<=4*s*Z and V2<=64*s*s*Z and ZV<=16*s*s*Z
    assert 10*(m*m*Z2-m*s*Z)>=3*Z
    return F(m*m*Z2-m*s*Z,Z)

N=160
for m in (2,3):
    for p in (m,m+1):
        st=stats(p,N)
        mins=min((moments(m,p,s,st),s) for s in range(1,N+1))
        print('moment bounds',m,p,N,'minimum leading square mean',float(mins[0]),'at s',mins[1])

assert F(2881,10000)<F(3,10)
assert 3*(100*F(5,4)+576*4+92**2)==32679
assert 6*(10*F(5,4)+24*F(9,4)+92*F(9,8))==1020
assert 2*(6*9*4+6*3+10*9*F(5,4)+10*3)==753
assert 2*(1020+4+40)+753==2881
for m,L in [(2,10000),(3,30000)]:
    K=4*L
    print('new cutoff',m,10000*K*K,'previous/new ratio',F(2000*K**4,10000*K*K))

# Bivariate refinement experiment (NOT a proof of bivariate positivity).
def bv_coeff(n,m,a,b):
    def C(n,i): return comb(n,i) if 0<=i<=n else 0
    def cross(p,q):
        return sum(C(p,i)**m*C(p,j)**m*C(q,a-i)**m*C(q,b-j)**m*comb(i+j,i)*comb(a+b-i-j,a-i)
                   for i in range(a+1) for j in range(b+1))
    return cross(n-1,n+1)-cross(n,n)
for m in (2,3):
    neg=[]; count=0
    for n in range(1 if m==2 else 3,21):
        for a in range(2*n+1):
            for b in range(a,2*n+1):
                d=bv_coeff(n,m,a,b); count+=1
                if d<0: neg.append((n,a,b,d))
    print('bivariate cells',m,count,'negative count',len(neg),'first',neg[:5])
