from fractions import Fraction as F
from math import floor, ceil
from itertools import pairwise
H=[0,81,161,235,319,411,513,625,746,876,1002,1128,1254,1380,1496,1591,1675,1757,1820,1849,1858]
Y=H+H[-2::-1]
s=[F(y-x,25) for x,y in pairwise(Y)]
d=[b-a for a,b in pairwise([F(0)]+s+[F(0)])]
A=F(sum(Y),40000)
assert A==F(2481,2500) and sum(max(F(0),j) for j in d)==F(274,25)
# Direct nearest integer squared hinge errors; no Bernoulli formula.
E=[-sum(d[j]*(F(r*j,40)-floor(F(r*j,40)+F(1,2)))**2 for j in range(1,40))/2 for r in range(40)]
assert [int(e*2500) for e in E[:21]]==[0,2164,96,421,344,525,524,821,776,359,1500,689,776,951,534,725,644,676,516,834,900]
assert all(e>=0 and e==E[-r%40] for r,e in enumerate(E))
# A phase maximum from the hinge representation; use one extra endpoint explicitly.
def f(x):
    if not 0<x<1:return F(0)
    i=floor(40*x)
    return F(Y[i],1000)+s[i]*(x-F(i,40))
def phase(t,i,pair):
    a=F(i,40)
    if pair:return f(a)+f(a+t)
    return sum(f(a+j*t) for j in range(ceil(-a/t),floor((1-a)/t)+1))
def mmax(t):
    return max(phase(t,i,t>F(1,2)) for i in range(41) if t<=F(1,2) or F(i,40)+t<=1)
T=F(7,100)
# Independently use upper/lower active index from each actual midpoint, rather than global 14 bound.
K=sorted({T,F(1,2),F(1)}|{F(j,40*k) for j in range(1,41) for k in range(1,15) if T<=F(j,40*k)<=1})
assert len(K)==175
R=lambda t:F(3,16)*max(0,min(t-F(3,20),F(1,5),F(27,40)-t))
# Verify quadratic via exact endpoint signs and discriminant when the vertex is interior.
worst=F(-1);count=0
for u,v in pairwise(K):
    t=(u+v)/2; pair=t>F(1,2)
    for i in range(21):
        a=F(i,40)
        if pair and a+t>1:continue
        # All active slopes and intercepts from actual midpoints, not end samples.
        al=F(0);be=F(0)
        js=[0,1] if pair else range(ceil(-a/t),floor((1-a)/t)+1)
        for j in js:
            x=a+j*t
            if x<=0 or x>=1:continue
            k=floor(40*x);al+=j*s[k];be+=F(Y[k],1000)+s[k]*(a-F(k,40))
        if F(3,20)<t<F(7,20):al-=F(3,16);be+=F(3,16)*F(3,20)
        elif F(7,20)<=t<=F(19,40):be-=F(3,80)
        elif F(19,40)<t<F(27,40):al+=F(3,16);be-=F(3,16)*F(27,40)
        assert al*u+be==phase(u,i,pair)-R(u)
        assert al*v+be==phase(v,i,pair)-R(v)
        vals=[al*u*u+be*u-1,al*v*v+be*v-1]
        if al<0 and u< -be/(2*al)<v:
            assert be*be+4*al<0
            vals.append(-be*be/(4*al)-1)
        assert max(vals)<0
        worst=max(worst,max(vals));count+=1
assert (count,worst)==(3444,F(-391,11540000))
print('four-corner direct slope/discriminant',len(K),count,worst)
# Q reconstruction independently from the tangent line L_s(t)=2/s-t/s^2.
K2=sorted(set(K)|{F(j,200) for j in range(201) if T<=F(j,200)})
V=[]
for i,t in enumerate(K2):
    # Maximum adjacent tangent undershoot, exact upward micro-unit rounding.
    errs=[1/t-(2/z-t/z**2) for j in (i-1,i+1) if 0<=j<len(K2) for z in [(t+K2[j])/2]]
    V.append(F(ceil(10**6*max(0,mmax(t)-1/t+max(errs))),10**6))
K2=[F(0)]+K2;V=[F(0)]+V
assert len(K2)==304 and V[0]==V[-1]==0
I=sum((v-u)*(p+q)/2 for (u,p),(v,q) in pairwise(zip(K2,V)))
sl=[(q-p)/(v-u) for (u,p),(v,q) in pairwise(zip(K2,V))]
J=[b-a for a,b in pairwise([F(0)]+sl+[F(0)])]
assert I==F(2174577,320000000) and sum(max(0,j) for j in J)==F(86983,6250)
assert A-I==F(315393423,320000000)
assert A-F(68,10000)-F(201,1000)/400-F(274,25)/(8*400**2)-F(39893,40500)==F(99263,1296000000)
assert F(377,840)*(f(F(1,4))+f(F(587,840)))==F(142129,140000)
assert {r for r,e in enumerate(E) if e<F(3,64)}=={0,2,38}
assert F(339,40000*38**2)<F(3,64*40**2)
assert A-F(39,3200)-F(3,64*40**2)==F(2509269,2560000)
print('Q',len(K2),I,sum(max(0,j) for j in J),'midpoint residues',E)
print('PASS independent exact checks')
