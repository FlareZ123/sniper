"""Exact directed-rounding interval certificate for the overlapping-peak residual.
No external libraries. Endpoints are integers representing multiples of 2**-48.
Every discarded box violates a necessary condition or has strictly separated heights.
"""
from math import isqrt
from collections import Counter
from time import monotonic
import sys
S=1<<48
class I:
    __slots__=('a','b')
    def __init__(self,a,b=None):
        self.a=a;self.b=a if b is None else b
    def __add__(x,y):
        if isinstance(y,int):return I(x.a+y*S,x.b+y*S)
        return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-y
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        if isinstance(y,int):
            if y>=0:return I(x.a*y,x.b*y)
            return I(x.b*y,x.a*y)
        t=(x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b)
        return I(min(t)//S,-((-max(t))//S))
    __rmul__=__mul__
    def __truediv__(x,y):
        if isinstance(y,int):
            if y==0:raise ZeroDivisionError
            if y<0:return (-x)/(-y)
            return I(x.a//y,-((-x.b)//y))
        if y.a<=0<=y.b:raise ZeroDivisionError
        if y.b<0:return (-x)/(-y)
        a=min(x.a*S//y.a,x.a*S//y.b)
        b=max(-((-x.b*S)//y.a),-((-x.b*S)//y.b))
        return I(a,b)
    def __rtruediv__(x,y):return I(y*S)/x
    def sq(x):
        a,b=x.a*x.a,x.b*x.b
        return I(0 if x.a<=0<=x.b else min(a,b)//S,-((-max(a,b))//S))
    def sqrt(x):
        if x.b<0:raise ValueError
        return I(isqrt(max(0,x.a)*S),isqrt(x.b*S)+1)
    def intersect(x,y):
        a=max(x.a,y.a);b=min(x.b,y.b)
        if a>b:return None
        return I(a,b)
    def __repr__(x):return f'[{x.a/S:.12g},{x.b/S:.12g}]'

def rat(a,b=1):return I(a*S//b,-((-a*S)//b))
def box(a,b,c,d):return I(a*S//b,-((-c*S)//d))
def sc(x):
    xx=x.sq();return 2*x/(1+xx),(1-xx)/(1+xx)
def dif(s,c,t,d):return s*d-c*t,c*d+s*t
# F(K)=U^2*(1+K^2 q^2)^2 - K^2*(1+q^2)*(2K+1-K^2 q^2)
# polynomial in K; interval derivative used for safe Newton contraction.
def F(T,Q,K):
    kk=K.sq();z=kk*Q
    return T*(1+z).sq()-kk*(1+Q)*(2*K+1-z)
def dF(T,Q,K):
    kk=K.sq();z=kk*Q
    return 4*T*Q*K*(1+z)-(1+Q)*(2*K*(2*K+1-z)+kk*(2-2*K*Q))

def classify(B):
    U,p,K,r=B
    T=U.sq();Bv=1/U
    if (U*p).a>S:return 'p-domain',B
    q=(1-U*p)/(U+p)
    if q.b<0:return 'q-domain',B
    q=I(max(q.a,0),q.b)
    P2=p.sq();Q2=q.sq()
    if ((1+T)*(1+P2)).b<4*S or ((1+T)*(1+Q2)).b<4*S:return 'peak',B
    # K on q-side; W cone contains free normal of the b singleton.
    if ((K-1)*U*(1+K*Q2)-K*p*(1+Q2)).a>0:return 'cone-K',B
    # root equation contraction; first bound K by U/(U-p).
    try:
        Knew=K.intersect(I(S,(U/(U-p)).b))
        if Knew is None:return 'K-bound',B
        K=Knew
        for i in range(3):
            f=F(T,Q2,K)
            if f.a>0 or f.b<0:return 'split-root',B
            df=dF(T,Q2,K)
            if df.a<=0<=df.b:break
            M=I((K.a+K.b)//2)
            J=K.intersect(M-F(T,Q2,M)/df)
            if J is None:return 'newton',B
            if J.b-J.a>=K.b-K.a:break
            K=J
    except ZeroDivisionError:pass
    B=(U,p,K,r)
    v=K*q
    u=U*(1+v.sq())/(K.sq()*(1+Q2))
    if (u*v).a>S:return 'singleton-uv',B
    if ((1+u.sq())*(1+v.sq())).a>4*S:return 'singleton-D',B
    # singleton angular parameters: t0=b-2 atan(v), alpha0=b-2 atan(1/u)
    t0=(Bv-v)/(1+Bv*v)
    a0=(Bv*u-1)/(u+Bv)
    # r lies between 0 and t0. C singleton alpha>=r-alpha0, beta<=b-r and alpha<beta.
    if r.a>t0.b or t0.b<0:return 'r-order',B
    J=r.intersect(I(0,max(0,t0.b)))
    if J is None:return 'r-order',B
    r=J;B=(U,p,K,r)
    # tan((r-alpha0)/2) < tan((b-r)/2) = vb, all angles in (0,pi/2).
    vb=(Bv-r)/(1+Bv*r)
    if vb.b<=0:return 'beta',B
    try:ua=(r-a0)/(1+r*a0)
    except ZeroDivisionError:return None,B
    if ua.a>vb.b:return 'angle-order',B
    sb,cb=sc(Bv);st,ct=sc(p);sr,cr=sc(r);sa,ca=sc(a0);s0,c0=sc(t0)
    x=p*q;y=U*q;z=U*p
    h=2*U*P2/(1+P2)
    l=z*ct-x
    # F= y e_t-x e_b is inside C support halfspace, n_r F >=0.
    srt,crt=dif(sr,cr,st,ct);srb,crb=dif(sr,cr,sb,cb)
    if (y*srt-x*srb).b<0:return 'cone-F',B
    # P = -u*w*e_t0 + v*w*e_alpha0, w=(1-uv)/(u+v).
    w=(1-u*v)/(u+v)
    Py=-u*w*c0+v*w*ca
    # P is on original near line n_0 P=h; its ordinate <=N_y=-l.
    J=Py.intersect(I(-S,-l.a))
    if J is None:return 'P-order',B
    Py=J
    # P on D, W=0, hence s=arg(P) + pi/2. Need s>=t (n_t P>=0), s<b (n_b P<0).
    if (h*ct+Py*st).b<0:return 'P-t',B
    if (h*cb+Py*sb).a>0:return 'P-b',B
    pC=h*cr+Py*sr
    if pC.b<0:return 'pC',B
    pC=I(max(0,pC.a),pC.b)
    # q_C upper from alpha<=beta and beta<=b-r; pC also <=same.
    qcap=2*vb*vb.sq()/(1+vb.sq())
    if pC.a>qcap.b:return 'pC-height',B
    # If s<r etc impossible already covered. c<=s-2atan(|P|/2).
    L=(h.sq()+Py.sq()).sqrt()
    Csin=h*(1-L.sq()/4)+Py*L
    Ccos=-Py*(1-L.sq()/4)+h*L
    if Csin.b<0:return 'cmax',B
    # q_C >= n_r N + k q sin(r-c)/sin(b-c), monotonically decreasing with c.
    # c<=min(r,cmax). Use nonnegative ratio lower bound, or sin(r-cmax)/sin(b-cmax).
    Nheight=h*cr-l*sr
    num=sr*Ccos-cr*Csin
    den=sb*Ccos-cb*Csin
    k=2*T/(1+T)
    if den.a>0:
        R=num/den
        Rlo=max(0,R.a)
    else:
        Rlo=0
    qlo=Nheight+k*q*I(Rlo)
    if qlo.a>qcap.b:return 'height-cap',B
    # Ratio bound avoids division: q_C sin(r-alpha0) <= p_C sin(b-r).
    sra,cra=dif(sr,cr,sa,ca);sbr,cbr=dif(sb,cb,sr,cr)
    if (qlo*sra-pC*sbr).a>0:return 'height-ratio',B
    return None,B

def run():
    # U^2>5/2 -> U>79/50; U<2. p<1/U<2/3. K<2, r<p<2/3.
    root=(box(79,50,2,1),box(0,1,2,3),box(1,1,2,1),box(0,1,2,3))
    todo=[root];counts=Counter();mx=0;visited=0;last=monotonic();unresolved=[]
    # prioritize normalized widths; Newton contracts K as others shrink.
    scale=(1,1,2,1)
    while todo:
        B=todo.pop();visited+=1
        try:reason,B=classify(B)
        except (ZeroDivisionError,ValueError):reason=None
        if reason:counts[reason]+=1
        else:
            j=max(range(4),key=lambda j:(B[j].b-B[j].a)*scale[j])
            if B[j].b-B[j].a<=S//(1<<22):
                unresolved.append(B);print('UNRESOLVED',B,flush=True);break
            a,b=B[j].a,B[j].b;m=(a+b)//2
            L=list(B);R=list(B);L[j]=I(a,m);R[j]=I(m,b)
            todo.extend([tuple(L),tuple(R)])
        if visited%10000==0:
            now=monotonic()
            if now-last>3:
                print('visited',visited,'stack',len(todo),'counts',dict(counts),flush=True);last=now
        if len(todo)>mx:mx=len(todo)
    print('visited',visited,'leaves',sum(counts.values()),'maximum stack',mx,'counts',dict(counts))
    if unresolved:raise RuntimeError('unresolved box')
    print('CERTIFIED: all relaxed overlapping seven-minimum parameters excluded')
if __name__=='__main__':run()
