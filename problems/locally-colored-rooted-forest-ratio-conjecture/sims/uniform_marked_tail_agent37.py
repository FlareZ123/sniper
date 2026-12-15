#!/usr/bin/env python3
"""Strengthened saturated mesh and scalar certificate for the marked cap tail.
See marked-tail-effective-agent37.md. No floating-point acceptance decisions.
"""
from near_saturation_agent37 import *
from universal_cut_extension_agent37 import expupper

def strengthened_mesh(s,crit):
    R=mullo(crit.r0,lo(Fraction(11,10)))
    skiprad=crit.rloc-crit.re-4
    cut_start=crit.r0+skiprad
    ca=crit.r0+lo(Fraction(1,500));cb=crit.r0+lo(Fraction(1,250))
    assert crit.rloc>=lo(Fraction(1,10000))
    assert crit.rhi+crit.rloc<R and crit.re<skiprad and cut_start<ca<cb<R
    qa=(crit.qlo+crit.qhi)//2
    q=Ball(qa,0,max(qa-crit.qlo,crit.qhi-qa))
    J=hi(Fraction(1,1000));D0=hi(Fraction(1,1000))
    stack=[Cell(-R,R,0,R,0)];leaves=[];nt=0;dmin=None;ymax=0
    alld=None;allj=None
    started=time.monotonic()
    while stack:
        c=stack.pop();nt+=1
        if c.minrad2()>R*R:continue
        if c.maxdist2(crit.r0,0)<skiprad*skiprad:
            c.local=True;leaves.append(c);continue
        ok,yf=validate_cell(s,c,crit,R,cut_start,ca,cb,J,None)
        d=None;j=None
        if ok:
            d=boundary_den(s,c)
            if d<D0:ok=False
        if ok and c.y0==0 and c.x1>=cut_start and c.x0<=R:
            l=max(c.x0,cut_start);h=min(c.x1,R)
            if l<=h:
                j=cut_jump(s,c,l,h,q)
                if j is None or j<J:ok=False
        if ok:
            leaves.append(c);alld=d if alld is None else min(alld,d)
            if j is not None:allj=j if allj is None else min(allj,j)
            if c.maxdist2()>=R*R:
                dmin=d if dmin is None else min(dmin,d)
                ymax=max(ymax,hypothei(c.a,c.b)+c.inner)
        else:
            assert c.depth<24,("marked tail mesh",c,yf)
            stack.extend(reversed(c.split()))
    assert alld is not None and alld>=D0 and allj is not None and allj>=J
    assert dmin is not None and dmin>0 and ymax<lo(Fraction(3,5))
    assert all(c.maxdist2()<R*R for c in leaves if c.local)
    glue(s,crit,R,leaves)
    S=expup(ymax+majorants(R,0)['B'])
    rr=mulhi(R,R)
    Etail=divhi(6*rr,mullo(Q-6*rr,Q-R))
    M=expup(divhi(S+Q+R,R)+Etail)
    D=divhi(mulhi(M,Q+mulhi(divhi(R,crit.qlo),S)),dmin)
    assert D+Q<(1<<22)*Q
    print("MARKED_MESH_PASS",len(leaves),nt,"min_den",alld/Q,
          "min_jump",allj/Q,"outer_bound",D/Q,"Ymax",ymax/Q,
          "sec",time.monotonic()-started,flush=True)
    return R,ca,cb

def scalar_tail(crit,R,ca,cb):
    f=Fraction
    r=f(27,100);R1=f(263,1000);h=f(3,10);u=f(12,25)
    tlo=f(11,20);thi=f(14,25);w=f(1,40)
    assert f(R,Q)<R1 and f(R-crit.rlo,Q)<w and f(R,crit.rlo)<f(1101,1000)
    assert f(crit.rlo,Q)>f(23,100)
    assert tlo<f(crit.tlo,Q)<f(crit.thi,Q)<thi
    assert 3*R1**2/(4*(1-R1))<f(71,1000)
    assert 3*R1/(2*(1-R1))<f(54,100)
    assert f(101,1000)+2*R1/(1-R1)*w<f(12,100)
    assert (h/u)**2<f(5,12) and 1/(4*thi*thi)>f(1,6)
    assert u*expupper(u+f(71,1000))<1-h*h/(3*u*u)
    Ylo=f(31,20)
    assert (1-h*h/(3*u*u))/thi>Ylo
    d=thi-u;db=f(54,100)*w
    loss=d*d/(2*tlo*tlo*(1-d/tlo))+d*d/(2*tlo)+db/(tlo*(1-db))
    z2=(h/thi)**2
    assert (z2-z2*z2/2)/2+Ylo*(h*h/2-h**4/24)-loss>f(12,100)
    assert thi**2+h*h<f(2,3)**2
    assert 6*r*r<f(1,2) and r*r<f(3,40)
    assert 2*r*r/(1-r)<1
    assert 3*r*r/(4*(1-r))<f(3,40)
    assert r*r/(1-r)<f(1,10)
    assert expupper(f(11,10)+f(3,40))<4
    assert 2*(2*r)**2/(1-2*r)<2
    assert expupper(f(8))<2**12 and expupper(f(4))<2**6
    assert r*(2**13+2**9)<2**20
    assert 6/(1-6*r*r)<11 and (3+r)/f(22,100)<15
    assert 30+11*(2*r)**2/(2*(1-2*r))<34
    assert expupper(f(34),N=90)<2**52
    assert 15+11*r*r/(1-r)<17 and expupper(f(17),N=60)<2**25
    assert 4/f(22,100)+2/(1-r)<2**6
    assert 2**52+2**31+2**8<2**54
    assert 4/f(23,100)<2**5
    # Uniform derivative majorants and local square-root chart.
    M=majorants(hi(f(251,1000)),hi(f(62,100)))
    assert M['XX']<32*Q and M['XY']<10*Q and M['YYY']<20*Q and M['YY']<5*Q
    M=majorants(hi(f(27,100)),hi(f(7,10)))
    assert M['YY']<16*Q
    assert thi/f(23,100)+f(51,100)+thi*f(68,100)<f(7,2)
    assert 1+1/thi>f(27,10) and 1+1/tlo<3
    assert 2*tlo/(1+1/tlo)>f(3,5)**2
    assert 2*f(1,4)*f(7,2)/(1+1/thi)<f(4,5)**2
    t=f(1,100);ur=f(9,10);a0=f(3,5);b0=f(27,10)
    rem=32*f(1,4)**2*t*t/2+10*f(1,4)*t*ur+20*t*ur**3/6
    assert rem<f(1,20)
    assert b0*f(1,20)*(2*a0-f(1,20))/2>rem
    assert b0*(a0-f(1,10))-10*f(1,4)*t-20*t*ur*ur/2>1
    assert f(11,5)-32*f(1,5000)/2-10*f(3,50)>f(9,10)**2*(f(3,2)+20*f(3,50)/6)
    assert (b0-20*f(3,50)/2)*f(9,10)-10*f(1,70)>1
    assert f(1,5000)<f(1,70)**2
    assert f(23,100)*f(1,200)**2>f(1,1000000)
    # Dyadic perturbation margins for s>=150.
    S=150;eta=f(1,2**120);eps=f(1,2**90);ueps=f(1,2**95)
    g=f(2)**(20-S);gy=f(2)**(25-S);g3=f(2)**(50-S)
    assert 4*gy<eta/2 and 4*(g3+2**42*eta)<f(1,2)
    assert g+2**40*eps**2/2<eps/2**10
    assert g+32*eta<t*t/2**100
    assert f(1,2**100)+2**40*ueps**2/2<ueps
    assert eta+t*ueps<f(1,2**100)
    assert gy+16*eps<f(1,2**85)
    assert f(1,2**85)<f(1,2**11)
    assert 2**30*eps+f(2)**(54-S)<f(1,2**59)
    assert 4*(eps+f(2)**(-S))<f(1,2**87)
    assert 2**10*eta<f(1,2**109)
    assert 8*f(1,2**59)+2**25*f(1,2**86)+f(2)**(11-S)<f(1,2**55)
    assert 2**11*f(1,2**55)+2**(28+21)*f(1,2**85)<f(1,2**35)
    assert 2**8*f(1,2**58)+2**(28+15)*f(1,2**60)<f(1,2**16)
    assert 200*f(1,2**16)<f(1,26)
    assert f(cb-ca,Q)>f(19,10000) and f(cb,Q)<f(1,4)
    assert f(1,2000)*f(19,10000)/(4*f(1,4))>f(1,2000000)
    assert f(R,cb)**380/f(2000000)>2**22
    a,b=universal(380)
    for k in range(1,381):
        assert (1000*a[k]-2322*b[k-1])*23**k*2**34>1000*100**k,k
    print("MARKED_TAIL_SCALARS_PASS S=150 k=380",flush=True)

if __name__=="__main__":
    s=Series(None,tail=False);crit=critical_cert(s);local_sign(crit)
    R,ca,cb=strengthened_mesh(s,crit)
    scalar_tail(crit,R,ca,cb)
    print("MARKED_TAIL_PASS",flush=True)
