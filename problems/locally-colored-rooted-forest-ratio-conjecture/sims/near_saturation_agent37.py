#!/usr/bin/env python3
"""Exact universal near-saturation increment inequality for Kim--Park ratios.
Reuses A7's validated slit-cover, exact dyadic arithmetic and critical enclosure.
All float computations are inherited root proposals, never acceptance tests.
"""
from contour_certificate_agent7 import *
from order_monotonicity_agent7 import inv

def local_sign(crit):
    # Bounds used in the analytic local-cut proof in the companion manuscript.
    r=Fraction; h=r(3,50)
    assert r(crit.rlo,Q)>r(23,100)
    assert r(crit.rhi+crit.rloc,Q)<r(1,4)
    assert r(crit.tlo,Q)>r(55,100) and r(crit.thi,Q)<r(56,100)
    assert r(crit.yloc,Q)<=h
    assert h/r(49,100)<r(1,8)
    assert r(1,3)-r(1,5*64)>r(1,4)
    assert 1/(4*r(62,100)**2)>r(1,6)
    assert 1/(3*r(49,100)**2)<r(3,2)
    assert (1-r(3,2)*h*h)/r(56,100)>r(7,4)
    assert 1/r(49,100)<r(21,10)
    assert r(1,8)*(1/r(49,100)**2+r(20,11))<r(3,4)
    C=r(3,4)*(r(100,23)+r(1,2))
    assert C/(1-C*h*h)<4
    real=(2-3*h*h)*(r(1,2)-h*h/24)+r(7,4)*(1-h*h/6)-6*h*h
    assert real>r(27,10)
    alpha=r(21,10)*r(100,23)*h
    assert alpha<r(11,20)
    assert 7*(1-h*h/6)*(1-alpha*alpha/6)>r(33,5)
    assert r(27,10)*r(33,5)>r(11,2)+r(21,10)*r(9,2)
    print("LOCAL_SIGN_PASS",flush=True)

def cut_jump(s,c,l,h,q):
    # For real x, omit the positive real exp of the higher-argument M-tail.
    center=(l+h)//2; x=Ball(center,0,max(center-l,h-center))
    T=Ball(c.a,c.b,c.inner)
    B,_=s.input_ball(x)
    F=bexp(T.add(B))
    den=ONE.sub(T.mul(F))
    if den.lower()<=0:return None
    e=F.sub(ONE).sub(x).mul(inv(x))
    if e.upper()>8*Q:return None
    N=ONE.sub(x.mul(F).mul(inv(q)))
    D=N.mul(inv(den)).mul(bexp(e))
    return D.imag_lo()

def boundary_den(s,c):
    a,b=c.center(); dx=c.dx()
    x=Ball(a,b,dx);T=Ball(c.a,c.b,c.inner)
    B,_=s.input_ball(x)
    F=bexp(T.add(B))
    return ONE.sub(T.mul(F)).lower()

def near_tile(s,crit):
    R=mullo(crit.r0,lo(Fraction(11,10)))
    skiprad=crit.rloc-crit.re-4
    cut_start=crit.r0+skiprad
    ca=crit.r0+lo(Fraction(1,500));cb=crit.r0+lo(Fraction(1,250))
    assert crit.rhi+crit.rloc<R and crit.re<skiprad and cut_start<ca<cb<R
    qa=(crit.qlo+crit.qhi)//2
    q=Ball(qa,0,max(qa-crit.qlo,crit.qhi-qa))
    J=hi(Fraction(1,1000));baseJ=hi(Fraction(1,1000))
    stack=[Cell(-R,R,0,R,0)];leaves=[];nt=0;dmin=None;ymax=0
    started=time.monotonic()
    while stack:
        c=stack.pop();nt+=1
        if c.minrad2()>R*R:continue
        if c.maxdist2(crit.r0,0)<skiprad*skiprad:
            c.local=True;leaves.append(c);continue
        ok,yf=validate_cell(s,c,crit,R,cut_start,ca,cb,baseJ,None)
        if ok and c.y0==0 and c.x1>=cut_start and c.x0<=R:
            l=max(c.x0,cut_start);h=min(c.x1,R)
            if l<=h:
                j=cut_jump(s,c,l,h,q)
                if j is None or j<=0 or (l<=cb and h>=ca and j<J):ok=False
        d=None
        if ok and c.maxdist2()>=R*R:
            d=boundary_den(s,c)
            if d<=0:ok=False
        if ok:
            leaves.append(c)
            if d is not None:
                dmin=d if dmin is None else min(d,dmin)
                ymax=max(ymax,hypothei(c.a,c.b)+c.inner)
        else:
            assert c.depth<24,("near-saturation tile",c,yf)
            stack.extend(reversed(c.split()))
    assert dmin is not None and dmin>0
    assert all(c.maxdist2()<R*R for c in leaves if c.local)
    glue(s,crit,R,leaves)
    print("NEAR_MESH",len(leaves),nt,"den",dmin/Q,"Ymax",ymax/Q,
          "seconds",time.monotonic()-started,flush=True)
    return R,ca,cb,J,dmin,ymax

def tail_threshold(crit,R,ca,cb,J,dmin,ymax):
    # |M| <= exp((|F|+1+R)/R + 6 R^2/((1-6R^2)(1-R))).
    S=expup(ymax+majorants(R,0)['B'])
    rr=mulhi(R,R)
    assert 6*rr<Q
    Etail=divhi(6*rr,mullo(Q-6*rr,Q-R))
    M=expup(divhi(S+Q+R,R)+Etail)
    D=divhi(mulhi(M,Q+mulhi(divhi(R,crit.qlo),S)),dmin)
    # D_k >= J*(cb-ca)/(4 cb^(k+1)) - outer_bound/R^k.
    # Require the cut lower bound to exceed twice BOTH 1 and the outer error.
    L=Fraction(J*(cb-ca),4*Q*cb)
    rhs=2*Fraction(D,Q)
    ratio=Fraction(R,cb);growth=Fraction(Q,cb)
    a=b=L;k=0
    while a<=rhs or b<=2:
        a*=ratio;b*=growth;k+=1
        assert k<10000
    print("NEAR_THRESHOLD",k,"outer_bound",D/Q,flush=True)
    return k

def universal(N):
    t,f,_=calc(N+1,None)
    w=[0]*(N+1);m=[1]+[0]*N
    for i in range(1,N+1):
        for j in range(i,N+1,i):w[j]+=i*f[i+1]
    for j in range(1,N+1):
        m[j]=exact_div(sum(w[i]*m[j-i] for i in range(1,j+1)),j)
    tf=[sum(t[i]*f[j-i] for i in range(j+1)) for j in range(N+1)]
    a=[1]+[0]*N
    for j in range(1,N+1):
        a[j]=m[j]+sum(tf[i]*a[j-i] for i in range(1,j+1))
    b=[sum(a[i]*f[j-i] for i in range(j+1)) for j in range(N+1)]
    return a,b

def finite(N,crit):
    a,b=universal(max(12,N))
    assert crit.qlo*a[1]>Q*b[0]
    for k in range(2,N+1):
        assert crit.qlo*(a[k]-1)>Q*b[k-1],("finite inequality",k)
    for s in range(2,13):
        t0,f0,_=calc(2*s+1,s-1);t1,f1,_=calc(2*s+1,s)
        for n in range(1,s+1):
            assert (t1[n],f1[n])==(t0[n],f0[n])
        for k in range(s+1):
            n=s+1+k
            assert t1[n]-t0[n]==a[k]-int(k==s),(s,k,"tree")
            assert f1[n]-f0[n]==b[k]-int(k==s),(s,k,"forest")
    print("NEAR_FINITE_PASS",N,"and increment identities caps 2..12",flush=True)

def main_near():
    s=Series(None,tail=False)
    crit=critical_cert(s);local_sign(crit)
    R,ca,cb,J,dmin,ymax=near_tile(s,crit)
    N=tail_threshold(crit,R,ca,cb,J,dmin,ymax)
    finite(N,crit)
    print("NEAR_SATURATION_PASS: all k>=1, strict >1 for k>=2",flush=True)

if __name__=="__main__":main_near()
