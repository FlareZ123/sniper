"""Exact rational coefficient and optimization checks for the A17 sharp strip."""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial
J = 7

def conv(a,b,n=J):
    return [sum((a[i]*b[k-i] for i in range(len(a))
                 if 0 <= k-i < len(b)),F(0)) for k in range(n+1)]

@lru_cache(None)
def trees(d,a):
    # q=i/K; d leaves, a leaves of frequency -2, d-a of frequency 1.
    if not 0 <= a <= d:
        return (0,)*(J+1)
    f=d-3*a
    if d==1:
        return tuple(f**k for k in range(J+1))
    v=[F(0)]*(J+1)
    for e in range(1,d):
        for b in range(max(0,a-d+e),min(a,e)+1):
            v=[x+y for x,y in zip(v,conv(trees(e,b),trees(d-e,a-b)))]
    return tuple(conv(v,[f**k for k in range(J+1)]))

def power(a,k):
    b=[F(1)]
    for _ in range(k):
        b=conv(b,a)
    return b

B=[None]+[trees(3*l,l) for l in range(1,9)]
expected=[(6,30,126,510),(630,13860,234234,3758040),
    (120120,6126120,232792560,8302934640),
    (29099070,2677114440,180705224700,11364350797800),
    (8031343320,1164544781400,122743019959560,11992715067813480),
    (2406725881560,505412435127600,76671066408856920,10742854183001740800),
    (763275922437600,219060189739591200,45214023162251623680,8596047022632838454400)]
for l,row in enumerate(expected,1):
    assert B[l][::2]==row
for l in range(1,9):
    assert B[l][1::2]==(0,0,0,0)

def lhs(y):
    # mean divided by i for z=-iy/6, q=i/K.
    ans=[F(0)]*(J+1)
    for l in range(1,J+2):
        a=conv(B[l],power(y,l))
        for k in range(l-1,J+1):
            ans[k]+=a[k-l+1]/6**l
    return ans

y=[F(1)]
for j in range(1,J+1):
    # coefficient of the new y_j in lhs is B_1(0)/6 = 1.
    y.append(-lhs(y)[j])
assert lhs(y)==[1]+[0]*J
assert y[:7]==[1,F(-35,2),F(925,18),F(-25655,36),
              F(-1785863,108),F(-718760959,1296),F(-39429130625,1944)]

def add(a,b):
    return [x+y for x,y in zip(a,b)]  # polynomials padded to J+1
def scale(a,c):
    return [x*c for x in a]
def choose(n,k):
    p=1
    for j in range(k):
        p*=n-j
    assert p%factorial(k)==0
    return p//factorial(k)

# W_j(t) are coefficients of u^j in sum y_a u^a (1+t u)^(5-a).
W=[]
for j in range(J+1):
    w=[F(0)]*(J+1)
    for a in range(j+1):
        w[j-a]+=y[a]*choose(5-a,j-a)
    W.append(w)

def M2(k):
    p=[F(0)]*(J+1)
    for j in range(k+1):
        p=add(p,scale(conv(W[j],W[k-j]),(-1)**j))
    # u=i/s: convert coefficient of u^k into coefficient of s^-k.
    return scale(p,(-1)**(k//2))

for k in (1,3,5,7):
    assert M2(k)==[0]*(J+1)
P2,P4,P6=[M2(k) for k in (2,4,6)]
Q=scale(P2,F(1,2))
U=add(scale(P4,F(1,2)),scale(conv(P2,P2),F(-1,8)))
V=add(add(scale(P6,F(1,2)),scale(conv(P2,P4),F(-1,4))),
      scale(conv(conv(P2,P2),P2),F(1,16)))
def pad(a):
    return a+[0]*(J+1-len(a))
assert Q==pad([F(7325,72),F(-35,2),F(5,2)])
assert U==pad([F(-113569891,3456),F(434735,144),F(14725,144),F(-105,4),F(15,8)])
assert V==pad([F(8568496359415,248832),F(-94555470065,20736),
    F(4121325395,20736),F(-213325,96),F(7475,576),F(-105,16),F(5,16)])
def at(p,t):
    return sum(c*t**j for j,c in enumerate(p))
def derivative(p):
    return [j*p[j] for j in range(1,len(p))]
t0=F(7,2)
q=at(Q,t0); u=at(U,t0); slope=at(derivative(U),t0)
curvature=at(derivative(derivative(Q)),t0)
t2=-slope/curvature
v=at(V,t0)-slope*slope/(2*curvature)
assert (q,u,v,t2)==(F(640,9),F(-9455027,432),F(38603284625,1944),F(-1855,3))
a=-q/5
b=-(10*a*a+3*q*a+u)/5
c=-(20*a*b+10*a**3+q*(3*b+3*a*a)+u*a+v)/5
assert (a,b,c)==(F(-128,9),F(29675801,6480),F(-7720656925,1944))
print("PASS: exact tree recurrence, mean reversion through order 7, even height")
print("minimizing t =",t0,"+",t2,"/s^2 + O(s^-4)")
print("height coefficients:",a,b,c)
