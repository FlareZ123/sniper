#!/usr/bin/env python3
"""Exact rational constants for the sharper s>=24 marked-cap tail.
No floating-point comparisons. All decimals below are exact Fractions."""
from fractions import Fraction as F

def expupper(x,N=80):
    z=F(1);ss=z
    for k in range(1,N+1):z*=x/k;ss+=z
    z*=x/(N+1)
    assert x<N+2
    return ss+z/(1-x/(N+2))

def up(x,q=10**30):
    return F((x*q).__ceil__(),q)

def majorants(r,u):
    a=r*r/(1-r);b=3*a/4
    ap=2*r/(1-r);bp=3*r/(2*(1-r))
    aa=1/(1-r)**2;bb=1/(1-r*r)**2-1
    bpp=3*aa/2+27*bb;app=2*aa+36*bb
    e=up(expupper(u+b));H=up(expupper(e-1+a))
    q=e*bp+ap;qp=e*(bp*bp+bpp)+app
    return H*(1+r*q),H*(2*q+r*(q*q+qp)),H*(e+r*e*(q+bp)),r*H*(e+e*e),r*H*(e+3*e*e+e**3)

def c_tail(r,c,S=24):
    # Positive coefficient envelope for C(u)=exp(sum V_j u^j/j).
    beta=[F(0),c]+[6*r**j/(1-6*r**j) for j in range(2,61)]
    exponent=sum(beta[j]/j for j in range(1,61))
    exponent+=6*r**61/(61*(1-6*r**61)*(1-r))
    total=expupper(up(exponent))
    a=[F(1)]
    for k in range(1,S+1):a.append(sum(beta[j]*a[k-j] for j in range(1,k+1))/k)
    return total,total-sum(a)

def subcritical_r():
    # Saturated positive real supersolution at r=477/2000, y=54/100.
    # Exact triangular recurrence through 16; remaining B,A positive tails
    # at radius 2/5 bounded by 1/5,4/15 (inherited A7 majorant).
    N=16;t=[0]*(N+1);f=[0]*(N+1);h=[0]*(N+1)
    t[1]=f[0]=h[0]=1
    bt=[0]*(N+1);bf=[0]*(N+1)
    for n in range(1,N+1):
        for j in range(n,N+1,n):bt[j]+=n*t[n]
        z=sum(bt[j]*f[n-j] for j in range(1,n+1));assert z%n==0;f[n]=z//n
        for j in range(n,N+1,n):bf[j]+=n*f[n]
        z=sum(bf[j]*h[n-j] for j in range(1,n+1));assert z%n==0;h[n]=z//n
        if n<N:t[n+1]=h[n]
    r=F(477,2000);y=F(54,100)
    B=sum(F(bt[n]-n*t[n],n)*r**n for n in range(2,N+1))+F(1,5)*(r/F(2,5))**(N+1)
    A=sum(F(bf[n]-n*f[n],n)*r**n for n in range(2,N+1))+F(4,15)*(r/F(2,5))**(N+1)
    Fup=up(expupper(up(y+B)))
    assert r*expupper(up(Fup-1+A))<y
    assert y*Fup<F(97,100)
    assert (Fup-1-r)/r<F(5,2)
    return r

def main():
    S=24;rl=F(241,1000);rc=F(251,1000);rr=F(477,2000)
    # Inherited saturated critical bracket (A7).
    rlo=F('0.23868564645498744')-F('0.000000100000001')
    rhi=F('0.23868564645498744')+F('0.000000100000001')
    tlo=F('0.5541956729728328')-F('0.000010000000001')
    thi=F('0.5541956729728328')+F('0.000010000000001')
    assert F('.23868')<rlo<rhi<F('.23869')
    assert F('.55418')<tlo<thi<F('.55421')
    assert F(1,thi)>F('1.803') and F(1,tlo)<F('1.805')
    assert rlo-F('.001')>F('.237') and rhi+F('.001')<rl
    assert 3*rl/(2*(1-rl))<F(1,2)
    # Local singleton source bound |V1|<2.6.
    ell=F('.02')+F('.001')/2+4*rl**(2*S)
    assert ell<F('.021')
    fd=F('1.805')*expupper(ell)*ell
    assert (F('1.805')-1-rlo+fd+F('.001'))/(rlo-F('.001'))<F('2.6')
    assert F('1.805')+fd<F('1.85')
    Mlocal,tail_local=c_tail(rl,F('2.6'),S)
    Mcut,tail_cut=c_tail(rc,F('3.6'),S)
    Mfinite,tail_finite=c_tail(rr,F('2.5'),S)
    assert Mlocal<20 and tail_local<F(2,10**8)
    assert Mcut<64 and tail_cut<F(1,10**6)
    assert Mfinite<20 and tail_finite<F(7,10**9)
    # General subordinate differences <=3 |x|^(j*s);
    # E,A difference <=4 r^(2s), group M difference <=2^18 r^(2s).
    for r,M,ff,g,gy in [(rl,20,F('1.85'),8,64),(rc,64,F(2),32,256),(rr,20,F(2),8,256)]:
        assert r/(1-r)*M+64*r**S<g
        assert ff*M/(1-r)+256*r**S<gy
        assert 4*r**(2*S)<F(1,10**20)
    # A7 derivative majorants; mixed third derivatives by Cauchy.
    X,XX,XY,YY,YYY=majorants(rc,F('.62'))
    assert X<8 and XX<32 and XY<10 and YY<5 and YYY<20
    assert F('.57')+F('.02')<F('.62')
    assert F(10)/F('.02')<=500 and F(32)/F('.02')<=2000
    # The common local t chart: saturation a in (0.6,0.8), |K_u|>1.
    t=F('.01');ur=F('.9')
    a0=F('.6');bb=F('2.7')
    rem=32*F('.25')**2*t*t/2+10*F('.25')*t*ur+20*t*ur**3/6
    assert rem<bb*F('.05')*(2*a0-F('.05'))/2
    assert bb*(a0-F('.1'))-10*F('.25')*t-20*t*ur**2/2>1
    # Critical contraction and local chart comparison, no t^-2 amplification.
    g=8*rl**S;gy=64*rl**S;eta=F(1,10**12)
    gx=2000*g;gyy=20000*g;gxy=200000*g
    assert 4*gy<eta/2
    assert 4*(2*max(gx,gy,gxy,gyy)+10000*eta)<F(1,2)
    kd=8*eta+F('.25')*(gx+74*eta)+ur**2/2*(gyy+1020*eta)
    assert kd<F(1,10**9)
    du=F(2,10**9);assert kd+5*du**2/2<du
    dx=2*eta;dy=eta+t*du
    assert gy+5*dy+10*dx<F(15,10**11)
    assert 2*(dy+dx/2+4*rl**(2*S))<F(5,10**11)
    # Local D difference. M derivatives by Cauchy on local box.
    dU=tail_local+40000*dx+2000*dy+2**18*rl**(2*S)+16*rl**S
    assert dU<F(2,10**7)
    dL=40*eta
    dA=dL*F('.25')*2+3*dx*2+3*F('.25')*F(5,10**11)
    assert dA<F(8,10**11)
    ell=t*ur+F('.25')*t*t/2
    Amax=t*t+(1+t*t)*expupper(ell)*ell
    assert Amax<F('.011')
    dd=F(15,10**11);dmin=F('.0099')
    assert t-dd>dmin
    # h_Y modulus < 4, L<3, |F|<2, |V|<=4r^s.
    vterm=2*7*4*rl**S/dmin
    assert (Amax+dA)*dU/dmin+dA*20/dmin+(Amax*20/t)*dd/dmin+vterm<F(1,10**6)
    assert 200*F(1,10**6)<F(1,26)
    # Real cut beyond local w=1/200: d>=.004, |A|/d<1.25.
    assert rlo*F(1,200)**2>F('0.7')*F('.0029')**2
    assert F('1.69')*(1-F('.2')**2/2)>F('1.6')
    assert F('1.6')*F('.0029')>F('.004')
    assert 4*F('.2')+1+4*F('.2')**2<2
    # V1 <3.6 throughout real cut and a y disk radius 10^-6.
    assert ((F('1.93')-1-F('.23'))**2+(F('1.93')*F('.2'))**2)<(F('3.5')*F('.23'))**2
    assert F('3.5')+2*F(1,10**6)/F('.23')<F('3.6')
    eps=F(1,10**10);g=32*rc**S;gy=256*rc**S
    assert g+5*eps**2/2<F('.004')*eps
    assert g+5*F(1,10**6)**2/2<F('.004')*F(1,10**6)
    dd=gy+5*eps;assert dd<F(6,10**10)
    dU=tail_cut+64*2/F('.23')*eps+2**18*rc**(2*S)+16*rc**S
    assert dU<F(11,10**7)
    dA=rc*(2*dL+3*2*(eps+4*rc**(2*S)))
    assert dA<F(25,10**11)
    dmin=F('.0039')
    assert F('.004')-dd>dmin
    assert (F(5,4)*F('.004')+dA)/(F('.004')-dd)<F('1.3')
    assert F('1.3')*dU+dA*64/dmin+80*dd/dmin+2*7*4*rc**S/dmin<F(2,10**5)
    assert F('.0029')/13>F(2,10**5)
    assert F(1,300)-F(2,10**5)>F(1,400)
    # Subcritical circle: positivity gives all complex differences by real bounds.
    assert subcritical_r()==rr
    dy=8*rr**S/F('.03');assert dy<F(4,10**13)
    dd=256*rr**S+5*dy;assert dd<F(23,10**13)
    dU=tail_finite+20*2/F('.23')*dy+2**18*rr**(2*S)+16*rr**S
    assert dU<F(71,10**10)
    dA=rr*(2*dL+3*2*(dy+4*rr**(2*S)));assert dA<F(4,10**11)
    dmin=F('.03')
    assert (F('2.5')*dU+dA*20)/dmin+(F('2.5')*20/dmin)*dd/dmin+2*7*4*rr**S/dmin<F(1,10**6)
    # Outer bound from inherited A7 weighted envelope, 2^-72 denominator.
    assert expupper(F('1.064'))<3
    assert expupper(F(10))<2**15
    assert 4*2**16+3*(64+3)*4*rc**S<2**19
    assert 2**91<2**102
    assert F(1,400)*F('.0019')/(4*F('.25'))>F(1,300000)
    assert F(103,100)**3000/F(300000)>2**91
    print("SHARP_MARKED_TAIL_SCALARS_PASS S=24 cutoff=3000")
if __name__=="__main__":main()
