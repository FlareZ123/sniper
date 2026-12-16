"""Exact scalar replay for Agent114's low-nullity theorem at X=248."""
from fractions import Fraction as F

X,b,a,Y,g,v0=248,92,1219,3286,2820,465
t,w,v,h=F(1,X+Y),F(1,X-4+a+1),F(1,v0+b+1),F(X,X+Y)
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
qG=1-(d*(2-F(4,X))+rho*(kp*p0+kn*n0))/2
ellG=1-2*qG
alpha19=19*rho*(1-F(b,X))**2-d/X
assert alpha19==F(38639923827691211130201574476830431092,4648263975206431918448400088614797478155)
assert d==F(3124081264721149513505983505856,31490618948305115511933830426989)
assert qG==F(758735793033141696004441156157584233006616285577,1208831410420664852717117108149002916842794430585)
assert alpha19>F(831,100000) and d>F(99,1000) and qG<F(628,1000)
assert rho>0
alpha42=42*rho*(1-F(b,X))**2-d/X
assert alpha42==F(87665459455221449042988990352368554736,4648263975206431918448400088614797478155)
assert alpha42>F(18,1000)
assert alpha42*23+d>F(3,5)*qG
# At n>=23, f=19 mod 23 and the cut bound therefore force f=19.
# For the four boundary profiles the quotient kernel dimension is one.
# All 12 trivalent labels are equal; their F-edges are active (overlap 19).
assert 808*12-F(2555,62)*12**2-784*5 == -F(4904,31)
for nu,expected in [(2,24),(3,25)]:
    good=[]
    for n in range(10,93):
        for n2 in range(n+1):
            if (n-n2)%2 or 5*n2>3*n or 2*n2+2>n+nu:
                continue
            for k in range(3,n2+1):
                if (n-k)%2==0 and 831*n*n+9900*n<=62800*k:
                    good.append((n,n2,k))
    assert max(n for n,_,_ in good)==expected
    boundary=[(n,n2,k) for n,n2,k in good if n>=expected-1]
    assert boundary==[(expected-1,expected-13,expected-13),(expected,expected-12,expected-12)]
    for n,n2,k in boundary:
        t=n-n2
        assert t==12 and (3*t-2*n2)//2>=5
        dims=[j for cD in range(1,t+1) for j in range(1,cD+1) if n2-t+cD+j==nu]
        assert dims==[1]
    print('small nullity',nu,'cap',expected-2,'boundary profiles excluded',boundary)

# Selector bounds of Agent85 with the new suppression-rank and parity gates.
al=s0/A**2
be=ci*(1/(A*A*L*L)-1)
ep=1/A-L
m=al+3*be
h=al*qG+be
l=al*ellG+be
ss=2*h*h+l*l
Mrow=go*(3*ci-zeta/delta**2-(zeta/delta)**2/delta/(1-zeta/delta)+3*ep/X)+3*c*c*a*b/X
f2=co*co*(Y*v0-v0*v0)
B1c=3*(m-ep)**2-4*(m-ep)*l+m*m+3*ss-m*m/3+4*h*h
base1=B1c-4*h*h
B2c=3*(m-ep)**2-2*(m-ep)*l+7*ss
base2=3*(m-ep)**2+5*ss
sur=[]
for n in range(93,219):
    for t in range((2*n+4)//5,min(n,105)+1):
        if t%2:
            continue
        s=5*t-2*n
        B1=min(B1c*t,base1*t+4*h*h*s+6*h*h*(X-n))
        B2=min(B2c*t,base2*t+(2*h*h-2*(m-ep)*l)*s)
        if (t*Mrow)**4<=f2*f2*B1*B2:
            sur.append((n,t))
expected=[201,201,201,201,202,203,204,205,206,207,208,209,210]
for nu,bound in zip(range(4,17),expected):
    assert max(n for n,t in sur if n+2<=2*t+nu)==bound
print('single large component caps, nullity 4..16:',expected)
# A three-comparison certificate suffices for n>=202, nu<=7:
# t is even, 100<=t<=104, and the two upper bounds decrease with n at fixed t.
assert 2*h*h-2*(m-ep)*l>0
for t in (100,102,104):
    n=202
    s=5*t-2*n
    B1=min(B1c*t,base1*t+4*h*h*s+6*h*h*(X-n))
    B2=min(B2c*t,base2*t+(2*h*h-2*(m-ep)*l)*s)
    ratio=f2*f2*B1*B2/(t*Mrow)**4
    assert ratio<1
    print('selector ratio t',t,'< 1; exact gap verified')
print('PASS: all exact scalar bounds; global nullity<=7 excluded; nullity eight only large/small 4+4')
