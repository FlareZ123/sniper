#!/usr/bin/env python3
"""Exact rational polygon integration of the thin-branch cut dual.
No external dependencies. Integrates the paired maximum directly, independently
of the analytic decomposition in the proof. Rational lambda need not solve
its cubic: residual identities hold geometrically for all tested lambda.
"""
from fractions import Fraction as F
from itertools import product
import sys

def clip(poly,a,b,c):
    """Keep ax+by+c>=0."""
    if not poly: return []
    out=[]
    p=poly[-1]; fp=a*p[0]+b*p[1]+c
    for q in poly:
        fq=a*q[0]+b*q[1]+c
        if (fp<0)!=(fq<0):
            v=fp/(fp-fq)
            out.append((p[0]+v*(q[0]-p[0]),p[1]+v*(q[1]-p[1])))
        if fq>=0:out.append(q)
        p,fp=q,fq
    return out

def integ(poly,a,b,c):
    if len(poly)<3:return F(0)
    S=X=Y=F(0)
    p=poly[-1]
    for q in poly:
        det=p[0]*q[1]-p[1]*q[0]
        S+=det; X+=(p[0]+q[0])*det;Y+=(p[1]+q[1])*det
        p=q
    return a*X/6+b*Y/6+c*S/2

def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def affine(fn,l,h):
    x=l+(h-l)/3;y=h-(h-l)/3
    fx,fy=fn(x),fn(y);a=(fy-fx)/(y-x)
    return a,fx-a*x

def check(l,Delta,b,eta,adjust=True):
    P=l+Delta;R=P+l;W=P*P+l*P+2*l;D=P+l/2
    I=lambda t: l+1<t<P
    S=lambda t: P-b<t<P
    def w0(t):return min(l,max(F(0),R-t))
    def w(t):return w0(t)-eta*S(t)
    def k(t):
        if not adjust or not l-1<t<l+1:return F(0)
        y=(t-l+1)/2
        if b:
            if y<eta/2:return y
            if y<b-eta/2:return eta/2
            if y<b+eta:return (eta+b-y)/3
        return max(F(0),y+eta-1)
    def u(t):
        t=min(t,W-t)
        return w0(t)+min(t,l)-max(F(0),1-abs(t-l))/2-eta*I(t)-k(t)
    low={F(0),l-1,l,l+1,P-b,P,R,W/2}
    if adjust:
        low.add(l+1-2*eta)
        if b:
            for y in (eta/2,b-eta/2,b+eta):low.add(l-1+2*y)
    knots=sorted(low|{W-x for x in low})
    wk=sorted({F(0),P-b,P,R,W})
    ints=list(zip(knots,knots[1:])); sums=list(zip(wk,wk[1:]))
    aW=[affine(w,x,y) for x,y in ints];aU=[affine(u,x,y) for x,y in ints]
    aS=[affine(w,x,y) for x,y in sums]
    answer=F(0)
    for i,(x0,x1) in enumerate(ints):
        wx,cx=aW[i];ux,dx=aU[i]
        for j,(y0,y1) in enumerate(ints):
            if x0+y0>=W:continue
            wy,cy=aW[j];uy,dy=aU[j]
            for (s0,s1),(ws,cs) in zip(sums,aS):
                if x0+y0>=s1 or x1+y1<=s0:continue
                poly=[(x0,y0),(x1,y0),(x1,y1),(x0,y1)]
                poly=clip(clip(poly,1,1,-s0),-1,-1,s1)
                r=(wx-ws-ux,wy-ws,cx+cy-cs-dx)
                q=(wx-ws,wy-ws-uy,cx+cy-cs-dy)
                answer+=integ(clip(clip(poly,*r),*sub(r,q)),*r)
                if q!=r:answer+=integ(clip(clip(poly,*q),*sub(q,r)),*q)
    answer/=2
    uhalf=sum((y-x)*((a*(x+y)/2)+c) for (x,y),(a,c) in zip(ints,aU))/2
    C0=(l*(W+2*P)-1)/2
    if Delta<2:
        expected=F(1,3)-(2-Delta)**3/36
        expect_u=C0
    else:
        U=Delta**2/2-2*Delta+1
        L=Delta-1
        Ecc=Delta**2/2-1-2*b*L+b*b
        A=3*Delta/4+b/2
        correction=max(F(0),eta-(Delta-2))**3/12
        err=A*eta**2+(eta**3/12 if b else -eta**3/12)-correction
        expected=F(1,3)+eta*(Ecc/2-2*b+b*b)+err
        expect_u=C0-eta*L
        if adjust:
            K=b*eta+eta*eta
            gain=(1+b/2)*eta**2-(F(5,6) if b else F(2,3))*eta**3
            expected+=K-gain+correction
            expect_u-=K
    assert answer==expected,(l,Delta,b,eta,adjust,answer,expected,answer-expected)
    assert uhalf==expect_u,(uhalf,expect_u)
    print('PASS',l,Delta,b,eta,adjust,'residual=',answer)

if __name__=='__main__':
    for l in (F(297,50),F(6)):
        for Delta in (F(1),F(7,5),F(199,100)):
            check(l,Delta,F(0),F(0),False)
        for Delta,b,eta in [(F(2),F(0),F(1,10)),(F(201,100),F(0),F(1,20)),(F(11,5),F(0),F(1,10)),(F(3),F(0),F(1,10)),(F(343,100),F(1,10),F(1,40)),(F(69,20),F(3,25),F(1,50))]:
            for adj in (False,True):check(l,Delta,b,eta,adj)
