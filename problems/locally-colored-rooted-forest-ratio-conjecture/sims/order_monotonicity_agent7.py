#!/usr/bin/env python3
"""Validated all-order monotonicity of Kim--Park mixed ratios, m>=3."""
from contour_certificate_agent7 import *

def local_order(s,crit):
    d,h=crit.rloc,crit.yloc
    xl=crit.rlo;xu=crit.rhi+d;yl=crit.tlo-h;yu=crit.thi+h
    eps=hi(Fraction(1,10000));assert yl>eps and xu+eps<lo(Fraction(2,7))
    def P(x,y):return s.psi_ball(Ball.raw(x),Ball.raw(y))
    A,Ay=P(xu,yu);B,By=P(xu+eps,yu);C,Cy=P(xu,yu+eps);_,Dy=P(xl,yl);_,Ey=P(xl,yl-eps)
    mx=divhi(B.real_hi()-A.real_lo(),eps)
    mxy=divhi(By.real_hi()-Ay.real_lo(),eps)
    myy=divlo(Dy.real_lo()-Ey.real_hi(),eps)
    Myy=divhi(Cy.real_hi()-Ay.real_lo(),eps)
    assert min(mx,mxy,myy,Myy)>0
    M=majorants(xu,yu);M3=M['YYY'];S=M['S'];H=M['H']
    M4=mulhi(mulhi(xu,H),S+7*powhi(S,2)+6*powhi(S,3)+powhi(S,4))
    M5=mulhi(mulhi(xu,H),S+15*powhi(S,2)+25*powhi(S,3)+10*powhi(S,4)+powhi(S,5))
    h2=powhi(h,2)
    # C_u >= psi_yy - v^2 psi_yyyy/6; A_u <= 0 and C_z<=0 using psi_yyy>=psi_yy
    cu=myy-ceildiv(mulhi(M4,h2),6)
    au=ceildiv(mulhi(M3,h2),3)
    assert cu>0 and myy//3>ceildiv(mulhi(M5,h2),24) and myy//6>ceildiv(mulhi(M5,h2),60)
    # C_x may have either sign but |C_x|<=Mxy. A_x positive by base local realgap.
    # Establish C_x>=0 from a lower first y derivative and an upper third y derivative.
    # Simpler: certify A_x > |A_u| Mxy/C_u with the base local derivative lower bound.
    rlow=crit.rlo; tlow=crit.tlo
    # psi_x(rho,tau)>=tau/rho, derivative drift |x-rho|<=d, |y-tau|<=h
    ax=divlo(tlow,crit.rhi)-mulhi(M['XX'],d)-mulhi(M['XY'],h)
    numerator_error=divhi(mulhi(au,mxy),cu)
    assert ax>numerator_error
    zprime=divhi(2*(mx+numerator_error),cu)
    margin=divlo(Q,xu)-divhi(mxy,cu)-divhi(zprime,6*(Q-ceildiv(h2,6)))
    print('ORDER_LOCAL',s.m,'derivative bounds',*[x/Q for x in [mx,mxy,myy,Myy,M3,M4,M5,cu,au,ax,numerator_error,zprime,margin]],flush=True)
    assert margin>0
    return margin


def inv(b):
    # Reciprocal of a nonzero complex disk, using |1/z-1/c|<=r/(|c|(|c|-r)).
    cn=hypotlo(b.a,b.b);assert cn>b.r
    norm=b.a*b.a+b.b*b.b
    a=b.a*Q*Q//norm;v=-b.b*Q*Q//norm
    r=ceildiv(b.r*Q*Q,cn*(cn-b.r))+2
    return Ball(a,v,r)


def order_cut(s,c,l,h):
    # Enclose actual T'(x)=Psi_x/(1-Psi_y) uniformly on the real interval.
    x0=(l+h)//2;dx=max(x0-l,h-x0);y=Ball.raw(c.a,c.b)
    eps=hi(Fraction(1,100000))
    if x0-eps<=0:return None
    R=x0+dx+eps
    if R>lo(Fraction(2,7)):return None
    M=majorants(R,max(0,c.a+c.inner))
    p1,_=s.psi_ball(Ball.raw(x0+eps),y);p2,_=s.psi_ball(Ball.raw(x0-eps),y)
    px=p1.sub(p2).scale(Q,2*eps).inflate(ceildiv(mulhi(M['XX'],eps),2)+mulhi(M['XX'],dx)+mulhi(M['XY'],c.inner))
    _,py=s.psi_ball(Ball.raw(x0),y)
    py=py.inflate(mulhi(M['XY'],dx)+mulhi(M['YY'],c.inner))
    den=ONE.sub(py)
    if den.lower()<=0:return None
    tp=px.mul(inv(den))
    vl=c.b-c.inner;vh=c.b+c.inner
    if vl<=0 or vh>=Q:return None
    # 0 <= 1/v-cot(v) <= v/[3(1-v^2/6)]
    factor=divhi(vh,3*(Q-ceildiv(powhi(vh,2),6)))
    margin=divlo(Q,h)+tp.real_lo()-mulhi(factor,max(0,tp.imag_hi()))
    return margin,vl


def order_tile(s,crit):
    R=mullo(crit.r0,lo(Fraction(11,10)));skiprad=crit.rloc-crit.re-4
    cut_start=crit.r0+skiprad;ca=crit.r0+lo(Fraction(1,500));cb=crit.r0+lo(Fraction(1,250))
    J=hi(Fraction(1,1000));rho=crit.r0
    c1=rho+lo(Fraction(1,1000));b1=rho+lo(Fraction(3,2000));c2=rho+lo(Fraction(2,1000));b2=rho+lo(Fraction(5,2000))
    assert crit.rhi+crit.rloc<R and crit.re<skiprad and cut_start<c1<b1<c2<b2<R
    stack=[Cell(-R,R,0,R,0)];leaves=[];nt=0;minmargin=Q;minv=Q
    t0=time.monotonic()
    while stack:
        c=stack.pop();nt+=1
        if c.minrad2()>R*R:continue
        if c.maxdist2(crit.r0,0)<skiprad*skiprad:
            c.local=True;leaves.append(c);continue
        ok,yf=validate_cell(s,c,crit,R,cut_start,ca,cb,J,None)
        if ok and c.y0==0 and c.x1>=cut_start and c.x0<=R:
            l=max(c.x0,cut_start);h=min(c.x1,R)
            if l<=h:
                vals=order_cut(s,c,l,h)
                if vals is None or vals[0]<hi(Fraction(1,10)):ok=False
                elif (l<=b1 and h>=c1 or l<=b2 and h>=c2) and vals[1]<hi(Fraction(1,100)):ok=False
                else:
                    minmargin=min(minmargin,vals[0])
                    if l<=b1 and h>=c1 or l<=b2 and h>=c2:minv=min(minv,vals[1])
        if ok:leaves.append(c)
        else:
            assert c.depth<24,('order tile refinement failed',s.m,c, (c.x0/Q,c.x1/Q,c.y0/Q,c.y1/Q))
            stack.extend(reversed(c.split()))
    print('ORDER_MESH',s.m,'leaves',len(leaves),'visited',nt,'maxdepth',max(c.depth for c in leaves),'derivative margin',minmargin/Q,'v0',minv/Q,'sec',time.monotonic()-t0,flush=True)
    return R,c1,b1,c2,b2,leaves


def order_threshold(s,crit,R,c1,b1,c2,b2,leaves):
    assert all(c.maxdist2()<R*R for c in leaves if c.local)
    ymax=max(hypothei(c.a,c.b)+c.inner for c in leaves if not c.local)
    ymax=max(ymax,crit.yloc)
    B=majorants(R,0)['B'];M=ymax+mulhi(3*R,expup(ymax+B))
    # D_n= t_(n+1) f_(n-1) - t_n f_n. On two separated subintervals,
    # density v>=1/100 and p'(x)>=1/30, from p>1/3 and log slope>=1/10.
    # determinant lower >= v0^2*len1*len2*gamma*gap^2/(16*(b1*b2)^(n+2)).
    # outer error <= 6*M^2*rlo^(-n-1)*R^(-n).
    # Compare exact fractions, with b1*b2 < R*rlo.
    r=Fraction(crit.rlo,Q);Rr=Fraction(R,Q)*r;bb=Fraction(b1*b2,Q*Q)
    left=Fraction(1,100**2*30)*Fraction((b1-c1)*(b2-c2)*(c2-b1)**2,Q**4)*r
    right=96*Fraction(M*M,Q*Q)*bb*bb
    assert Rr>bb
    ratio=Rr/bb;n=0
    while left<=right:
        left*=ratio;n+=1;assert n<10000
    print('ORDER_THRESHOLD',s.m,n,'Rr/bb',float(ratio),flush=True)
    return n


def run_order(m):
    s=Series(None,tail=True,M=22) if m==0 else Series(m)
    crit=critical_cert(s);assert local_order(s,crit)>=hi(Fraction(1,10))
    R,c1,b1,c2,b2,leaves=order_tile(s,crit);glue(s,crit,R,leaves)
    return order_threshold(s,crit,R,c1,b1,c2,b2,leaves)


def finite_order(N,m):
    if m==0:
        t,f,_=calc(N+1,22);T,F,_=calc(N+1,None)
    else:
        t,f,_=calc(N+1,m);T,F=t,f
    assert t[2]*f[0]-T[1]*F[1]==0
    mar=min(t[n+1]*f[n-1]-T[n]*F[n] for n in range(2,N+1))
    assert mar>0,('order finite',m,mar)
    print('ORDER_FINITE',m,N,mar,flush=True)


def main_order():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--mode',type=int,choices=[0]+list(range(3,22)))
    parser.add_argument('--finite',type=int,default=0)
    args=parser.parse_args()
    if args.mode is not None:
        if args.finite:finite_order(args.finite,args.mode)
        else:print('ORDER_RESULT',args.mode,run_order(args.mode),flush=True)
        return
    modes=list(range(3,22))+[0]
    N=max(run_order(m) for m in modes);assert N<=600
    for m in modes:finite_order(N,m)
    print('ORDER_PASS: R_(n+1,m)>R_(n,m) for n>=2, m>=3 including saturation; equality n=1',flush=True)

if __name__=='__main__':main_order()
