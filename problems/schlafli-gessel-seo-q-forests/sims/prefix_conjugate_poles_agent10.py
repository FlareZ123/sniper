from fractions import Fraction as F
from math import comb
from collections import Counter

def phase(lam):
    z=lam**2;t=z**2
    a=lam/(1-t)
    b=(z*(1+z)/(1-z)**2-z)/2
    c=lam**3*(16*t*(1+t)/(1-t)**3+12*t/(1-t)**2+2/(1-t))/8
    return a,b,c
assert all(x<y for x,y in zip(phase(F(4,5)),(F(34,25),F(15,4),F(4))))
assert all(x<y for x,y in zip(phase(F(3,4)),(F(11,10),F(52,25),F(17,10))))
assert F(15,4)*25/8 < 12 and F(4)*F(25,8)**2<40
assert F(52,25)*25/8 == F(13,2) and F(17,10)*F(25,8)**2 <17
for a,b,c,upper in [(F(34,25),F(12),F(40),F(30)),(F(11,10),F(13,2),F(17),F(17))]:
    assert b+a*F(22,5)+(c+b*F(22,5))/10+c*F(22,5)/100 < upper
assert F(25,216)*F(34,25) < F(4,25) and F(25,216)*30 < F(7,2)
assert F(25,32)*(12+F(40,10)) == F(25,2)
assert F(25,32)*F(34,25)-F(2,5) == F(53,80)
assert F(25,216)*F(11,10) < F(13,100) and F(25,216)*17 < 2
assert F(25,32)*(F(13,2)+F(17,10)) < F(13,2)
assert F(25,32)*F(11,10)-F(32,75) < F(7,16)
for x,H in [(F(9,20),60),(F(12,25),221)]:
    for y in (0,x):
        margin=1-x/2+y/2-(F(32,25)*x+F(13,100)+F(7,16)*y)
        off=3*x+2+F(11,2)*y
        assert margin>0 and margin*H>=off
for y in (0,1):
    slope=F(34,25)*(1+y)-(F(34,25)+F(53,80)*y)
    intercept=F(13,2)*(1+y)-(F(13,2)+F(23,2)*y)
    assert slope>=0 and slope*10+intercept>=0

def blog(ds,K):
    b=[F(0)]*(K+1)
    for d in ds:
        g=[F(comb(d,l)) if l<=d else F(0) for l in range(K+1)]
        g[0]+=1
        v=[F(0)]*(K+1)
        for l in range(K+1):
            v[l]=(d*(g[l]-(1 if l==0 else 0))-sum(g[k]*v[l-k] for k in range(1,l+1)))/2
        for l in range(1,K+1): b[l]+=v[l]
    return b
checks=0
for d in range(1,151):
    R=F(8*d,25) if d>=10 else F(d,3) if d>=3 else F(3*d,8) if d==2 else F(1,2)
    V=F(d*d,4);b=blog([d],60)
    assert b[1]==V and b[2]==-V/2
    for l in range(1,61):
        if l==2: ub=0
        elif l%4==1: ub=V*R**(l-1)
        elif l%2==0: ub=V*F(l-1,2)*R**(l-2)
        else: ub=V*F((l-1)*(l-2),8)*R**(l-3)
        assert b[l]<=ub
        checks+=1
H=100;n=300;hs=[99,100];js=[1,2];S=sum(hs);Delta=S-sum(js);J2=sum(comb(j,2) for j in js)
chains=Counter(x-i for i,(h,j) in enumerate(zip(hs,js),1) for x in range(j,h))
smax=sum(min(k,min(x for i,(h,j) in enumerate(zip(hs,js),1) for x in range(j,h) if x-i==d)) for d,k in chains.items())
Q0=sum(max(d*d*min(h-j,h+1-d) for d in range(j,h+1)) for h,j in zip(hs,js))
K=Delta+2*smax-2; w=K-1
A=3*n*(2*S-Delta)+6*J2-2*(H+3)*w
assert A*A < 36*w*Q0
assert n>=F(68,25)*H+13
hc=[x for x in range(1,n+1) if x not in hs]
jc=[x for x in range(1,n+1) if x not in js]
U=sum(min(x,y-x) for x,y in zip(hc,jc))
assert F(n*(S+sum(js)),2)+J2-(Delta+2*U-3)*(1+F(8*n,25))==-26250
print('PASS exact phase bounds', checks,'scalar corners 6; example',dict(H=H,n=n,Delta=Delta,smax=smax,K=K,Q0=Q0,old_gap=A*A-36*w*Q0))
