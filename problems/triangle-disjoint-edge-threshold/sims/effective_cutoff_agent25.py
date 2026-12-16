from fractions import Fraction as Q
from math import isqrt
K=10**10
RL,RH=Q("1.9651934"),Q("1.96519351")
R0,R1=Q("1.9651935073770075713985"),Q("1.9651935073770075713987")
lo,hi=Q(".43255"),Q(".4336")
ql,qh=Q(".4335911"),Q(".4335964")
al,ah=Q(".433727141997"),Q(".433807141997")
wl,wh=Q(".234472811501"),Q(".234492811501")
def powers(x,r,n=60):
    # For 1<r<2, positive-x alternating remainder and negative-x positive tail.
    assert 0<x<1 and 1<r<2 and n%2==0
    term=Q(1); plus=minus=term
    for j in range(1,n+1):
        term*=(r-j+1)*x/j
        plus+=term; minus+=(-1)**j*term
    nextterm=term*(r-n)*x/(n+1)
    return (plus+nextterm,plus),(minus,minus+x**(n+1)/(1-x))
def capacities(q,r):
    pp,pm=powers(1-2*q,r)
    return (1/(8*pp[1]),1/(8*pp[0])),(1/(8*pm[1]),1/(8*pm[0]))
def S_upper(x,r):
    U,C=capacities((1-x)/2,r)
    return 8*(U[1]+C[1])
def G(q):return 1-3*q+3*q*q
def A(a,q):return 3*a*(1-q-2*a*(1-a))
def W(a,q):return (1-q-2*a*(1-a))/(1-a)**2
def Aa(a,q):return 3*(1-q-4*a+6*a*a)
def Va(a,q):return ((a-q)**2+2*a*(1-a)*(a-q))/(1-a)**2
assert R0-Q(100,K)>RL
assert R1*K/(K-1)<RH and R1*1000/999<Q("1.97")
assert S_upper(Q(".12"),Q("1.97"))<2+6*Q(".12")**2
assert Q(3,16)*(1+Q(1,K))<Q(".2")
assert S_upper(1-2*hi,RH)<2+6*(1-2*hi)**2
x=1-2*lo; y=1-3*x; D=10**30
sqrt_upper=Q(isqrt((y.numerator*D*D)//y.denominator)+1,D)
rho_lower=Q(4,9)*(1+9*x-y*sqrt_upper)
assert rho_lower*powers(x,RL)[0][0]>1+Q(1,K)
assert capacities(hi,R0)[0][1]<Q(".1")
assert capacities(lo,R1)[1][1]<1
# Exact capacity upper endpoints for independent outer flag checker.
for q,u,c in [
    ("8651/20000",974782451359455,1661831122201771),
    ("21679/50000",978268975026290,1654081830676281),
    ("43359/100000",978302916945011,1654006862279999),
    ("4335911/10000000",978306650664550,1653998616069401),
    ("1083991/2500000",978324640705517,1653958885196895),
    ("271/625",978336860640661,1653931899010408)]:
    q=Q(q)
    assert Q(u,10**16)>=capacities(q,R0)[0][1]
    assert Q(c,10**16)>=capacities(q,R1)[1][1]
# Range of the exact A-matching root for any approximate feasible profile.
assert G(ql)-capacities(ql,R1)[1][1]-A(ah,ql)>Q(1,K)
assert A(al,qh)-capacities(qh,R0)[0][1]>Q(2,K)
assert -3+6*ql+3*ah>0
assert al>qh and al>Q(1,3)
assert -Q(".13")<Aa(al,qh)<=Aa(ah,ql)<-Q(".11")
assert W(al,qh)>wl and W(ah,ql)<wh
# Bounds for capacity-matching root at L (not just actual feasible profiles).
assert A(ah,ql)<capacities(ql,R1)[0][0]
assert A(al,qh)>capacities(qh,R0)[0][1]
assert A(al,ql)<Q(".1")
assert G(qh)-A(al,ql)>Q(".16")
assert Va(ah,ql)<Q(".001")
assert capacities(ql,R1)[0][0]>Q(".097")
assert capacities(ql,R1)[1][1]<Q(".166")
assert capacities(qh,R0)[1][0]>Q(".16")
# Uniform odds upper, lower t and sign of H'(d).
Mupper=(1+Q(3,110))*Q(".1")/Q(".16")
assert Mupper/(1+Mupper)<Q(".4")
assert Q(".097")/Q(".263")>Q(1,2)-(1-2*qh)
assert 2*Q(".4")-1+(1-2*ql)<0
assert Q(100,K-1)<1
print("PASS: effective cutoff, rounded-up flag capacities, A-root box and one-unit error constants")
