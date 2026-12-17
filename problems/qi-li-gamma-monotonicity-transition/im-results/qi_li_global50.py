#!/usr/bin/env python3
"""Exact certificate of the full two-critical-point Qi--Li phase diagram.
Uses the independently proved fixed-point analytic enclosures in qi_li_contact50.
The normalized zero test extends continuously to tau=infinity (z=0).
"""
from qi_li_contact50 import *

@lru_cache(maxsize=131072)
def wpoint(v):
    # W(z)=log(1+z)/z, W(0)=1, strictly decreasing for z>=0.
    if v == 0: return Box.of(1)
    assert v>0
    return logpoint(S+v)/Box(v)

def wbox(z):
    a,b=wpoint(z.hi),wpoint(z.lo)
    return Box(a.lo,b.hi)

def zero_and_slope(x,z):
    L,P,P1,_=gamma_box(x)
    h=x*(x-1); a=1+z
    # F=h*G/z, K=h^2*(1+z)^2*(P' D_x-P D_xx)/z.
    # K has the sign of G_x on the zero set G=0 for z>0.
    Fz=h*P*wbox(z)-L*(2*x-1-z)/a
    K=P1*h*(2*x-1-z)*a-P*(2*h*a+z*(a*a-4*x*x))
    return Fz,K

def region(a,b,sgn):
    # z<=x-1 when tau>=0; discard cells strictly outside that domain.
    todo=[(a*S,b*S,0,(b-1)*S,0)];n=0;counts=[0,0,0];maxd=0;least=None
    while todo:
        l,h,p,q,d=todo.pop();maxd=max(maxd,d)
        if p>h-S:
            counts[0]+=1;n+=1;continue
        x=Box(l,h);z=Box(p,min(q,h-S));fz,k=zero_and_slope(x,z)
        if fz.lo>0 or fz.hi<0:
            counts[1]+=1;n+=1;continue
        v=k if sgn>0 else -k
        if v.lo>0:
            counts[2]+=1;n+=1;least=v.lo if least is None else min(least,v.lo);continue
        assert d<48 and (l<h or p<q),(a,b,l,h,p,q,d,fz.lo,fz.hi,k.lo,k.hi)
        # Split along the coordinate with the larger relative width.
        if (h-l)*(1*S+(p+q)//2) >= (q-p)*(l+h)//2:
            m=(l+h)//2;assert l<m<h;todo.extend(((l,m,p,q,d+1),(m,h,p,q,d+1)))
        else:
            m=(p+q)//2;assert p<m<q;todo.extend(((l,h,p,m,d+1),(l,h,m,q,d+1)))
    print(f'REGION [{a},{b}] slope {sgn:+d}: {n} cells, outside/no-zero/slope={counts}, depth={maxd}, least slope lower={least}',flush=True)
    return n

def central_negative(t):
    todo=[(8*S,10*S,0)];n=0;least=None
    while todo:
        l,h,d=todo.pop();x=Box(l,h);J=jet(x,t);y=J[0]
        if y.hi>=0:
            m=(l+h)//2;y=jet(Box(m),t)[0]+J[1]*Box(l-m,h-m)
        if y.hi<0:
            n+=1;least=y.hi if least is None else max(least,y.hi)
        else:
            assert d<24 and l<h
            m=(l+h)//2;todo.extend(((l,m,d+1),(m,h,d+1)))
    print(f'CENTRAL NEGATIVE tau={t.lo//S}: {n} cells, maximum upper={least}',flush=True)
    return n

def convex_wide(t1):
    n=0;least=None;maxd=0
    for j in range((t1-212)*16):
        t=Box.hull(212+F(j,16),212+F(j+1,16));todo=[(8*S,10*S,0)]
        while todo:
            l,h,d=todo.pop();maxd=max(maxd,d);v=jet(Box(l,h),t)[2]
            if v.lo>0:
                n+=1;least=v.lo if least is None else min(least,v.lo)
            else:
                assert d<24 and l<h,(j,l,h,v.lo,v.hi)
                m=(l+h)//2;todo.extend(((l,m,d+1),(m,h,d+1)))
    print(f'WIDE CONVEX [8,10]x[212,{t1}]: {n} cells, max depth={maxd}, minimum lower={least}',flush=True)
    return n

# Exact endpoint brackets for large-parameter asymptotic constants.
AL=F('5.595973171937641846852430843695')
AH=F('5.595973171937641846852430843696')
BL=F('201.797991411321304775566950343')
BH=F('201.797991411321304775566950346')
CL=F('0.255000974915975265774917852296')
CH=F('0.255000974915975265774917852297')

def asymptotic_constants():
    z=Box.of(0)
    fa,_=zero_and_slope(Box.of(AL),z);fb,_=zero_and_slope(Box.of(AH),z)
    assert fa.lo>0 and fb.hi<0
    x=Box.hull(AL,AH);L,P,P1,_=gamma_box(x);h=x*(x-1)
    fx=h*P1-2*L;assert fx.hi<0
    b=-h*L*(x+F(1,2))/fx
    assert b.low()>BL and b.high()<BH,(b.low(),b.high())
    def H(c):return log(1+1/c)-2/(1+c)
    hc=H(Box.of(CL));hd=H(Box.of(CH));assert hc.lo>0 and hd.hi<0
    print('LOWER ROOT LIMIT:',AL,AH,flush=True)
    print('LOWER FIRST CORRECTION:',BL,BH,flush=True)
    print('UPPER SCALE c:',CL,CH,flush=True)
    print('ASYMPTOTIC grid margins:',fa.lo,fb.hi,b.lo,b.hi,hc.lo,hd.hi,flush=True)

if __name__=='__main__':
    # x>=64 analytic tail, proved in companion manuscript.
    region(2,8,-1);region(10,64,1)
    central_negative(Box.of(220));convex_wide(220);asymptotic_constants()
    print('PASS: full critical-point phase diagram',flush=True)
