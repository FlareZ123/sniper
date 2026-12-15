from fractions import Fraction as F
from functools import lru_cache as memo
p,u,R,lam=F(1,5),F(2,5),F(7,10),F(1,20)
t=1-p; P=F(256,625); K=t*t*p*P*P
def f2(d): return 1-t**d-d*p*t**(d-1)
def tau(d): return min(F(1),u/f2(d-1))
def e(d): return p+t*B(d)-tau(d)*f2(d)
@memo(None)
def B(j): return F(1) if j<=1 else u**(j-1)*(j-(j-1)*u)
@memo(None)
def B1(j): return F(1) if j<=1 else u**(j-1)+R*(j-1)*(1-u)*u**(j-2)
@memo(None)
def B2(j):
    if j<=2: return F(1)
    return max(B(j-1),(R*R+2*R*(1-R))*u**(j-2)+R*R*(j-2)*(1-u)*u**(j-3))
@memo(None)
def A(j): return (B(j)+B1(j))/2
@memo(None)
def q0(c): return K*max((c-1)*A(c-2),B(c-3)+2*A(c-2))
@memo(None)
def stage(c,m,m0): return (m-1)*B2(c-m)+(c-m0)*A(c-m-1)
@memo(None)
def S(c,m0): return K*((c-m0)*A(c-2)+sum(stage(c,m,m0) for m in range(2,m0+1)))
@memo(None)
def T(c,m0): return K*(B(c-3)+2*A(c-2)+sum(stage(c,m,m0) for m in range(3,m0+1)))
def q(c,l):
    if l==0: return q0(c)
    qold=max([q0(c)]+[S(c,m) for m in range(2,min(c,l+1)+1)])
    kmax=min((l+1)//2,c-1)
    qnew=max([q0(c)]+[S(c,k+1) for k in range(1,kmax+1)]+[T(c,k+2) for k in range(1,kmax+1) if k+2<=c])
    return min(qold,qnew,t*(c*u/(c-1)-B(c)))
def w(c): return e(c)+max(q(c,l)-lam*l for l in range(0,min(9,c*(c-1)//2)+1))
# Pivot k p t^(k-1) has maximum at k=4,5, decreases thereafter.
assert 4*p*t**3==5*p*t**4==P
assert all(k*p*t**(k-1)<=P for k in range(1,6))
# Single selected fixed seed: conditional removal <= R. For d>=20 use tau alone.
assert all(tau(d)*(1-t**(d-2))<=R for d in range(3,20))
assert u/f2(19)<=R
# ell>=10: Markov implies q-lambda*ell <=0.
assert t*3*u/2<10*lam
weights={4:F(2155,10000),5:F(454,10000),6:F(-777,10000),7:F(-1938,10000)}
for c in range(4,51):
    v=w(c); bound=weights.get(c,F(-1999,10000))
    print(c,float(v),float(bound)) if c<9 else None
    assert v<=bound,(c,float(v),float(bound))
# For c>=51, ell<=9, use qold, whose cover size <=10;
# each of <=10 stages has <=c terms, each bounded by B(c-12).
# The product c*B(c-12) decreases: next/prev <=u*(52/51)*(40/39)<1.
assert u*F(52,51)*F(40,39)<1
assert f2(50)>=u
assert p-u+t*B(51)+10*K*51*B(39)<=F(-1999,10000)
# Degree-three charge <=K C(b), total C(b) over d=3 at most 3M.
# q=4 residual has exactly M each d=3,4; all other 6M have degree>=5.
assert e(3)==F(3776,10000)
assert weights[5]>=weights[6]>=weights[7]>=F(-1999,10000)
margin= e(3)+sum(weights.values())+3*F(-1999,10000)+3*(K+lam)
assert margin==F(-14277727,781250000)
assert margin<0
print('PASS: exact all-degree signed coefficient',margin,'=',float(margin))
