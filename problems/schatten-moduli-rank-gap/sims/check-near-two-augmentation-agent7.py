#!/usr/bin/env python3
"""High-precision diagnostic only: fixed 3D and 4D Gram lower witnesses.
Requires mpmath. The analytic proof does not depend on these numerics.
"""
import mpmath as mp
for pstr in ['1.8','1.9','1.95','1.98','1.99','1.995','1.999']:
    mp.mp.dps=max(100,int(8/(2-float(pstr))))
    p=mp.mpf(pstr); q=p/(2-p); r=p/(p-1)
    kap=mp.sqrt(2)-1; xs=1/kap
    x=mp.findroot(lambda x: 1/(2*(1+x))+x**(q-1)/(2*(1+x**q))-x**(p-1)/(1+x**p),(xs*mp.mpf('.9'),xs*mp.mpf('1.1')))
    g=((1+x**-1)/(1+x**-q))**(1/(q-1)); a=g/x; eta=a**q
    dp=((g**q+eta)/(g**p+a**p))**(1/p)
    deltap=2*x**q/((x**p+1)**(1/p)*(x**q+1)**(1+2/r))
    def gap(b1,b2):
        vv=b1+b2; U=eta*mp.sqrt(vv)
        tr=a+eta*b1; det=a*eta*b1-U**2
        e1=(tr+mp.sqrt(tr**2-4*det))/2;e2=det/e1
        ratio=((g**q+(a*eta+eta**2*vv*(2+b1))**(p/2))/(g**p+e1**p+e2**p+(eta*b2)**p))**(1/p)
        return (ratio-dp)/deltap**r,(ratio-dp)/eta**2
    c3=gap(kap/(2-kap),mp.mpf(0));c4=gap((3*mp.sqrt(2)-2)/7,(3-mp.sqrt(2))/7)
    print(pstr,'3D',mp.nstr(c3[0],14),mp.nstr(c3[1],14),'4D',mp.nstr(c4[0],14),mp.nstr(c4[1],14))
T=mp.sqrt((1+mp.sqrt(2))/2)
for C in [1/(2*(2-kap)),(5+3*mp.sqrt(2))/14]:
    print('limit',mp.nstr(C/(4*kap**2*T),14),mp.nstr(C/(2*T*(1+kap**2)),14))
