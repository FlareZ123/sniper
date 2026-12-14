#!/usr/bin/env python3
"""Exact local multinomial refund for four equal rows, overlaps x,1,z <= m/2."""
from fractions import Fraction as F
from math import comb, prod
from DenseFour61 import W,X,Y,Z,blocks,transport,lift2,lift1,ceildiv,ev2
from DenseOuterPairs61 import shape,literal,small

def cert(m,x,z,points=(2,4)):
    assert 1<=x<=m//2 and 1<=z<=m//2
    xx=(x,1,z);width=lambda i,j:(j-i)*m-sum(xx[i:j-1]);words,M=shape(m,x,1,z);A=width(0,4)-1
    n=[transport(W,c,M[W],xx,width) for c in X]
    h=(2,1,2);k=(8,6,8);b=(4,3,4);e=(3,2,3)
    r=[h[i]*M[X[i]]-k[i]*n[i] for i in range(3)]
    if min(r)<0:return 'first'
    lifts=[lift2(q,A) for q in r]
    K=[e[i]*M[X[i]]+lifts[i][1]+(2+b[i])*n[i] for i in range(3)]
    payments=[];used=[0]*3;ret=[0]*3
    for i in range(3):
        if i==1:split=[(0,K[i]//2),(2,K[i]-K[i]//2)]
        else:split=[(1,K[i]//3),(2-i,K[i]-K[i]//3)]
        for j,Kji in split:
            q=ceildiv(Kji,A);res=A*q-Kji;nn=transport(X[i],Y[j],q,xx,width)
            used[j]+=A*nn;ret[i]+=q-int(res>0);payments.append((i,j,nn,q,res))
    rem=[M[Y[j]]-used[j] for j in range(3)]
    if min(rem)<0:return 'second'
    for j in range(3):assert used[j]//A+ceildiv(rem[j],A)==ceildiv(M[Y[j]],A)
    D=[M[Y[j]]+ceildiv(M[Y[j]],A) for j in range(3)]
    C=[M[X[i]]-lifts[i][2]-n[i]+ret[i] for i in range(3)]
    w=M[W]-ceildiv(17*M[W],A);g=M[X[1]]-lifts[1][2]-n[1]
    if min(*C,w,g)<0:return 'reserve'
    B=comb(2*m,m);Q=comb(4*m,2*m);p=[comb(2*m,x-1),comb(2*m,z-1)]
    assert M[Z]==Q*B*B and M[Y[0]]==Q*B*p[0] and M[Y[2]]==Q*B*p[1] and M[X[1]]==Q*p[0]*p[1]
    rr=[transport(Y[j],Z,p[i],xx,width) for i,j in enumerate((0,2))]
    ds,rs=zip(*(divmod(D[j],p[i]) for i,j in enumerate((0,2))))
    nn=[transport(Y[j],Z,rs[i],xx,width) for i,j in enumerate((0,2))]
    gg=g//(p[0]*p[1]);C[1]-=gg*p[0]*p[1]
    delta=[ds[i]-gg*rr[1-i] for i in range(2)]
    nz=transport(Y[1],Z,D[1],xx,width)
    cz=M[Z]-nz-sum(ds[i]*rr[i]+nn[i] for i in range(2))+gg*rr[0]*rr[1]
    if min(*C,*delta,cz)<0:return 'final'
    for t in points:
        U={j:prod(prod(range(t+1,t+a)) for a in words[j]) for j in range(8)}
        total=M[W]*U[W]*(t+1)*(t+2)*(t+3)
        for i in range(3):
            total+=t*((t+2)*(t+b[i])*(n[i]*U[X[i]]-M[W]*U[W])+ev2(lifts[i][0],t)*U[X[i]])
        for i,j,nnn,q,res in payments:
            total+=t*t*((t+A)*(nnn*U[Y[j]]-q*U[X[i]])+((t+res)*U[X[i]] if res else 0))
        total+=t*t*(sum(lift1(rem[j],A,t)*U[Y[j]] for j in range(3))+lift1(17*M[W],A,t)*U[W])
        final=cz*U[Z]+w*U[W]+sum(C[i]*U[X[i]] for i in range(3))+nz*U[Z]-D[1]*U[Y[1]]
        for i,j in enumerate((0,2)):
            final+=delta[i]*(rr[i]*U[Z]-p[i]*U[Y[j]])+nn[i]*U[Z]-rs[i]*U[Y[j]]
        final+=gg*(rr[0]*rr[1]*U[Z]-p[0]*rr[1]*U[Y[0]]-p[1]*rr[0]*U[Y[2]]+p[0]*p[1]*U[X[1]])
        total+=t**3*final
        assert t*total==literal(m,x,1,z,t),(m,x,z,t)
    return 'PASS'

def scalar_checks():
    m=40;A=3*m-2
    assert F(125,648)*(1+F(2,4*m))<=F(49,250)
    assert F(3*m*(3*m+2),16*(3*m-1)*(3*m+1))<F(8,125)
    assert 8*F(49,250)<2 and 6*F(8,125)<1
    assert 3+F(4,A)+F(9,2*m*m)+F(4,m**4)+6*F(49,250)<F(17,4)
    assert 2+F(2,A)+F(3,m*m)+F(4,m**4)+5*F(8,125)<F(47,20)
    assert F(8,125)+F(1,A*A)+F(2,m**4)<F(7,100)
    assert F(49,250)+F(2,A*A)+F(2,m**4)<1
    assert F(4,1)/(F(5,2)**3-F(5,2*m*m))<F(257,1000)
    assert F(4,27)*(1+F(2,3*m))/(1-F(4,25*m*m))<F(151,1000)
    ov=F(1+12*m,m**4)
    assert 2*(F(17,12)+ov)*F(257,1000)<1
    assert (F(17,6)+ov)*F(151,1000)+(F(47,40)+ov)*F(4,9)<1
    assert F(93,100)-F(1,m**4)>F(929,1000)
    R=F(4,9)*(1+F(1,2*m-4));C=1+F(1,A)+F(2,m**4);be=F(m,4*m-2)
    assert R<1 and F(929,1000)*R<C
    assert 1-C*(2*R+be)+F(929,1000)*R*R>F(1,50)

if __name__=='__main__':
    scalar_checks();print('PASS rational margins',flush=True)
    bad=[];good=0;direct=0
    for m in range(2,40):
        for x in range(1,m//2+1):
            for z in range(x,m//2+1):
                if cert(m,x,z)=='PASS':good+=1
                elif small(m,x,z):direct+=1
                else:bad.append((m,x,z,cert(m,x,z,points=())))
        if m%5==0:print('small through',m,good,len(bad),flush=True)
    print('small transport',good,'carry',direct,'fail',bad,flush=True)
    assert not bad
    count=0
    for m in (40,41,60,100,200,1000):
        for x,z in sorted({(1,1),(1,m//2),(m//2,m//2),(m//3,m//2),(2,2)}):
            assert cert(m,x,z)=='PASS',(m,x,z,cert(m,x,z,points=()))
            count+=1
    print('PASS analytic-region edge samples',count,flush=True)
