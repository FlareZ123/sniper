#!/usr/bin/env python3
"""Exact dyadic certificate: the near stationary contact of a complementary
far optimum lies in its own leg's strict normalized half-wedge.
Reuses A26's directed-rounding interval and stable-leg root enclosures.
"""
from collections import Counter
from pentagon_far_cert_agent26 import I,S,iv,rat,rootbox,epsbox,U0,V0,K0
import argparse,time

def check(U,V,Kv,Kw):
    U2=U.sq();V2=V.sq()
    if U2.h<rat(13,5).l:return 'low-u',None,None
    # w decreases in u and v; use the opposite corners.
    wl=(1-I(U.h,U.h)*I(V.h,V.h))/(I(U.h,U.h)+I(V.h,V.h))
    wh=(1-I(U.l,U.l)*I(V.l,V.l))/(I(U.l,U.l)+I(V.l,V.l))
    W=I(wl.l,wh.h).intersect(V0)
    if W is None:return 'w',None,None
    W2=W.sq()
    if ((1+U2)*(1+V2)).h<4*S or ((1+U2)*(1+W2)).h<4*S:
        return 'high-high',None,None
    Kv=rootbox(U2,V2,Kv);Kw=rootbox(U2,W2,Kw)
    if Kv is None or Kw is None:return 'root',None,None
    Ev=epsbox(Kv,V2,W/U);Ew=epsbox(Kw,W2,V/U)
    if Ev is None or Ew is None:return 'extouch',None,None
    a=U*W*(1+Ew);b=U*V*(1+Ev)
    aa=U*W+V*W;bb=U*V+V*W
    Q=1-2/(1+U2)
    uL=I(U.l,U.l);uH=I(U.h,U.h)
    si=I((2*uH/(1+uH.sq())).l,(2*uL/(1+uL.sq())).h)
    da=(V*W-U*W*Ew).intersect(I(0,(V*W).h))
    db=(V*W-U*V*Ev).intersect(I(0,(V*W).h))
    if da is None or db is None:return 'extouch2',None,None
    C2=2*V*W-(V*W).sq()+da*(aa+a+2*Q*bb)+db*(bb+b+2*Q*a)
    if C2.h<=0:return 'degenerate',None,None
    if V.l<=0 or W.l<=0:return 'split',Kv,Kw
    T=(W/V)*((1-V*W)*Ew/V+U-W)/(U+W)
    if T.l<=0:return 'split',Kv,Kw
    # Equivalent formulas for G reduce cancellation.
    G=(a-b*T).intersect(U*W/(U+W)*(2*W+(U+W)*Ew-(U-W)*Ev-(1+Ev)*(1-V*W)*Ew/V))
    if G is None:return 'inconsistent',None,None
    if G.h<=0:return 'nonconvex',None,None
    G=G.intersect(I(0,G.h))
    r=si/(T+Q)
    co=1/(1+r.sq()).sqrt()
    sn=r*co
    J=G*sn
    # Y is positive and |AB|^2=1-C2.
    ys=(1-C2-J.sq()).intersect(I(0,S))
    if ys is None:return 'projection',None,None
    Y=ys.sqrt()
    if Y is None:return 'projection',None,None
    delta=((C2+J.sq())/(1+Y)).intersect(1-Y)
    if delta is None:return 'inconsistent',None,None
    # z_star^2=2/[(1+co)G]-1; P=J z_star.
    D=2/(1+co)-G
    if D.h<=0:return 'cone-empty',None,None
    D=D.intersect(I(0,D.h))
    P=sn*(G*D).sqrt()
    if (P-delta).h<=0:return 'cone-empty',None,None
    # At z_star the stationary left side is parallel to OA.  Both
    # normalized oblique components have their worst values there.
    eta=sn*(P-delta).intersect(I(0,(P-delta).h))/si
    # m=h/z_star=sn/(1+co)*sqrt(G/D).
    if D.l<=0:return 'split',Kv,Kw
    m=sn/(1+co)*(G/D).sqrt()
    # xi=a-m-T*eta. Certify the stronger separate half bounds.
    if (a/2-m-T*eta).l>0 and (b/2-eta).l>0:
        return 'proved',Kv,Kw
    return 'split',Kv,Kw

def run(maxdepth=48,report=10000,limit=None):
    stack=[(U0,V0,K0,K0,0)];count=Counter();deep=0;n=0;t=time.monotonic()
    while stack:
        U,V,Kv,Kw,depth=stack.pop();n+=1;deep=max(depth,deep)
        status,k1,k2=check(U,V,Kv,Kw);count[status]+=1
        if status=='split':
            if depth>=maxdepth:
                raise RuntimeError(f'unresolved: depth={depth}; u={U}; v={V}; kv={k1}; kw={k2}')
            if U.h-U.l>=2*(V.h-V.l):
                for a in U.split():stack.append((a,V,k1,k2,depth+1))
            else:
                for b in V.split():stack.append((U,b,k1,k2,depth+1))
        if n%report==0:
            print('boxes',n,'pending',len(stack),'depth',deep,'counts',dict(count),'seconds',round(time.monotonic()-t,1),flush=True)
        if limit and n>=limit:return False,n,deep,count
    assert n==2*count['split']+1
    print('CERTIFIED',n,'boxes',deep,'maxdepth',dict(count),'seconds',round(time.monotonic()-t,1),flush=True)
    return True,n,deep,count

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--maxdepth',type=int,default=48);p.add_argument('--report',type=int,default=10000);p.add_argument('--limit',type=int)
    args=p.parse_args();ok,*_=run(args.maxdepth,args.report,args.limit)
    if not ok:raise SystemExit(2)
