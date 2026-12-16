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
zeta=delta-A
s0=zeta-3*ci/L**2
d=(1/L-A)/s0
rho=c*c/(s0*L**2*go)
r=co*v0/go
u=F(23,31)
p0=u*u*(Y-2*a)**2/(2*a)
n0=u*u*(Y-2*a)
aa=(1-r)*n0/(n0-r*r*p0)
gg=(n0-r*p0)/(n0-r*r*p0)
kp=2*aa-aa*aa-2*r*aa*gg
kn=2*gg-gg*gg
assert 0<r<1 and kp>0 and kn>0 and p0<n0 and aa>=0 and gg>=0
qG=1-(d*(2-F(4,X))+rho*(kp*p0+kn*n0))/2
ellG=1-2*qG
al=s0/A**2
be=ci*(1/(A*A*L*L)-1)
ep=1/A-L
m=al+3*be
h=al*qG+be
l=al*ellG+be
assert l<0<h<m and l==m-2*h and -l<h
assert 0<zeta<delta and ci/L**2+s0*ellG>0
assert s0>0 and A>0 and d>0 and rho>0 and al>0 and be>0
assert m>ep>0
ss=2*h*h+l*l
Mrow=go*(3*ci-zeta/delta**2-(zeta/delta)**2/delta/(1-zeta/delta)+3*ep/X)+3*c*c*a*b/X
f2=co*co*(Y*v0-v0*v0)
B=3*X*(m-ep)**2+X*(m*m+6*h*h+2*l*l)-9*ep*ep
assert 6*h*h+2*l*l>=2*m*m
lhs=X*Mrow-2*c*c*28281
assert lhs>0 and lhs*lhs>f2*B
B1c=3*(m-ep)**2-4*(m-ep)*l+m*m+3*ss-m*m/3+4*h*h
base1=B1c-4*h*h
B2c=3*(m-ep)**2-2*(m-ep)*l+7*ss
base2=3*(m-ep)**2+5*ss
assert Mrow>0 and (106*Mrow)**4>f2*f2*106**2*B1c*B2c
sur=[]
for n in range(93,249):
    for t in range((2*n+4)//5,min(n,105)+1):
        s=5*t-2*n
        assert s>=0
        B1=min(B1c*t,base1*t+4*h*h*s+6*h*h*(X-n))
        B2=min(B2c*t,base2*t+(2*h*h-2*(m-ep)*l)*s)
        if (t*Mrow)**4<=f2*f2*B1*B2:
            sur.append((n,t))
assert max(n for n,t in sur)==218
# Active component full-column cap (k_C<=3n/5), using exact fractions.
for n in range(10,93):
    f=(qG*F(3*n,5)-d*(n-F(n*n,X)))/(rho*n*n*(1-F(b,X))**2)
    assert f<62
assert 3*(a-61)>Y-61
# Partition relaxation for at most 23 omitted edges.
T={0:0,1:0,2:0,3:3,4:6,5:7,6:12,7:15,8:16,9:19,
   10:22,11:25,12:28,13:31,14:36,15:39,16:44}
items=[(1,3,0),(248,0,0)]
for n in range(10,248):
    for k in range(3,min(23,3*n//5)+1):
        if (n-k)%2 or min(n,248-n)>T.get(k,124):
            continue
        if n>92:
            val=0
        else:
            f=(qG*k-d*(n-F(n*n,X)))/(rho*n*n*(1-F(b,X))**2)
            if f<0:
                continue
            val=((3*n-k)//2)*min(1074,f.numerator//f.denominator)
        items.append((n,k,val))
dp=[[-1]*47 for _ in range(249)]
dp[0][0]=0
for n in range(249):
    for k in range(47):
        val=dp[n][k]
        if val<0:
            continue
        for ni,ki,vi in items:
            if n+ni<=248 and k+ki<=46:
                dp[n+ni][k+ki]=max(dp[n+ni][k+ki],val+vi)
assert max(dp[248])==2934
assert 23*1074+2934<28282
print("PASS: overlap>=28282; omissions>=24; large trivalent count<=105; large coverage<=218")
print("PASS: spanning and nullity-five residuals excluded; full-column cap<=61")
