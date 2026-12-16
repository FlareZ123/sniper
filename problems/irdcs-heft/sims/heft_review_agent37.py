"""Independent exact arithmetic for Agent44's two pinned heft companions.
Uses direct affine coefficients, all 41 anchors and hinge-square midpoint errors.
No author module or earlier short-length census is imported.
"""
from fractions import Fraction as F
from math import floor
Y=[0,81,161,235,319,411,513,625,746,876,1002,1128,1254,1380,1496,1591,1675,1757,1820,1849,1858]
Y+=Y[-2::-1]
S=[F(b-a,25) for a,b in zip(Y,Y[1:])]
J=[S[0]]+[b-a for a,b in zip(S,S[1:])]+[-S[-1]]
A=F(sum(Y),40000)
V=sum(max(0,d) for d in J)
assert A==F(2481,2500) and V==F(274,25)

def f(x):
    if not 0<x<1:
        return F(0)
    z=40*x;i=floor(z)
    return F(Y[i]+(z-i)*(Y[i+1]-Y[i]),1000)

def error(r):
    return -sum(d*(floor(F(r*j,40)+F(1,2))-F(r*j,40))**2
                for j,d in enumerate(J))/2
E=[error(r) for r in range(40)]
D=[0,2164,96,421,344,525,524,821,776,359,1500,689,776,951,534,725,644,676,516,834,900]
assert E[:21]==[F(d,2500) for d in D]
assert min(E)==0 and all(E[r]==E[-r%40] for r in range(40))
print('midpoint: exact 40 residues match')

T=F(7,100)
K=sorted({T,F(1,2),F(1)}|{F(d,40*l) for d in range(1,41)
                          for l in range(1,15) if T<=F(d,40*l)<=1})
assert A+V*T*T/8==F(999113,1000000)<1

def R(t):
    return F(3,16)*max(F(0),min(t-F(3,20),F(1,5),F(27,40)-t))

def lattice_line(i,t,pair):
    # Compute slope and intercept from the active weight segments at an
    # interior spacing, rather than interpolating endpoint sample sums.
    a=F(i,40); alpha=beta=F(0)
    for j in (range(2) if pair else range(-14,15)):
        x=a+j*t
        if j==0:
            beta+=f(a);continue
        if 0<x<1:
            k=floor(40*x)
            alpha+=j*S[k]
            beta+=F(Y[k],1000)+S[k]*(a-F(k,40))
    return alpha,beta

worst=F(-100);count=0
for u,v in zip(K,K[1:]):
    t=(u+v)/2;pair=t>F(1,2)
    rs=(R(v)-R(u))/(v-u);rb=R(u)-rs*u
    for i in range(41):  # deliberately no reflection reduction
        if pair and F(i,40)+t>1:
            continue
        a,b=lattice_line(i,t,pair);a-=rs;b-=rb
        vals=[a*u*u+b*u-1,a*v*v+b*v-1]
        if a<0 and 2*a*v < -b < 2*a*u:
            vals.append(-b*b/(4*a)-1)
        worst=max(worst,*vals);count+=1
assert len(K)==175 and count==6524 and worst==F(-391,11540000)
assert {r for r in range(40) if E[r]<F(3,64)}=={0,2,38}
assert F(3,64)-E[2]==F(339,40000)
assert F(339,40000*38**2)<F(3,64*40**2)
assert A-F(39,3200)-F(3,64*40**2)==F(2509269,2560000)>F(49,50)
print('four-corner: all 41 anchors, 6524 exact inequalities; maximum',worst)

QK=sorted(set(K)|{F(j,200) for j in range(201) if F(j,200)>=T})
def mmax(t):
    pair=t>F(1,2)
    return max(sum(f(F(i,40)+j*t) for j in (range(2) if pair else range(-14,15)))
               for i in range(41) if not pair or F(i,40)+t<=1)
QV=[]
for j,t in enumerate(QK):
    e=max((t-(t+QK[k])/2)**2/(t*((t+QK[k])/2)**2)
          for k in (j-1,j+1) if 0<=k<len(QK))
    QV.append(F(-floor(-10**6*max(F(0),mmax(t)-1/t+e)),10**6))
assert QV[0]==QV[-1]==0
QK.insert(0,F(0));QV.insert(0,F(0))
QS=[(b-a)/(v-u) for u,v,a,b in zip(QK,QK[1:],QV,QV[1:])]
QJ=[QS[0]]+[b-a for a,b in zip(QS,QS[1:])]+[-QS[-1]]
I=sum((v-u)*(a+b)/2 for u,v,a,b in zip(QK,QK[1:],QV,QV[1:]))
VQ=sum(max(0,d) for d in QJ)
assert I==F(2174577,320000000) and VQ==F(86983,6250)
assert A-I==F(315393423,320000000) and VQ/8==F(86983,50000)
for target,n in [(F(49,50),18),(F(197,200),54),(F(39893,40500),55),
                 (F(1971,2000),130),(F(616,625),626)]:
    assert A-I-VQ/(8*n*n)>=target>A-I-VQ/(8*(n-1)**2)
assert A-F(68,10000)-F(201,1000*400)-V/(8*400**2)-F(39893,40500)==F(99263,1296000000)
t=F(377,840)
assert t*(f(F(1,4))+f(F(1,4)+t))==F(142129,140000)
assert A/F(142129,140000)==F(138936,142129)<F(49,50)
print('quadratic: integral',I,'positive derivative variation',VQ)
print('PASS: both independent exact companion checks')
