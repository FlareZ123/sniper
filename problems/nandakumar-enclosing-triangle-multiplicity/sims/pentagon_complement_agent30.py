#!/usr/bin/env python3
'''Exact outward-rounded enclosure of the external-peak residual.
The inherited dyadic arithmetic and leg-root predicates are imported from A26.
All geometric decision predicates use integer arithmetic only.
'''
from pentagon_far_cert_agent26 import I,S,iv,rat,rootbox,epsbox,K0,U0,V0
from collections import Counter
from dataclasses import dataclass
from math import isqrt
import argparse,time

@dataclass
class Frame:
    J:I; H:I; CJ:I; C:I; Y:I; X:I; delta:I; cone:I

# Frame on AW, reflected for BW. D=1-|AB|^2 is supplied once.
def frame(U,V,W,Ev,Ew,a,b,Q,si,D):
    if V.l<=0 or W.l<=0:return None
    T=(W/V)*((1-V*W)*Ew/V+U-W)/(U+W)
    if T.l<=0:return None
    G=(a-b*T).intersect(U*W/(U+W)*(2*W+(U+W)*Ew-(U-W)*Ev-(1+Ev)*(1-V*W)*Ew/V))
    if G is None or G.h<=0:return False
    G=G.intersect(I(0,G.h))
    r=si/(T+Q)
    co=1/(1+r.sq()).sqrt();sn=1/(1+(1/r).sq()).sqrt()
    J=G*sn;H=a*sn;CJ=G*co;X=a*co;C=1/r
    Ys=(1-D-J.sq()).intersect(I(0,S))
    if Ys is None:return False
    Y=Ys.sqrt();delta=((D+J.sq())/(1+Y)).intersect(1-Y)
    if delta is None:return False
    if H.l<=0:return None
    cone=r/((1+r.sq()).sqrt()+1)
    return Frame(J,H,CJ,C,Y,X,delta,cone)

# P(z)>0 iff the required unweighted left height at the semiperimeter-one
# zero exceeds the stationary left height, provided the cone factor >0.
# P(z) is scaled by J and has no division by small J.
def gap(F,z):
    x=F.J*(1+z.sq())/2
    return 2*z*F.delta*(1+x.sq())-F.J*(1+3*z.sq()-x.sq()*(1-z.sq())-F.CJ*(1+z.sq()).sq())

def cone_factor(F,z):
    x=F.J*(1+z.sq())/2
    return 1-x.sq()-F.CJ*(1+z.sq())

def farroot(F,E,previous=None):
    if previous is False:return False
    # p^2/J=2*x^3*(1+y^2)/(1+x^2)^2<1 for x<5/8,y<1.
    # p>=H*epsilon/(1+epsilon), so this is a necessary positive J bound.
    pmin=F.H*(E/(1+E))
    if F.J.h<pmin.sq().l:return False
    J=F.J.intersect(I(pmin.sq().l,F.J.h))
    if J is None:return False
    if J.l<=0:return None
    F=Frame(J,F.H,F.CJ,F.C,F.Y,F.X,F.delta,F.cone)
    # z=1/y>1 (A26 theorem). For all possible roots, x<cone.
    zs=2*F.cone/F.J-1
    if zs.h<=0:return False
    zs=zs.intersect(I(0,zs.h))
    if zs is None or zs.h<=S:return False
    hi=zs.sqrt().h;lo=S
    if previous is not None:
        lo=max(lo,previous.l);hi=min(hi,previous.h)
    if lo>hi:return False
    # F_required is increasing on cone (D<4, x<5/8,z>=1).
    # Lower predicate requires all instances within cone; upper is safe
    # also beyond the cone since then the candidate is already below m.
    # Fast exact sign evaluation at dyadic m/S.  P/J is monotone
    # in R and L; its A=J^2/4 coefficient has the sign of 2*z*R+1-z^2.
    # Clearing S^7 makes the sign comparisons entirely integer based.
    R=F.delta/F.J;A=F.J.sq()/4;L=F.CJ
    S2=S*S;S5=S**5
    def low(m):
        m2=m*m;k=S2+m2;kk=k*k
        if S5-A.h*kk-L.h*k*S2<=0:return False
        bracket=2*m*R.l+S2-m2
        return (2*m*R.l-S2-3*m2)*S5+(A.l if bracket>=0 else A.h)*kk*bracket+L.l*kk*S2>0
    def high(m):
        m2=m*m;k=S2+m2;kk=k*k
        if S5-A.l*kk-L.l*k*S2<=0:return True
        bracket=2*m*R.h+S2-m2
        return (2*m*R.h-S2-3*m2)*S5+(A.h if bracket>=0 else A.l)*kk*bracket+L.h*kk*S2<0
    if high(lo):return False
    l,h=lo,hi
    for _ in range(22):
        if h-l<=S//(1<<24):break
        m=(l+h)//2
        if low(m):l=m
        else:h=m
    lo=l
    l,h=lo,hi
    for _ in range(22):
        if h-l<=S//(1<<24):break
        m=(l+h)//2
        if high(m):h=m
        else:l=m
    if lo>h:return False
    Z=I(lo,h);x=(F.J*(1+Z.sq())/2).intersect(I(0,F.cone.h))
    if x is None:return False
    y=1/Z
    p=2*y*x.sq()/(1+x.sq());d=p/F.H
    return Z,x,y,d

# Test if no double on left with high D on the truncation C.
# d2=(b-b0)/b from opposite singleton. At z0, P>0 and K<0.
def double_excluded(F,d2):
    # Try a fixed rational separator, then a short list of others. For
    # each threshold the whole interval [1,z0] lies inside the cone.
    for n,m in [(6,5),(5,4),(7,6),(4,3),(3,2),(8,5),(2,1)]:
        z=rat(n,m)
        if cone_factor(F,z).l<=0 or gap(F,z).l<=0:continue
        x=F.J*(1+z.sq())/2
        # K = F_{B0} - 2*delta + 2*J*z; expand to avoid Y+delta.
        # H_{B0}=J+d2(H-J); X_{B0}=Y-d2(Y-X).
        K=F.J*(-2+2/(1+z.sq())-F.J*x+2*F.J*z)+d2*(2*F.J*(F.Y-F.X)+(F.H-F.J)*(2/(1+z.sq())-F.J*x))
        if K.h<0:return True
    return False

# For all-singleton pattern, d1,d2 are fractional cut depths.
# p,q are heights of B,A above B0A0; Delta positive chord projection.
def trunc_geom(a,b,Q,si,D,d1,d2):
    A0=a*(1-d1);B0=b*(1-d2)
    L2=A0.sq()+B0.sq()+2*Q*A0*B0
    if L2.l<=0:return None
    L=L2.sqrt()
    p=b*d2*A0*si/L # signed B height
    q=a*d1*B0*si/L
    # Both dot-product and nonnegative square identities are exact.
    Delta=(a*A0+b*B0+Q*(a*B0+b*A0))/L
    chord=(1-D).intersect(I(0,S))
    if chord is None:return False
    ww=q-p
    DD=(chord-ww.sq()).intersect(I(0,S))
    if DD is None:return False
    Delta=Delta.intersect(DD.sqrt())
    if Delta is None:return False
    deficit=((D+ww.sq())/(1+Delta)).intersect(1-Delta)
    if deficit is None:return False
    return p,q,deficit

# Normalize the stable cubic by the square of d=1-Delta; r=m/d.
# q(r)=1+s^2-(4-d*(1+s^2))*r+3*r^2-d*r^3, s=(q-p)/d.
# It is strictly convex for 0<=r<=1 and 0<d<1. The stable root
# is the first positive zero; it has negative derivative.
def trunc_excluded(g):
    p,q,d=g
    if d.l<=0:return False
    # For 0<=r<=1, r(1-r)^2<=4/27, r<=1 and 1-dr>=1-d.
    if d.h<S and (p*q*(1-d).sq()-rat(4,27)*d.sq()*d-d*(q-p).sq()).l>0:return True
    ss=((q-p)/d).sq()
    A=4-d*(1+ss)
    def poly(r):return 1+ss-A*r+3*r.sq()-d*r.sq()*r
    S2=S*S;S3=S2*S
    # Q(r) is monotone in d and ss on [0,1].  For Q', choose
    # the appropriate d endpoint according to its coefficient's sign.
    def poly_sign(m,D,T):
        return (S2-4*m*S+3*m*m)*S2+T*S3+D*m*((S+T)*S-m*m)
    def deriv_lo(m):
        c=(S+ss.l)*S-3*m*m
        return (-4*S+6*m)*S2+(d.l if c>=0 else d.h)*c
    def deriv_hi(m):
        c=(S+ss.h)*S-3*m*m
        return (-4*S+6*m)*S2+(d.h if c>=0 else d.l)*c
    # The interval [0,1] contains all admissible roots (m<d).
    lo,hi=0,S
    for _ in range(20):
        if hi-lo<=S//(1<<24):break
        m=(lo+hi)//2;r=I(m,m)
        if poly_sign(m,d.l,ss.l)>0 and deriv_hi(m)<0:lo=m
        else:hi=m
    rlo=lo
    lo,hi=0,S
    for _ in range(20):
        if hi-lo<=S//(1<<24):break
        m=(lo+hi)//2;r=I(m,m)
        if poly_sign(m,d.h,ss.h)<0 or deriv_lo(m)>=0:hi=m
        else:lo=m
    if rlo>hi:return True
    r=I(rlo,hi)
    if poly(r).l>0 or poly(r).h<0:return True
    B=1-d*r
    if B.l<=0:return False
    rhs=d.sq()*d*r*((1-r).sq()+ss)/B.sq()
    diff=p*q-rhs
    return diff.l>0 or diff.h<0

# One box simultaneously attempts to exclude both residual types.  On
# reflection both orientations of the double are included.
def check(U,V,Kv,Kw,do_single=True,do_double=True,prevf=None,prevg=None,donef=False,doneg=False,donet=False):
    U2=U.sq();V2=V.sq()
    if U2.h<rat(13,5).l:return 'low-u',None,None,prevf,prevg,donef,doneg,donet
    wl=(1-I(U.h,U.h)*I(V.h,V.h))/(I(U.h,U.h)+I(V.h,V.h))
    wh=(1-I(U.l,U.l)*I(V.l,V.l))/(I(U.l,U.l)+I(V.l,V.l))
    W=I(wl.l,wh.h).intersect(V0)
    if W is None:return 'w',None,None,prevf,prevg,donef,doneg,donet
    # Reflection sends v to w and swaps the two far-label orientations.
    # It suffices to cover the closed half v>=w.
    if V.h<W.l:return 'reflection',None,None,prevf,prevg,donef,doneg,donet
    W=W.intersect(I(0,V.h))
    if W is None:return 'reflection',None,None,prevf,prevg,donef,doneg,donet
    W2=W.sq()
    if ((1+U2)*(1+V2)).h<4*S or ((1+U2)*(1+W2)).h<4*S:return 'high-high',None,None,prevf,prevg,donef,doneg,donet
    Kv=rootbox(U2,V2,Kv);Kw=rootbox(U2,W2,Kw)
    if Kv is None or Kw is None:return 'leg-root',None,None,prevf,prevg,donef,doneg,donet
    Ev=epsbox(Kv,V2,W/U);Ew=epsbox(Kw,W2,V/U)
    if Ev is None or Ew is None:return 'extouch',None,None,prevf,prevg,donef,doneg,donet
    a=U*W*(1+Ew);b=U*V*(1+Ev);aa=U*W+V*W;bb=U*V+V*W
    Q=1-2/(1+U2)
    uL=I(U.l,U.l);uH=I(U.h,U.h)
    si=I((2*uH/(1+uH.sq())).l,(2*uL/(1+uL.sq())).h)
    da=(V*W-U*W*Ew).intersect(I(0,(V*W).h));db=(V*W-U*V*Ev).intersect(I(0,(V*W).h))
    if da is None or db is None:return 'extouch2',None,None,prevf,prevg,donef,doneg,donet
    D=2*V*W-(V*W).sq()+da*(aa+a+2*Q*bb)+db*(bb+b+2*Q*a)
    if D.h<=0:return 'degenerate',None,None,prevf,prevg,donef,doneg,donet
    F=frame(U,V,W,Ev,Ew,a,b,Q,si,D);G=frame(U,W,V,Ew,Ev,b,a,Q,si,D)
    if F is False or G is False:return 'nonconvex',None,None,prevf,prevg,donef,doneg,donet
    if F is None or G is None:return 'split-frame',Kv,Kw,prevf,prevg,donef,doneg,donet
    rf=farroot(F,Ew,prevf);rg=farroot(G,Ev,prevg)
    if rf is not None:prevf=False if rf is False else rf[0]
    if rg is not None:prevg=False if rg is False else rg[0]
    if rf is None or rg is None:return 'split-frame',Kv,Kw,prevf,prevg,donef,doneg,donet
    # d must obey 0<d<1 and a0<=uw, i.e. d>=eps/(1+eps)
    def cut(r,E):
        if r is False:return False
        z,x,y,d=r;d=d.intersect(I((E/(1+E)).l,S))
        return d if d is not None else False
    d1=cut(rf,Ew);d2=cut(rg,Ev)
    if d1 is False and d2 is False:return 'no-far',None,None,prevf,prevg,donef,doneg,donet
    donef=donef or not do_double or d2 is False or double_excluded(F,d2)
    doneg=doneg or not do_double or d1 is False or double_excluded(G,d1)
    d_ok=donef and doneg
    t_ok=donet or not do_single or d1 is False or d2 is False
    if not t_ok:
        geom=trunc_geom(a,b,Q,si,D,d1,d2)
        t_ok=geom is False or (geom is not None and trunc_excluded(geom))
    donet=t_ok
    if d_ok and t_ok:return 'proved',Kv,Kw,prevf,prevg,donef,doneg,donet
    return ('split-both' if not d_ok and not t_ok else 'split-double' if not d_ok else 'split-single'),Kv,Kw,prevf,prevg,donef,doneg,donet

def run(maxdepth=40,report=10000,limit=None,mode='both',shards=1,shard=0):
    # Cover v>=w by reflection, and partition the closed u interval
    # into shards with shared exact dyadic endpoints (no gaps).
    assert 0<=shard<shards
    width=U0.h-U0.l
    U=I(U0.l+width*shard//shards,U0.l+width*(shard+1)//shards)
    stack=[(U,V0,K0,K0,0,None,None,False,False,False)];count=Counter();deep=0;n=0;t=time.monotonic()
    while stack:
        U,V,Kv,Kw,depth,pf,pg,df,dg,dt=stack.pop();n+=1;deep=max(depth,deep)
        status,k1,k2,pf,pg,df,dg,dt=check(U,V,Kv,Kw,mode!='double',mode!='single',pf,pg,df,dg,dt);count[status]+=1
        if status.startswith('split'):
            if depth>=maxdepth:raise RuntimeError(f'unresolved: {status}; depth={depth}; u={U}; v={V}; kv={k1}; kw={k2}')
            if U.h-U.l>=2*(V.h-V.l):
                for a in U.split():stack.append((a,V,k1,k2,depth+1,pf,pg,df,dg,dt))
            else:
                for b in V.split():stack.append((U,b,k1,k2,depth+1,pf,pg,df,dg,dt))
        if n%report==0:print('boxes',n,'pending',len(stack),'depth',deep,'counts',dict(count),'seconds',round(time.monotonic()-t,1),flush=True)
        if limit and n>=limit:return False,n,deep,count
    print('CERTIFIED',f'shard={shard}/{shards}',mode,n,'boxes',deep,'maxdepth',dict(count),'seconds',round(time.monotonic()-t,1),flush=True)
    return True,n,deep,count
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--maxdepth',type=int,default=40);p.add_argument('--report',type=int,default=10000);p.add_argument('--limit',type=int);p.add_argument('--mode',choices=['both','double','single'],default='both');p.add_argument('--shards',type=int,default=1);p.add_argument('--shard',type=int,default=0);a=p.parse_args();ok,*_=run(a.maxdepth,a.report,a.limit,a.mode,a.shards,a.shard)
    if not ok:raise SystemExit(2)
