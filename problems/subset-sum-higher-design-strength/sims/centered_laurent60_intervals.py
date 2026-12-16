#!/usr/bin/env python3
# Exact rational interval certificate for low-numerator rank/digit bounds.
from fractions import Fraction as Q
from math import isqrt
S=10**14

def floorq(x): return x.numerator//x.denominator

def ceilq(x): return -floorq(-x)

def down(x): return Q(floorq(x*S),S)

def up(x): return Q(ceilq(x*S),S)

def sqrtlo(x):
    assert x>=0
    return Q(isqrt(floorq(x*S*S)),S)

def sqrthi(x): return sqrtlo(x)+Q(1,S)

def log_unit(x):
    # x in [1,2], exact atanh expansion with an explicit positive tail.
    assert 1<=x<=2
    z=(x-1)/(x+1); z2=z*z; power=z; total=Q(0)
    for j in range(24):
        total+=2*power/(2*j+1); power*=z2
    tail=2*power/(49*(1-z2))
    return down(total),up(total+tail)
LOG2=log_unit(Q(2))

def logs(x):
    x=Q(x); assert x>0
    if x<1:
        l,h=logs(1/x); return -h,-l
    k=0
    while x>=2: x/=2; k+=1
    l,h=log_unit(x)
    return l+k*LOG2[0],h+k*LOG2[1]

def hi(x): return logs(x)[1]

def lo(x): return logs(x)[0]

MU=Q(14,25); SIG=(1+2*MU-MU*MU)/2
A1=Q(401,100); C=Q(79,50); BASE=8-C

def step(vlo,vhi,rlo,rhi,rho,upper,j):
    # L=log p, s=log v. All endpoint arithmetic uses directed rational bounds.
    sl=lo(vlo); sh=hi(vhi); ll=Q(j,8)*sl; lh=min(Q(j+1,8)*sh,2*sh if upper else 4*sh+hi(16))
    if ll>lh: return 0
    base_min=(8*Q(j,8)-C)*sl
    kap=up(Q(2*rho+6)/sqrtlo(Q(vlo-1)))+Q(1,S)
    assert kap<Q(1,100)*ll
    # 8 h(theta) + (rho-1)|log theta| < 8L - 1.58s + kappa R.
    # Check the margin directly with the exponentially small delta bound R>=2.
    delta=Q(11)/(vlo*sqrtlo(Q(vlo)))
    assert Q(42,100)*sl > 4*hi(2)+2*hi(15)-4*lo(1-Q(1,vlo))+(rho+3)*delta
    al=A1*ll; bl=base_min+kap*rlo
    ah=A1*lh; bh=8*lh-C*sl+kap*rhi
    logrl,logrh=logs(rho); el=SIG*logrl; eh=SIG*logrh
    assert al*bl>eh*eh
    # R/(BASE L+kappa R) increases with R. This controls h uniformly.
    h=up(max(4*(hi(Q(rhi)/(base_min+kap*rhi)+1/al)+hi(eh)+Q(7,4))+Q(6,100),eh,2*LOG2[1]))+Q(1,S)
    H=h/eh+1/SIG
    omega=2*(1+sqrthi(1+1/(4*H*H))); theta=sqrthi(1+1/(4*H*H))+1/(2*H)
    # upper bounds for omega^(5/4), theta^(1/4), and C0.
    om54=omega*sqrthi(sqrthi(omega)); th14=sqrthi(sqrthi(theta))
    bracket=omega/6+sqrthi(omega*omega/9+8*eh*om54*th14/(3*sqrtlo(al*bl)*sqrtlo(H))+Q(4,3)*(1/al+1/bl)*eh*omega/H)/2
    C0=MU/(el**3*SIG)*bracket**2
    Hprime=h+logrh; F=C0*Hprime**2
    C1=sqrthi(C0*SIG*omega*theta/(el**3*MU))
    extra=Q(1,2)+(hi(11)+sqrthi(omega*theta)*Hprime+max(Q(0),hi(C1*Hprime**2*ah*bh)))/ll
    coefficient=F*A1*kap
    constant=F*A1*(8*lh-C*sl)+extra
    if coefficient>=1: return rhi
    return min(rhi,floorq(constant/(1-coefficient)))

# Covers the remaining digit intervals, including endpoints redundantly.
# Fixed rho selected before the exact certificate, not evidence from a floating run.
BANDS=[(400,500,78),(500,600,97),(600,700,110),(700,800,130),
       (800,900,150),(900,1000,165),(1000,1200,181),(1200,1500,215),
       (1500,2000,260),(2000,2250,320),(2250,2500,350),(2500,3000,380),
       (3000,3500,400),(3500,4000,450),(4000,4500,500),(4500,5000,550),
       (5000,5500,575),(5500,6000,600),(6000,7000,650),(7000,8000,700),
       (8000,10000,800),(10000,15000,1000),(15000,20000,1200),(20000,30000,1500)]

def coshsinh_upper(z):
    # z<=2; exp(z) even/odd Taylor sums with a common tail bound.
    a=Q(1); c=Q(1); s=Q(0)
    for i in range(1,25):
        a*=z/i
        if i%2: s+=a
        else: c+=a
    tail=a*z/25/(1-z/26)
    return c+tail,s+tail

def rank_min(vlo,j,upper):
    rlo=max(10000,isqrt(vlo)//2-2)
    if upper:
        if j<13:return rlo
        # L/s>=13/8 implies M>v^(5/8)>6 sqrt(v)>=6D.
        assert vlo>6**8
        d=3; z=Q(109,100)
    else:
        # M>=D^2+1>=6D-8, and p<D^2 v^2.
        if j>=20:
            assert vlo>21**4
            d=21; z=Q(169,100)
        elif j>=18:
            assert vlo>11**8
            d=13; z=Q(162,100)
        else:
            d=3; z=Q(109,100)
    ch,sh=coshsinh_upper(z)
    # For 2R/sqrt(v-1)<=z, the real Y/D upper bound contradicts
    # Y/D>=3-4/D, from delta positive and its two congruences mod M.
    assert (1+Q(2,vlo))*ch+Q(3,2)*sqrthi(Q(3,vlo))*sh < 3-Q(4,d)
    return max(rlo,floorq(z*sqrtlo(Q(vlo-1))/2)+1)

if __name__=='__main__':
    for upper in (True,False):
        print('upper' if upper else 'complement')
        for vlo,vhi,rho in BANDS:
            vlo*=10**6;vhi*=10**6
            if upper and vlo>=10**10: continue
            bounds=[]; surviving=[]
            for j in range(8,16 if upper else 34):
                rlo=rank_min(vlo,j,upper)
                rhi=529999
                for i in range(8):
                    rhi=min(step(vlo,vhi,rlo,rhi,max(2,rho*k//100),upper,j) for k in (80,100,120))
                    if rhi<rlo: break
                bounds.append(rhi)
                if rhi>=rlo:surviving.append((j,rlo,rhi))
            cap=max((x[2] for x in surviving),default=0)
            print(vlo,vhi,'rank_upper',cap,'EXCLUDED' if not surviving else 'remaining',surviving,flush=True)
