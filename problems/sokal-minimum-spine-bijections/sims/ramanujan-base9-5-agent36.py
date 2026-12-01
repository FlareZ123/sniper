"""Exact rational margins for Agent36's base-9/5 improvement."""
from fractions import Fraction as F

b=F(9,5)
B=b+F(1,10**7)
u=lambda h:b**(-h)
l=lambda h:B**(-h)
v=lambda t:sum((l(h) for h in range(t)),F(0))
f=lambda d,j:sum((u(j-h) for h in range(1,d)),F(0))
finfty=lambda d:u(-d)/(b-1)
eps=F(1,1000)
checks=[]

def slots(offsets,start,extra=()):
    out=sorted([r-d for d in offsets for r in range(start,24)]+list(extra))
    assert out[11]<23  # omitted deficits exceed all required order statistics
    return out

def top(k,s):
    return sum((u(h) for h in s[:k]),F(0))

def check(name,pos,neg):
    gap=pos-neg
    assert gap>eps,(name,gap)
    checks.append((name,gap))

av0=[0,0]+list(range(-3,-27,-2))
co0=[-1]+list(range(-3,-27,-2))
av1=[0,-1]+list(range(-4,-27,-2))
co1=list(range(-2,-27,-2))
allav=slots(av0,1)
allco=slots(co0,1,[1,1]+list(range(2,24)))
exav=slots(av0,2)
exco=slots(co0,2,[1]+list(range(2,24)))
exav1=slots(av1,2)
exco1=slots(co1,2,[1]+list(range(2,24)))
fa=2*u(1)+u(4)/(1-u(2))
fc=u(1)+u(2)/(1-u(2))
fa1=u(1)+u(2)+u(5)/(1-u(2))
fc1=u(1)+u(3)/(1-u(2))

for t in range(1,8):
    check(f'low close {t} r0',v(t),max(top(t,allav),top(t,allco)))
    check(f'low close {t} r1',v(t)+l(3),max(top(t+1,allav),top(t+1,allco)))
    check(f'low close {t} r2+',v(t)+l(3)+l(4),max(fa+top(t-1,exav),fc+top(t-1,exco)))
    check(f'low separated {t}',v(t),max(fa1+top(t-1,exav1),fc1+top(t-1,exco1)))

def closef(j):
    return 2*f(j,j)+sum((f(d,j) for d in range(j-3,1,-2)),F(0))

def nearf(j):
    return f(j,j)+f(j-1,j)+f(j-2,j)+sum((f(d,j) for d in range(j-5,1,-2)),F(0))

for j in range(1,4):
    check(f'low saturated {j}',v(j),closef(j))
check('low separated saturated 4',v(4),f(4,4)+f(3,4))
check('low separated long',v(5),finfty(0)+finfty(-1)+finfty(-4)/(1-u(2)))
full=2*finfty(0)+finfty(-3)/(1-u(2))
near=max(finfty(0)+finfty(-1)+finfty(-3)/(1-u(2)),
         finfty(0)+2*finfty(-2)+finfty(-4)+finfty(-7)/(1-u(2)),
         3*finfty(-1)+finfty(-5)/(1-u(2)))
zero=max(max(finfty(-h)+u(1)+h*u(2) for h in range(3)),
         2*finfty(-1)+finfty(-3)/(1-u(2))+2*(2-b)*u(4))
check('low near S0 long',v(8),zero)
check('low near S>=1 long',v(7)+l(3),near)
for j in range(4,8):
    check(f'low near saturated {j}',v(j)+l(3),nearf(j))
for t in (8,9):
    check(f'low far small r0 {t}',v(t-1)+l(2),max(top(t,allav),top(t,allco)))
    check(f'low far small r>=1 {t}',v(t)+l(2),max(fa+top(t-1,exav),fc+top(t-1,exco)))
for j in range(4,10):
    h=2 if j<=7 else 3
    check(f'low far saturated {j}',v(j-h+1)+l(2)*v(h),closef(j))
check('low far long',v(6)+l(2)*v(4),full)

check('high R1',v(1),u(1))
for R in range(2,6):
    check(f'high R{R}',v(R),2*u(1)+(R-2)*u(2))
A0=finfty(0)+u(1)
A1=max(finfty(-h)+2*u(1)+(h-1)*u(2) for h in range(1,5))
corr=(2-b)*u(6)
Gh=2*finfty(0)+finfty(-3)+finfty(-5)+u(6)+finfty(-6)/(1-u(2))+3*corr
Sh=finfty(0)+finfty(-1)+finfty(-4)+finfty(-5)/(1-u(2))+3*corr
check('high separated long',v(6),max(A0,A1,Sh))
highshift=slots(av0,1)
for R in range(6,13):
    h=(R-2)//2
    assert highshift[R-1]<=6 and highshift[R-1]<R
    check(f'high close R{R}',v(R-h)+l(2)*v(h),max(A0,A1,top(R,highshift)))
check('high close R>=13',v(8)+l(2)*v(5),max(A0,A1,Gh))

assert 1>u(1)+u(2)
assert l(2)>l(3)+l(4)
for j in (1,2,3):
    assert 2+F((2*j+3)*(j+3)**2,4)<64*10**7*eps*b**(j-1)
assert F(11,9)*F(7,6)**2<b
assert len(checks)==64
name,gap=min(checks,key=lambda t:t[1])
print(f'PASS {len(checks)} exact margins, minimum {name} {float(gap):.10f} > {eps}')
