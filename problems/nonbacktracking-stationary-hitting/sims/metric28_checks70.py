"""Exact rational scalar certificate for the d=28 mixed metric local dual."""
from fractions import Fraction as F

d=28
B=26
bs=list(range(4,B+1,2))
ks=list(range(4,B,2))
w0=F(2,d+1)
A0=F(3,2)-w0
beta=F(2,B)
zeta=F(1,2)-beta
lam=F(d-1,d-2)
def A(k):
    m=d+1-k
    return F(m*(m-1),d*k*(d+1))/(1+d*lam)+F(m,m+1)/(1+(k-1)*lam)+F(k*(k-2),d*(m+1)*(d+2))/(1+(d+1)*lam)
c=(F(2,3)-F(1,d)+A(B))/(d+2)
M=[F(0)]+[max(A(2*r)-(d+1)*c,r*(A(2)-(d+1)*c)) for r in range(1,d//2)]
h=lambda b:F(1,d)+c-M[(d-b)//2]
assert c==F(897671628751,40511828391300)
assert h(2)==F(2,3)
assert M[1]<=c and M[1]>=-F(2)*(1+F(1,d-2))/(3*(3+F(2,d-2)))
assert all(M[i]+M[j]<=M[i+j] for i in range(d//2) for j in range(d//2-i))
Rmax=max(h(2*r)-M[r] for r in range(1,d//2))
assert Rmax<F(303,250) # 1.212

def floor(z):
    s=z//2
    return F(d*(d-2),2*(d-1)*s*(d-s)-d)
e={k:floor(k)-w0 for k in ks};e[B]=F(0)
dk={k:e[k]-e[k+2] for k in ks}
ak={k:F(2,k)-F(2,k+2)-dk[k] for k in ks}
assert all(0<=ak[k]<=F(d-4,2)*dk[k] and dk[k]>0 for k in ks)
# The explicit contracted network determinant and cut-floor check.
checks=0
for z in ks:
    for x in range(z):
        for y in range(z-x):
            h0=d-2+z-2*x; a=d-1-x; b=y
            den=(d*d-1)*h0-d*(a*a+b*b)-2*a*b
            num=2*(d-1)*h0-(a+b)**2
            assert den>0 and F(num,den)>=floor(z)
            checks+=1
R=sum(ak.values())/(d+1)
X=sum(ak.values())/(d-4)
def l(b,k):
    mu=max(F(1),F((b-k)*(b+d-2),d*b-1))
    return (F(2,b)-beta)*((b-mu)/(b-1))**(b-1)
def C4(b):return (A0-F(3,2))*b/2+3-A0
def C(b):return C4(b)-zeta
G={b:3*h(b)-C(b)-l(b,0)-R-X*(d-b) for b in bs}
g=F(177,500);inc=F(23,500);V=F(57,200);Q=F(7,50)
assert all(G[b]>g for b in bs)
assert all(l(b,k)-l(b,0)+X*k<=inc*k for b in bs for k in range(b+1))
assert e[4]+2*inc<=V
assert min(F(1,2)-w0-e[4],F(1,2))-2*inc>=Q
# Exact all-class convex bound and direct small-core reserve.
a=F(2,d);alpha=(1-a)/2
sigma=A0/(1+a)-alpha-F(1,2)/(1+a)**2-a*a/(2*(1+a))
gamma=F(1,2)-w0
assert 0<a<=1 and A0>0
assert sigma<=alpha+a and sigma>max(V,gamma)
# A uniform one-core bound for t>=8; mixed-core H bounds t>=5.
assert 3-A0+8*g-zeta>3*Rmax
leaf=F(59,100)
assert 5*g-zeta-V-alpha>leaf
assert 3-A0+alpha+sigma+2*leaf>3*Rmax
# Small cores: each vertex has <=t-1 incidences on unit original paths.
s={b:3*h(b)-C4(b) for b in bs}
m={t:min(s[b]+gamma*F(max(0,b-t+1),2) for b in bs) for t in range(2,8)}
assert all(t*m[t]+3-A0>3*Rmax for t in range(2,8))
assert all(t*m[t]-gamma-alpha>leaf for t in range(2,5))
print('d',d,'c',c,'normalized',d*c)
print('cut triples',checks,'minimum G',min(G.values()),'>',g)
print('R',R,'X',X,'alpha',alpha,'sigma',sigma,'gamma',gamma,'Rmax',Rmax)
print('one-core and all mixed-core margins PASS; all lengths and all orders, max degree 26')
