#!/usr/bin/env python3
"""Exact rational certificate for Euclid-polynomial central-window log-concavity."""
from fractions import Fraction as Q

# Square-plus-self via carry-free Kronecker encoding of coefficients.
def step(a):
    s = sum(a)
    width = ((s*s+s).bit_length()+7)//8
    z = int.from_bytes(b''.join(v.to_bytes(width,'little') for v in a),'little')
    data = (z*z+z).to_bytes(width*(2*len(a)-1),'little')
    return [int.from_bytes(data[i:i+width],'little') for i in range(0,len(data),width)]

a=[0,1]; checks=0
for t in range(13):
    d=2**t
    assert len(a)==d+1 and a[1]==a[-1]==1 and all(v>0 for v in a[1:])
    for j in range(2,d):
        assert a[j]**2>a[j-1]*a[j+1],(t,j)
        checks+=1
    if t==5: c=a[:]
    if t<12: a=step(a)
print('Finite strict positive-support LC checks:',checks,flush=True)

# Tilted F_5 moments, with exact bounds valid on each closed grid interval.
D=1200; M=10000

def weights(k):
    w=[ci*k**i*D**(32-i) for i,ci in enumerate(c)]
    return w,sum(w),sum(i*wi for i,wi in enumerate(w))

def moment_bounds(lo,hi,m):
    w0,s0,n0=lo; w1,s1,n1=hi
    # Mean increases with x (its log-derivative is the variance).
    l=n0*M//s0; h=(n1*M+s1-1)//s1
    lp=ln=up=un=0
    for i in range(33):
        x,y=i*M-h,i*M-l
        if m%2: v0,v1=x**m,y**m
        else:
            v0=0 if x<=0<=y else min(x**m,y**m)
            v1=max(x**m,y**m)
        if v0>=0: lp+=v0*w0[i]
        else: ln+=v0*w1[i]
        if v1>=0: up+=v1*w1[i]
        else: un+=v1*w0[i]
    den=s0*s1*M**m
    return Q(lp*s0+ln*s1,den),Q(up*s1+un*s0,den)

lo=weights(800); extended=central=0
for k in range(800,2000):
    hi=weights(k+1)
    vl,vh=moment_bounds(lo,hi,2)
    assert vh<=13,(k,'variance upper',float(vh))
    extended+=1
    if 900<=k<1800:
        assert vl>=8,(k,'variance lower',float(vl))
        a,b=moment_bounds(lo,hi,3)
        assert -7<=a<=b<=7,(k,'third',float(a),float(b))
        _,u4=moment_bounds(lo,hi,4)
        assert 4*u4<=13*vl*vl,(k,'fourth',float(u4/vl**2))
        _,u6=moment_bounds(lo,hi,6)
        assert u6<=30000,(k,'sixth',float(u6))
        central+=1
    lo=hi
print('Exact closed moment intervals:',extended,'extended;',central,'central',flush=True)

def value_and_mean(x):
    w=[ci*x**i for i,ci in enumerate(c)]
    s=sum(w)
    return s,sum(i*wi for i,wi in enumerate(w))/(32*s)

assert value_and_mean(Q(2,3))[0]>4500
b,mu=value_and_mean(Q(3,4)); assert b>26000 and Q(46,100)<mu<Q(49,100)
_,mu=value_and_mean(Q(3,2)); assert mu>Q(69,100)
# The product lower bound after s=5 is >=1-1/F_5(x).
assert Q(46,100)*(1-Q(1,26000))>Q(45,100)
assert Q(69,100)*(1-Q(1,26000))>Q(68,100)
# For r>=10000, the product over all s is at least 1-1/r.
assert 1-Q(1,10000)>Q(99,100)

# Exponential bounds, using positive Taylor sums and a geometric remainder.
def ex(q,n=100):
    assert 0<=q<n+2
    term=s=Q(1)
    for k in range(1,n+1):
        term*=q/k; s+=term
    return s,s+term*q/(n+1)/(1-q/(n+2))

def exp_neg_upper(q): return 1/ex(q)[0]

assert ex(Q(1,10))[1]<Q(10,9)
assert ex(Q(1,2))[1]<Q(7,4) # ensures (21/16)e^(-1/2)>3/4
assert ex(Q(1,4))[1]<Q(26,10) # ensures 26000 e^(-1/4)>10000
assert Q(4500)*Q(19,32)>2500
assert Q(1,64)*Q(1,2499)*Q(4,3)<Q(1,100000)
assert Q(13,4)*13**2*30000<4100**2
assert (Q(7,6)+4100*Q(15,100)**2/120)/(1-Q(13,2)*Q(15,100)**2)<Q(228,100)
assert Q(228,100)/32+Q(1,100)<Q(9,100)
assert Q(5,8192)<Q(15,100)**3
assert 16**3<25*8192 # 4/sqrt(d) < (5/d)^(1/3)
assert Q(9,100)*64*2 < Q(13,100)*90
assert 1-Q(13,100)**2/2>Q(9,10)
assert Q(13,2)/(1-Q(13,2)*Q(16,8192))<Q(66,10)
assert Q(66,10)/32+Q(1,1000)<Q(22,100)
# Difference in the lower rectangle <=8/sqrt(d)<1; 1-cos z>=z^2/3 for |z|<=1.
assert 64<8192
for x,y in [(Q(22,100),Q(8,10)),(Q(88,100),Q(41,100)),(Q(198,100),Q(13,100)),(Q(352,100),Q(29,1000))]:
    assert ex(x)[1]<1/y
L=[Q(8,10),Q(41,100),Q(13,100),Q(29,1000)]
assert 2*sum(L)>Q(27,10)
assert 2*sum(L[i]*Q((i+1)**3-i**3,3) for i in range(4))>Q(48,10)
# Fourth moment bound implies the two Gaussian majorants.
for angle,rate in [(Q(15,100),Q(1,10)),(Q(1,4),Q(7,100))]:
    base=4*(1-Q(25,48)*13*angle**2)
    assert Q(99,100)*base/32>rate
    assert base*angle**2<Q(1,4)
# For the large-angle estimate, pi<22/7 and x/(1+x)^2 minimized at x=3/2.
assert 4*Q(3,2)/(1+Q(3,2))**2>=Q(96,100)
assert 4*Q(3,4)/(1+Q(3,4))**2>=Q(96,100)
assert Q(108,1000)*2/Q(22,7)**2>Q(2,100)
# Scaled Gaussian-tail bounds: a_0, a_1, a_2 are conservative thresholds.
a0,a1,a2=Q(767,100),Q(1357,100),Q(2262,100)
assert a0**6<25*8192 and a1**2<Q(15,100)**2*8192 and a2**2<Q(1,4)**2*8192

def tails(a,c):
    e=exp_neg_upper(c*a*a)
    return e/(c*a), e*(a/c+1/(2*c*c*a))

bounds=[]
for a,c,b0,b2 in [(a0,Q(1,10),Q(37,10000),Q(234,1000)),(a1,Q(7,100),Q(3,10**6),Q(52,100000)),(a2,Q(2,100),Q(81,10**6),Q(43,1000))]:
    g0,g2=tails(a,c)
    assert g0<b0 and g2<b2,(float(g0),float(g2))
    bounds.append((b0,b2))
# Both far tails are at most 2(4 sqrt(d))^3 exp(-d/20) < 10^-6, d>=8192.
assert Q(3,2)/8192<Q(1,20)
assert 2*364**3/ex(Q(40))[0]<Q(1,10**6)
assert Q(22,7)*10<Q(57,10)**2
S0=Q(57,10)+sum(x[0] for x in bounds[1:])+Q(1,10**6)
S2=Q(57,10)*5+sum(x[1] for x in bounds[1:])+Q(1,10**6)
T0=sum(x[0] for x in bounds)+Q(1,10**6)
T2=sum(x[1] for x in bounds)+Q(1,10**6)
assert S0<6 and S2<29 and T0<Q(4,1000) and T2<Q(28,100)
assert 2*(Q(28,100)*6+Q(4,1000)*29) < Q(9,10)/3*2*Q(27,10)*Q(48,10)
print('All analytic constant checks PASS',flush=True)
