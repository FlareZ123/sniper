#!/usr/bin/env python3
"""Exact scalar bounds for the strengthened marked tail s>=15.
Imports only the rational arithmetic and majorants of the cap-24 certificate.
The contour mesh is the independently passed saturated 11/10 cover.
"""
from fractions import Fraction as F
from sharp_marked_tail_agent37 import expupper, majorants, c_tail

def explower(x,N=24):
    z=F(1);ss=z
    for k in range(1,N+1):z*=x/k;ss+=z
    return ss

def main(S=15):
    r=F('.241'); R=F('.26'); rho0=F('.23868');rho1=F('.23869')
    tlo=F('.55418');thi=F('.55421'); h=F('.3'); u0=F('.48')
    Ylo=F('1.67');Yhi=F('1.83')
    # Saturated real cut trap inherited: .48<u<=tau<.56, 0<v<.3,
    # x<=.263; E'<=.54. Improved Y, p and real cut jump estimates.
    assert F(1,thi)* (1-(thi-u0))>Ylo
    assert expupper(F('.54')*F('.025'))/tlo<Yhi
    c=F('.81');gamma=F('1.45')
    assert F('.263')*(1/(2*u0*u0)+1/(2*tlo))<c
    assert 1/(3*u0*u0)<gamma
    assert (c/rho0+F('.54')*c)/(1-F('.54')*c*h*h)<4
    assert F('.54')*c+gamma/(1-gamma*h*h)<F('2.2')
    # v^2 <= 6.2*(x-rho) from the modulus lower bound.
    # d<=min(.08,2.2 v^2); use d^2<=2.2*.08*v^2.
    losscoef=(1/(2*tlo*tlo*(1-F('.08')/tlo))+1/(2*tlo))*F('2.2')*F('.08')
    poscoef=(1-h*h/(2*thi*thi))/(2*thi*thi)+Ylo*(F(1,2)-h*h/24)
    assert poscoef-losscoef>F('1.7')
    assert (1/rho0+F('.72')+F('.54')/(tlo*(1-F('.54')*F('.025'))))/(poscoef-losscoef)<F('6.2')
    # Use v<.1 for x<=.24; in that region Y<=1.805*exp(.54*.00132).
    assert 2*F('.263')/(1-F('.263'))<F('.72')
    assert F('6.2')*(F('.24')-rho0)<F('.1')**2
    assert F(1,tlo)*expupper(F('.54')*(F('.24')-rho0))<F('1.807')
    assert ((F('1.807')-1-rho0)**2+(F('1.807')/10)**2)<(F('2.59')*rho0)**2
    assert F('2.59')+2*(F('.00002')+4*r**(2*S))/rho0<F('2.6')
    # Numerator P,W of A*conj(den), alpha=Y*sin(v)/x.
    # p<=1+4v^2, Yu>=1-gamma*v^2, p>=Yu.
    def Plo(v,Y): return -4*gamma*v*v+(2-2*gamma*v*v)*(F(1,2)-v*v/24)+Y*(1-v*v/6)
    W=4+gamma+Yhi*F('4.5')
    assert W<F('13.7')
    assert Yhi*gamma<F('2.66')
    assert Ylo/F('.263')*(1-h*h/6)>F('6.25')
    assert Yhi*h/rho0<F('2.31')
    assert Plo(h,Ylo)>F('1.98')
    assert Plo(F('.16'),Ylo)>F('2.46')
    assert (F('2.46')*F('6.25')-F('13.7'))/2>F('.83')
    # tan(alpha)/alpha >= 1.5 for alpha>=1 below pi/2:
    # tan(1) >= (1-1/6)/(1-1/2+1/24)>1.5, increasing ratio by convexity.
    assert F(5,6)/F(13,24)>F('1.5')
    assert (F('1.98')-F('13.7')/(F('1.5')*F('6.25')))*F(5,6)>F('.42')
    # sin(alpha)>=.7 on [pi/2,2.31], using sin(pi-alpha) and pi>3.14.
    assert F('.83')-F('.83')**3/6>F('.7')
    assert F('1.98')*F('.7')-F('2.66')*h>F('.58')
    assert F('.42')>F('.83')*h and F('.58')>F('.83')*h
    assert (1+Yhi+gamma*h)**2<11
    assert (Ylo*(1-h*h/2)-1-F('.263'))/F('.263')>F('1.24')
    assert explower(F('1.24'))>F('3.4')
    assert F('.83')*F('3.4')/11>F('.25')
    # Sharper jump for v<=.05, and for v<=.1.
    for vmax,Ymin,xmax,alow,Pmin,cosmin,den2,Mmin,jump in [
      (F('.05'),F('1.79'),F('.241'),F('7.42'),F('2.76'),F('.92'),F('8.5'),F('9.5'),F('6')),
      (F('.1'),F('1.76'),F('.247'),F('7.1'),F('2.68'),F('.70'),F('8.9'),F('7.5'),F('3'))]:
        assert F(1,thi)*(1-F('2.2')*vmax*vmax)>Ymin
        assert rho1+c*vmax*vmax<xmax
        assert Ymin/xmax*(1-vmax*vmax/6)>alow
        assert Plo(vmax,Ymin)>Pmin
        assert 1-(Yhi*vmax/rho0)**2/2>cosmin
        assert (1+Yhi+gamma*vmax)**2<den2
        e=(Ymin*(1-vmax*vmax/2)-1-xmax)/xmax
        assert explower(e)>Mmin
        assert (Pmin*alow-F('13.7'))*cosmin*Mmin/den2>jump
    # General real-cut ratio bound and two regional denominator lower bounds.
    assert Ylo*(1-h*h/2)>F('1.59')
    assert (1+4*h+4*h*h)/F('1.59')<F('1.62')
    assert (1+4*F('.1')+4*F('.1')**2)/F('1.59')<F('1.25')
    assert rho0*F('.005')**2>c*F('.0027')**2
    assert F('1.59')*F('.0027')>F('.004')
    assert F('.24')-rho1>c*F('.04')**2
    assert F('1.59')*F('.04')>F('.06')
    assert F('.0019')>c*F('.048')**2
    # c_tail is exact envelope for singleton-removed group coefficients.
    Mloc,Tloc=c_tail(r,F('2.6'),S)
    Mfar,Tfar=c_tail(R,F('3.6'),S)
    Mglobal,_=c_tail(R,F('3.4'),S)
    Mouter,_=c_tail(R,F('5.3'),S)
    assert Mloc<20 and Mfar<64 and Mglobal<64 and Mouter<512
    assert Tloc<F('.000036') and Tfar<F('.00195')
    # Global absolute group envelope: at |y|<=2/3+.00002, |x|<=R.
    assert R*R<F(3,40)
    assert 3*R**2/(4*(1-R))<F('.072') and R**2/(1-R)<F('.1')
    assert expupper(F(2,3)+F('.00002')+F('.072'))<F('2.1')
    assert R*(1+F('3.4'))>F('1.1')
    assert expupper(F('1.2'))<4
    # General bounds at critical and cut: g and gy perturbations, G_yy at local.
    for rr,M,ff,g,gy in [(r,20,F('1.85'),8,64),(R,64,F('2.1'),32,256)]:
        assert rr/(1-rr)*M+64*rr**S<g
        assert ff*M/(1-rr)+256*rr**S<gy
    assert 20/(1-r)*(F('1.85')+F('1.85')**2/r)+1024*r**S<600
    # Local critical box validity, same analytic inequalities as cap-24 proof.
    ell=F('.02')+F('.001')/2+4*r**(2*S)
    assert ell<F('.021')
    fd=F('1.805')*expupper(ell)*ell
    assert (F('1.805')-1-rho0+fd+F('.001'))/(rho0-F('.001'))<F('2.6')
    assert F('1.805')+fd<F('1.85')
    X,XX,XY,YY,YYY=majorants(F('.251'),F('.62'))
    assert X<8 and XX<32 and XY<10 and YY<5 and YYY<20
    assert majorants(R,F('.668'))[3]<6
    # Critical fixed-Jacobian contraction and local t chart.
    g=8*r**S;gy=64*r**S;eta=9*gy
    gx=2000*g;gyy=600*r**S;gxy=200000*g
    assert 4*gy<eta/2 and eta<F('.000001')
    assert 4*(2*max(gx,gy,gxy,gyy)+10000*eta)<F(1,2)
    t=F('.01');ur=F('.9')
    rem=32*F('.25')**2*t*t/2+10*F('.25')*t*ur+20*t*ur**3/6
    assert rem<F('2.7')*F('.05')*(2*F('.6')-F('.05'))/2
    assert F('2.7')*(F('.6')-F('.1'))-10*F('.25')*t-20*t*ur**2/2>1
    kd=8*eta+F('.25')*(gx+74*eta)+ur**2/2*(gyy+1020*eta)
    du=2*kd
    assert kd+5*du**2/2<du
    dx=2*eta;dy=eta+t*du
    dd=gy+5*dy+10*dx
    dF=2*(dy+dx/2+4*r**(2*S))
    dL=40*eta
    dA=dL*F('.25')*2+3*dx*2+3*F('.25')*dF
    dU=Tloc+40000*dx+2000*dy+2**18*r**(2*S)+16*r**S
    ell=t*ur+F('.25')*t*t/2
    Amax=t*t+(1+t*t)*expupper(ell)*ell
    assert Amax<F('.011')
    dmin=t-dd
    assert dmin>F('.0099')
    err=(Amax+dA)*dU/dmin+dA*20/dmin+(Amax*20/t)*dd/dmin+2*7*4*r**S/dmin
    assert err<F('.008') and 200*err<3
    # Global Rouché at saturated roots outside |x-rho|<4e-6.
    eg=F('.00015');gg=32*R**S;ggy=256*R**S
    assert gg+6*eg*eg/2<F('.001')*eg
    assert rho0*F('.005')**2>F('.000004')
    assert rho0*t*t-eta>F('.000004')
    # Glue at x=rho*(1-.005^2), t_lambda differs from t_infty.
    dt=eta/(rho0*F('.009'))
    assert dt<F('.001')
    assert eta+F('.005')*du+dt*(ur+F('.006')*13+du)<eg
    # Real-cut refinement: full root disk contained in global disk.
    # Near x<=.24: improve on coarse global bound using V1<2.6.
    for rr,MM,TT,gg,ggy,den,ratio,YY,eps,jlow in [
      (r,20,Tloc,8*r**S,64*r**S,F('.004'),F('1.25'),5,F('.00000015'),F('.0162')),
      (R,64,Tfar,32*R**S,256*R**S,F('.06'),F('1.62'),6,F('.00000018'),F('.01'))]:
        assert eps<eg
        assert gg+YY*eps*eps/2<den*eps
        dd=ggy+YY*eps;dm=den-dd
        assert dm>0
        # F derivative on line segment is <2; E error bounded by 4 rr^(2s).
        dU=TT+MM*2/rho0*eps+2**18*rr**(2*S)+16*rr**S
        dA=rr*(2*dL+6*(eps+4*rr**(2*S)))
        err=(ratio*den+dA)/dm*dU+dA*MM/dm+ratio*MM*dd/dm+2*7*4*rr**S/dm
        print("cut error",float(err), "jump bound",float(jlow),flush=True)
        assert err<jlow
        if rr==R:assert err<F('.008')
    # The cut V1 bounds for the far region: Y<=1.83, v<=.3.
    assert ((Yhi-1-rho0)**2+(Yhi*h)**2)<(F('3.59')*rho0)**2
    assert F('3.59')+2*(eg+4*R**(2*S))/rho0<F('3.6')
    assert Yhi*expupper(eg+4*R**(2*S))<2
    # Outer bound on D: x>=.262, |F-1|<1.1, |F|<2.1.
    assert (F('1.1')+R)/F('.262')<F('5.3')
    den=F('.001')-ggy-6*eg
    assert den>0
    assert ((1+3*R*F('2.1'))*(Mouter+16*R**S)+F('2.1')*7*4*R**S)/den<2**22
    # Central cut interval jump > .25*.048 - .008 = .004.
    assert F('.004')*F('.0019')/(4*F('.25'))>F(1,150000)
    assert (F('1.1')*(rho0-F('.0000002'))-F(1,2**70))/(rho1+F('.004')+F('.0000002'))>F('1.08')
    assert F('1.08')**400/F(150000)>2**22
    print("SHARPER_MARKED_TAIL_SCALARS_PASS S=15 cutoff=400")

if __name__=="__main__":
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 17)
