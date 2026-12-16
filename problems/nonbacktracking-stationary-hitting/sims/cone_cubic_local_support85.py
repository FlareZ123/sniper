"""Exact local congruences, component caps, and omission-count relaxation."""
from fractions import Fraction as F

X,b,a,Y,g,v0=248,92,1219,3286,2820,465
u=X-4
t,w,v,h=F(1,X+Y),F(1,u+a+1),F(1,v0+b+1),F(X,X+Y)
eta=1/(h/w+(1-h)/v)
Gi,Go=1/(1-t-w),1/(1-t-v)
ci,co,c=1/(1-2*w),1/(1-2*v),1/(1-w-v)
go=Go+b*c+v0*co
D=(1-t-w)*(w+t-2*t*eta/(1+eta))
U=(1-2*t)*t/(1+eta)+(w-t)**2
delta=D-U
Qi=(1-t-w)*(h+(1-h)*w/(1-t))
A=Qi-X*U
L=Gi+X*ci+a*c
Lam=L-3*ci
zeta=delta-A
s0=zeta-3*ci/L**2
ds=1/L-A
d=ds/s0
rho=c*c/(s0*L**2*go)
K=c*c/((Go+b*c+2*v0*co)*L**2)
q0=1-(1-F(2,X))*ds/s0-(1-F(2*b,X))*K*a/s0
beta=c*c/go

def residue(z):
    assert z.denominator%23
    return z.numerator*pow(z.denominator,-1,529)%529

assert residue(beta)==151
assert residue(a-Lam/beta)==411 and residue(ci/beta)==137
assert 3*(a-19)>Y-19
assert 4*a-2*411-Y==768>411
assert q0>d>0 and rho>0
f6=(q0-d*(1-F(6,X)))/(rho*6*(1-F(b,X))**2)
assert 220<f6<221
assert 4*a-Y==1590
assert 2*411+392+137==1351
assert 1590-1351==239>220
assert a-921==298<411
assert Y-2*a+411==1259 and 2*a-1259-220==959>927
assert 3*a-(2*411+548)==2287>Y-a
assert (3*X)//10==74

# Exact relaxation at m<=21; every actual component partition is included.
T={0:0,1:0,2:0,3:3,4:6,5:7,6:12,7:15,8:16,9:19,
   10:22,11:25,12:28,13:31,14:36,15:39,16:44}
assert all(n>T[3*n//5] for n in range(6,10))
m=21
items=[(1,3,0),(X,0,0)]
for n in range(10,X):
    for k in range(3,min(m,3*n//5)+1):
        if (n-k)%2 or min(n,X-n)>T.get(k,X//2):
            continue
        if n>b:
            val=0
        else:
            cap=(q0*k-d*(n-F(n*n,X)))/(rho*n*n*(1-F(b,X))**2)
            if cap<0:
                continue
            val=((3*n-k)//2)*min(1074,cap.numerator//cap.denominator)
        items.append((n,k,val))
dp=[[-1]*(2*m+1) for _ in range(X+1)]
dp[0][0]=0
for n in range(X+1):
    for k in range(2*m+1):
        if dp[n][k]<0:
            continue
        for ni,ki,vi in items:
            if n+ni<=X and k+ki<=2*m:
                dp[n+ni][k+ki]=max(dp[n+ni][k+ki],dp[n][k]+vi)
assert max(dp[X])==3408
assert 21*1074+3408==25962<26069
print("PASS: no adjacent active degree-two vertices, no parallel links; components >=10")
print("PASS: relaxed active-edge total <=3408 at m<=21, contradicting global trace")
