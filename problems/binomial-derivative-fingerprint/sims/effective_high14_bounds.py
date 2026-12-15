#!/usr/bin/env python3
"""Exact-rational audit of numerical margins in effective-high-orientation-agent14.md.

The analytic transfer and external prime estimates are hypotheses of this scalar
audit, not established by this program. No floating point is used.
"""
from fractions import Fraction as F

def ex(x):
    x=F(x)
    if x<0:
        l,h=ex(-x)
        return 1/h,1/l
    assert x<=100
    term=s=F(1)
    for k in range(1,201):
        term=term*x/k
        s+=term
    tail=term*x/201/(1-x/202)
    return s,s+tail

def logunit(x):
    assert 1<=x<=2
    z=(x-1)/(x+1)
    z2=z*z
    t=z
    s=F(0)
    for k in range(40):
        s+=2*t/(2*k+1)
        t*=z2
    return s,s+2*t/(81*(1-z2))

LN2=logunit(F(2))

def lg(x):
    x=F(x)
    assert x>0
    if x<1:
        l,h=lg(1/x)
        return -h,-l
    k=0
    while x>2:
        x/=2
        k+=1
    l,h=logunit(x)
    return l+k*LN2[0],h+k*LN2[1]

def eu(x):return ex(x)[1]
def el(x):return ex(x)[0]
def lu(x):return lg(x)[1]
def ll(x):return lg(x)[0]
def q(x):return F(str(x))

X=4*10**18
Delta=39_000_000
th=q(1.001)
checks=0
def ok(x):
    global checks
    assert x, f"failed scalar inequality {checks+1}"
    checks+=1

# Small and large degree-gap ranges g>m.
ok(ll(1476)>q(7.29))
ok(1+q(1.2762)/ll(1476)<q(1.256))
ok(2*q(1.256)*(2+lu(34)/ll(1476))+q(3.003)<q(9.25))
ok(-1+F(1,1476)+q(9.25)+3*(1+lu(6))<17)
ok(eu(17)+1<Delta)
ok(91<Delta)
ok(3*ll(F(3,2))>1)
ok(q(1.256)*(2+lu(11)/ll(1476))+q(2.002)<5)
ok((1+lu(22))/2<q(2.05))
ok(lu(2)-1+F(1,1476)+5+2*(1+lu(6))+q(2.05)<13)
ok(eu(13)+21<Delta)

# Ratio bounds and the m<1476 exclusion.
ok(Delta>34*1000**2)
ok(1/lu(2)-F(1,1000)>q(1.44))
ok(34*1475*8_900_000**2<X)
ok(el(q(15.9))<eu(q(15.9))<8_900_000)
ok(lu(34*1475)<11)
ok(th*(2*q(15.9)+11)/(q(15.9)-q(1.1))+q(1.005)<q(3.901))
ok(F(1,1476)+(1+lu(5500))/1000<q(.011))
ok(eu(1+q(3.901)+q(.011))*(1+q(4.75)/10)<210)
ok(eu(1+q(3.901)+q(.011))*(1+q(4.75))<800)
ok(F(8_900_000,1475)>210*(lu(8_900_000)+2))
ok(340*10**16<X)
ok(F(10**8,1475)>800*(lu(10**8)+2))
ok(ll(3_594_642)>15)
ok(q(.2)/15**2<q(.001))

# Coarse initial row.
ok(F(Delta,7)>5_000_000)
ok(F(X,7)>eu(40))
ok(1/el(20)+(1+lu(27_500_000))/5_000_000<q(.00001))
ra=(1+F(1,5_000_000))*F(64,1)/(20-q(1.1))+q(1.005)
ok(ra<q(4.392))
ok(eu(1+q(4.392)+q(.00001))*(1+q(4.75))<1300)
ok(F(X,7)>eu(q(40.5)))
ok(1300*29<el(q(13.5)))
Mlo=F(X,7*3_600_000)
ok(Mlo/3_600_000>1300*(lu(Mlo)+2))
rb=F(42,1)/(10-q(1.1))+q(1.005)
ok(rb<q(5.725))
ok(1+q(5.725)+F(1,1_000_000)+lu(2)+2*lu(F(3,2))+lu(22)/2+1-ll(q(1.44))<q(10.5))
ok(1300*(q(12.5)+22)<el(11))

# Refinement table. Rational arithmetic encloses all elementary functions.
def E(l,z,r,d):
    return min(d,eu(r+z/2-l/2))+min(d,eu(r+z/3-2*l/3))+(l+z)/ll(2)*eu(r+z/4-3*l/4)
rows=[
    ("20","22","11","10.5",5_000_000,83,11,"4.392","5.725","9.1","6"),
    ("25","15.1","9.1","6",19_000_000,2100,217,"3.15","3.45","7.5","2.8"),
    ("30","10.3","7.5","2.8",19_000_000,10500,1070,"3.005","2.264","7.1","1.6"),
]
for i,row in enumerate(rows):
    l,A,R,C,G,lm,rm,ra,rb,nr,nc=map(F,row)
    ok(G>lm*eu(R))
    ok(G>rm*rm*eu(C))
    if i:
        ok(th*(2+1/G)+th*E(l,4+2*A+R,F(0),1+1/G)<ra)
        ok(2*th+th*E(l,2+A,R,F(1))<rb)
    ok(1+ra+q(.00001)+lu(1+q(4.75)/lm)+lu(A+R+2)<nr)
    ok(1+rb+F(1,1_000_000)+lu(1+1/lm)+2*lu(F(1,2)+1/rm)+(lu(22)+2*A)/(1+lm)-ll(q(1.44))<nc)
    if i<2:
        nxt=rows[i+1]
        ok(nr+nc==F(nxt[1]))
        ok(ll(F(X,7))-nr-nc>F(nxt[0]))
ok(5_000_000>550*eu(q(9.1)))
ok(F(Delta,1)/(2+q(4.5)/550)>19_000_000)
ok(eu(q(15.8))<19_000_000)

# Finite cutoffs from the published gap records. Next-record thresholds
# are lower endpoints of the next larger gap, so strict endpoint inequality
# suffices. We audit arithmetic, not the external 4e18 computation.
def Ta(M,m):return ((4*m+6)*(M+2)+1)*M
def Tm(M,m):return (2*m+F(9,2))*M
def Tb(M):return 25*M*M+22*M
ok(Ta(1475,1475)<20_678_048_297)
ok(Ta(381,381)<387_096_133)
ok(Ta(247,247)<122_164_747)
ok(Ta(219,219)<47_326_693)
ok(Tm(209,209)<155_921)
ok(Ta(209,71)<17_051_707)
ok(Tm(153,71)<31_397)
ok(Tb(1475)<122_164_747)
ok(Tb(219)<1_349_533)
ok(Tb(113)<360_653)
print("exact rational margin checks:",checks,"PASS")
