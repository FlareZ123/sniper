#!/usr/bin/env python3
"""Validated all-order upper bound R_(n,m)<L_m (m>=3), reusing contour_certificate_agent7."""
from contour_certificate_agent7 import *


def local_sharp(s,crit):
    # All constants are dyadic integers. Finite differences at positive endpoints
    # bound the indicated derivatives by nonnegative coefficient monotonicity.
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
    C1=divhi(mxy,myy);C2=divhi(M3,6*myy)
    den=myy//2-ceildiv(mulhi(M4,powhi(h,2)),24)-ceildiv(mulhi(mulhi(Myy,h),C2),2)
    assert den>0
    num=mx+ceildiv(mulhi(mulhi(Myy,h),C1),2)
    C3=divhi(num,den)
    c=C1+ceildiv(C3,6)
    assert mulhi(C1,d)<Q and mulhi(ceildiv(C3,6),d)<Q
    margin=divlo(Q,crit.rhi)-c-mulhi(divhi(c,crit.rlo),d)
    assert margin>0,('local sharp',s.m,margin/Q,C1/Q,C3/Q)
    print('SHARP_LOCAL',s.m,'C1',C1/Q,'C3',C3/Q,'margin',margin/Q,flush=True)
    return margin


def sharp_tile(s,crit):
    # Cover the full disk with the base proof's rigorous cells and sharpen
    # only the cut tests. Any new cells satisfy exactly the same gluing checks.
    R=mullo(crit.r0,lo(Fraction(21,20)));skiprad=crit.rloc-crit.re-4
    cut_start=crit.r0+skiprad;ca=crit.r0+lo(Fraction(1,500));cb=crit.r0+lo(Fraction(1,250))
    J=hi(Fraction(1,10000));origJ=hi(Fraction(1,1000))
    assert crit.rhi+crit.rloc<R and crit.re<skiprad and cut_start<ca<cb<R
    stack=[Cell(-R,R,0,R,0)];leaves=[];nt=0
    while stack:
        c=stack.pop();nt+=1
        if c.minrad2()>R*R:continue
        if c.maxdist2(crit.r0,0)<skiprad*skiprad:
            c.local=True;leaves.append(c);continue
        ok,yf=validate_cell(s,c,crit,R,cut_start,ca,cb,origJ,None)
        if ok and c.y0==0 and c.x1>=cut_start and c.x0<=R:
            l=max(c.x0,cut_start);h=min(c.x1,R)
            if l<=h:
                vals=cut_bounds(s,c,l,h)
                assert vals is not None
                _,pmin,pmax,vmin=vals
                if pmin<=crit.qhi:ok=False
                elif h>=ca and l<=cb and mullo(vmin,pmin-crit.qhi)<J:ok=False
        if ok:leaves.append(c)
        else:
            assert c.depth<24,('sharp tile refinement failed',s.m,c)
            stack.extend(reversed(c.split()))
    print('SHARP_MESH',s.m,'leaves',len(leaves),'visited',nt,'maxdepth',max(c.depth for c in leaves),flush=True)
    return R,ca,cb,J,leaves


def sharp_threshold(s,crit,R,ca,cb,jump,leaves):
    assert all(c.maxdist2()<R*R for c in leaves if c.local)
    ymax=max(hypothei(c.a,c.b)+c.inner for c in leaves if not c.local)
    B=majorants(R,0)['B']
    # D=xF-qcrit*T; qcrit<1/2. Keep the larger safe base outer bound.
    M=ymax+mulhi(3*R,expup(ymax+B))
    a=b=1;n=0
    while a*jump*(cb-ca)<=b*4*M*cb:
        a*=R;b*=cb;n+=1;assert n<10000
    print('SHARP_THRESHOLD',s.m,n,flush=True)
    return n


def run_sharp(m):
    s=Series(None,tail=True,M=22) if m==0 else Series(m)
    crit=critical_cert(s);local_sharp(s,crit)
    R,ca,cb,J,leaves=sharp_tile(s,crit);glue(s,crit,R,leaves)
    n=sharp_threshold(s,crit,R,ca,cb,J,leaves)
    return n,crit.qhi


def main_sharp():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--mode',type=int,choices=[0]+list(range(3,22)))
    args=parser.parse_args()
    if args.mode is not None:
        print('SHARP_RESULT',args.mode,run_sharp(args.mode));return
    modes=list(range(3,22))+[0];bounds={m:run_sharp(m) for m in modes}
    N=max(n for n,q in bounds.values());assert N<=600
    tinf,finf,_=calc(N,None)
    for m in modes:
        t,f,_=calc(N,22 if m==0 else m)
        if m==0:t=tinf
        q=bounds[m][1]
        # q is an upper bound for the actual rho*F(rho), simultaneously
        # over every cap >=22 in tail mode. Use the stronger cross-endpoint.
        margin=min(Q*f[n-1]-q*t[n] for n in range(1,N+1))
        assert margin>0,('sharp finite',m,margin)
        print('SHARP_FINITE',m,N,margin,flush=True)
    print('SHARP_PASS: R_(n,m)<L_m for every n>=1 and m>=3, including saturation',flush=True)

if __name__=='__main__':main_sharp()
