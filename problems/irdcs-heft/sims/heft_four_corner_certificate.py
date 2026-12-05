"""Standalone exact certificate for the Agent44 four-corner IRDCS proof.

Only fractions and finite polynomial algebra; no original envelope, no rounding,
no cover enumeration, and no length-by-length finite_bound calls.
"""
from fractions import Fraction as F

HALF=[0,81,161,235,319,411,513,625,746,876,1002,1128,1254,
      1380,1496,1591,1675,1757,1820,1849,1858]
Y=HALF+HALF[-2::-1]
A=F(sum(Y),40000)
S=[F(40*(b-a),1000) for a,b in zip(Y,Y[1:])]
Vf=sum(max(F(0),b-a) for a,b in zip([F(0)]+S,S+[F(0)]))
T0=F(7,100)
assert A==F(2481,2500) and Vf==F(274,25)
assert A+Vf*T0*T0/8==F(999113,1000000)<1

def f(x):
    if x<=0 or x>=1:return F(0)
    z=40*x
    i=z.numerator//z.denominator
    return (Y[i]+(z-i)*(Y[i+1]-Y[i]))/1000

def R(t):
    return F(3,16)*max(F(0),min(t-F(3,20),F(1,5),F(27,40)-t))

# The envelope has four corners. Integrate and differentiate it exactly.
corners=[F(0),F(3,20),F(7,20),F(19,40),F(27,40),F(1)]
rv=[R(t) for t in corners]
IR=sum((v-u)*(a+b)/2 for u,v,a,b in zip(corners,corners[1:],rv,rv[1:]))
rs=[(b-a)/(v-u) for u,v,a,b in zip(corners,corners[1:],rv,rv[1:])]
rj=[b-a for a,b in zip([F(0)]+rs,rs+[F(0)])]
VR=sum(max(F(0),d) for d in rj)
assert IR==F(39,3200) and VR==F(3,8)
assert rv[0]==rv[-1]==0 and rj[0]==rj[-1]==0

# Natural spacings where an anchored sample can hit a weight-profile corner.
# These are proof subdivisions, not parameters or data for R.
knots=sorted({T0,F(1,2),F(1)}
             |{F(d,40*l) for d in range(1,41) for l in range(1,15)
               if T0<=F(d,40*l)<=1})
assert len(knots)==175 and set(corners[1:-1])<=set(knots)

def anchored(i,t,pair):
    a=F(i,40)
    return f(a)+f(a+t) if pair else sum(f(a+j*t) for j in range(-14,15))

worst=F(-100)
worst_at=None
count=0
for u,v in zip(knots,knots[1:]):
    mid=(u+v)/2
    pair=mid>F(1,2)
    for i in range(21):
        if pair and F(i,40)+mid>1:continue
        # The proof establishes that both anchored(i,t) and R(t) are affine
        # throughout this interval, including their limiting endpoint values.
        fu=anchored(i,u,pair)-R(u)
        fv=anchored(i,v,pair)-R(v)
        alpha=(fv-fu)/(v-u)
        beta=fu-alpha*u
        # Maximize alpha*t^2+beta*t-1 on the WHOLE interval exactly.
        points=[u,v]
        if alpha<0:
            vertex=-beta/(2*alpha)
            if u<vertex<v:points.append(vertex)
        for t in points:
            value=alpha*t*t+beta*t-1
            if value>worst:
                worst=value
                worst_at=(i,u,v,t)
        count+=1
assert count==3444
assert worst==F(-391,11540000)<0
print("PASS: whole-interval quadratic inequalities",count)
print("natural spacing knots",len(knots),"worst maximum",worst,"at",worst_at)
print("four-corner envelope integral",IR,"positive slope variation",VR)

# Algebraic coefficients of the proven all-n periodic midpoint identity.
delta=[S[0]-S[-1]]+[b-a for a,b in zip(S,S[1:])]
assert sum(delta)==0
def B2(x):
    x-=x.numerator//x.denominator
    return x*x-x+F(1,6)
E=[-sum(d*B2(F(r*j,40)+F(1,2)) for j,d in enumerate(delta))/2
   for r in range(40)]
D=[0,2164,96,421,344,525,524,821,776,359,1500,
   689,776,951,534,725,644,676,516,834,900]
assert E[:21]==[F(d,2500) for d in D]
assert all(E[r]==E[(-r)%40] for r in range(40))
C=VR/8
assert {r for r in range(40) if E[r]<C}=={0,2,38}
assert C-E[2]==F(339,40000)
assert F(339,40000*38**2)<C/F(40**2)
L=A-IR
B=L-C/F(40**2)
assert L==F(78417,80000)
assert B==F(2509269,2560000)>F(49,50)
print("midpoint coefficients 2500*E_r, r=0..20",D)
print("residues with E_r below 3/64",[0,2,38])
print("PASS: all-n bound",B,"margin above 0.98",B-F(49,50))
print("No interval-length samples or covers were enumerated")
