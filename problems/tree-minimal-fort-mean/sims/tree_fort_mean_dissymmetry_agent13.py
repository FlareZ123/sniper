#!/usr/bin/env python3
"""Independent grouped-state interval replay; optional NetworkX unrooted diagnostics."""
from collections import Counter
from fractions import Fraction as Q
from math import comb, prod
N=16
P=Q(13248,10000)
SCALE=10**20

def enumerate_states(N):
    by={1:Counter({(1,1,0,0):1})}
    for n in range(2,N+1):
        pool=[(i,x,t) for i in by for x,t in by[i].items()]
        out=Counter()
        def visit(j,left,B,S,C,D,H,weight):
            if not left:
                out[B+S,B,C,D+H]+=weight
                return
            for k in range(j,len(pool)):
                i,(a,b,c,d),t=pool[k]
                if i>left:break
                B1,S1,C1,D1,H1=B,S,C,D,H
                for m in range(1,left//i+1):
                    B1,S1,C1,D1,H1=B1*c,S1*c+B1*b,C1+a,D1+d,H1+C1*a
                    visit(k+1,left-m*i,B1,S1,C1,D1,H1,weight*comb(t+m-1,m))
        visit(0,n-1,1,0,0,0,0,1)
        by[n]=out
    return by

def exp_interval(t):
    assert 0<=t<=2
    term=Q(1); ans=term
    for i in range(1,29):
        term*=t/i; ans+=term
    return ans,ans+term*t/29/(1-t/30)
def log_interval(v):
    assert 0<=v<1
    s=sum(v**k/k for k in range(2,20))
    return s,s+v**20/(20*(1-v))
def rounded(x,upper):
    a=x*SCALE
    return Q(-((-a.numerator)//a.denominator) if upper else a.numerator//a.denominator,SCALE)
def I(x):return Q(x),Q(x)
def plus(*args):return sum(x[0] for x in args),sum(x[1] for x in args)
def times(*args):
    assert all(0<=x[0]<=x[1] for x in args)
    return prod(x[0] for x in args),prod(x[1] for x in args)
def inv(a):
    assert a[0]>0
    return 1/a[1],1/a[0]
def sub(a,b):return a[0]-b[1],a[1]-b[0]
def hull_endpoints(a,b):return tuple((x[0],y[1]) for x,y in zip(a,b))
def round_pair(lo,hi):return rounded(lo,False),rounded(hi,True)

def tails(z,by,alpha=3,weighted=True,derivative=False):
    L=E=F=H=I(0)
    for n,ctr in by.items():
        w=z**n; wp=n*w/z; count=sum(ctr.values())
        if derivative:
            term=count*w*wp/(1-w); L=plus(L,round_pair(term,term))
        else:
            lo,hi=log_interval(w); L=plus(L,round_pair(count*lo,count*hi))
        if not weighted:continue
        cc=Counter(); bc=Counter(); at=0
        for (a,b,c,d),m in ctr.items():
            cc[c]+=m; bc[c]+=m*b; at+=a*m
        for c,m in cc.items():
            if not c:continue
            v=c*w; vp=c*wp
            if derivative:
                e=m*v*vp/(1-v); f=bc[c]*(wp*v/(1-v)+w*vp/(1-v)**2)
                E=plus(E,round_pair(e,e))
            else:
                lo,hi=log_interval(v); E=plus(E,round_pair(m*lo,m*hi))
                f=bc[c]*w*v/(1-v)
            F=plus(F,round_pair(f,f))
        h=at*wp*w*(2-w)/(1-w)**2 if derivative else at*w*w/(1-w)
        H=plus(H,round_pair(h,h))
    N=max(by)
    def rem(u,v):
        assert u<1 and v<1
        return u**(N+1)/((1-u)*(1-v**(N+1)))
    def drem(u,v,power):
        assert u<1 and v<1
        return u**(N+1)*((N+1)-N*u)/((1-u)**2*z*(1-v**(N+1))**power)
    if derivative:
        L=plus(L,(Q(0),drem(alpha*z*z,z,1)))
        if weighted:
            E=plus(E,(Q(0),drem(alpha*P*P*z*z,P*z,1)))
            F=plus(F,(Q(0),2*drem(alpha*P*P*z*z,P*z,2)))
            H=plus(H,(Q(0),2*drem(alpha*P*z*z,z,2)))
    else:
        L=plus(L,(Q(0),rem(alpha*z*z,z)/2))
        if weighted:
            E=plus(E,(Q(0),rem(alpha*P*P*z*z,P*z)/2))
            F=plus(F,(Q(0),rem(alpha*P*P*z*z,P*z)))
            H=plus(H,(Q(0),rem(alpha*P*z*z,z)))
    return L,E,F,H

def check_prerequisite_constants():
    pl,ph=Q(13247,10000),P
    assert pl**3-pl-1<0<ph**3-ph-1
    b,q,u=Q(999,1000),Q(984,1000),Q(991,1000)
    r=1/pl**2; s=1-1/ph**2 # outward upper bounds
    assert Q(5,4)<pl*b<ph*b<Q(4,3)
    assert q+(1-q)/pl<b
    assert 4/(pl**5*b**3)<q
    assert q+(1-u)/pl<u
    assert 2*r/(2-r)<Q(4,5)<(b-u)/(1-u)*b
    assert 3*r/2<b
    assert 1/ph>s
    assert s*s+r*r+r/pl<b
    assert s+r**3<b*b and s*s+r**3+2*r*r/pl<b*b
    assert 4*r/(3*b)<1 and s+(r+3/pl)*(r/b)**3<1

def critical_brackets(by):
    z=Q(1,3); L=tails(z,by,alpha=4,weighted=False)[0]
    assert z*exp_interval(1+L[1])[1]<1
    rho0,rho1=Q(3383,10000),Q(3384,10000)
    assert rho0*exp_interval(1+tails(rho0,by,weighted=False)[0][1])[1]<1
    assert rho1*exp_interval(1+tails(rho1,by,weighted=False)[0][0])[0]>1
    r0,r1=Q(3089,10000),Q(3091,10000)
    for z,rl,rh,yl,yh in [
       (r0,Q(603965,10**6),Q(603966,10**6),Q(6933,10000),Q(6935,10000)),
       (r1,Q(605118,10**6),Q(605119,10**6),Q(6925,10000),Q(6927,10000))]:
        (ll,lh),(el,eh),(fl,fh),(hl,hh)=tails(z,by)
        assert z*exp_interval(rl+ll)[0]>rl and z*exp_interval(rh+lh)[1]<rh
        assert rh*yl*(1+fh+2*yl)<1 and rl*yh*(1+fl+2*yh)>1
        if z==r0:
            y=(yl+yh)/2
            f=z*exp_interval(eh+rh*hh+rh*((1+fh)*y+y*y))[1]
            assert y-f>Q(46,100000)
        else:
            f=z*exp_interval(el+rl*hl+rl*((1+fl)*yl+yl*yl))[0]
            assert f-yh>Q(95,100000)
    return (r0,r1),(rho0,rho1),(Q(603965,10**6),Q(605119,10**6)),(Q(6925,10000),Q(6935,10000))

def prefactor(by,ri,rhoi,R,y):
    L,E,F,H=hull_endpoints(tails(ri[0],by),tails(ri[1],by))
    Lp,Ep,Fp,Hp=hull_endpoints(tails(ri[0],by,derivative=True),tails(ri[1],by,derivative=True))
    Rp=times(R,plus(inv(ri),Lp),inv(sub(I(1),R)))
    Gp=plus(Ep,times(Rp,H),times(R,Hp))
    q=plus(I(1),F); a=times(y,plus(q,y))
    T=plus(inv(ri),Gp,times(Rp,a),times(R,Fp,y))
    k2=times(I(2),ri,y,T,inv(plus(inv(y),times(I(2),R,y))))
    h=plus(Fp,times(plus(inv(ri),Gp,times(Rp,a)),plus(q,times(I(2),y))))
    Lprho=hull_endpoints(tails(rhoi[0],by,weighted=False,derivative=True),tails(rhoi[1],by,weighted=False,derivative=True))[0]
    hR=plus(inv(rhoi),Lprho); kR2=times(I(2),rhoi,hR)
    c2=times(ri,ri,k2,h,h,inv(times(rhoi,rhoi,kR2,hR,hR)))
    assert Q(676,100)**2<c2[0]<=c2[1]<Q(686,100)**2
    print("PASS exact prefactor bracket 6.76 < c < 6.86")

def check_dissymmetry(by):
    R=[0]+[sum(by[n].values()) for n in range(1,N+1)]
    assert R[1:]==[1,1,2,4,9,20,48,115,286,719,1842,4766,12486,32973,87811,235381]
    A,B,C,D=([0]+[sum(s[i]*t for s,t in by[n].items()) for n in range(1,N+1)] for i in range(4))
    U=[0]; S=[0]
    for n in range(1,N+1):
        diagonal=R[n//2] if n%2==0 else 0
        x=sum(R[i]*R[n-i] for i in range(1,n))-diagonal
        assert x%2==0
        U.append(R[n]-x//2)
        d=sum(t*(2*a*c+b*b+2*d) for (a,b,c,d),t in by[n//2].items()) if n%2==0 else 0
        x=sum(B[i]*B[n-i] for i in range(1,n))-d
        assert x%2==0
        S.append(A[n]+D[n]-sum(A[i]*C[n-i]+R[i]*D[n-i] for i in range(1,n))-x//2)
    assert U[13:]==[1301,3159,7741,19320] and S[13:]==[20561,56857,158151,446258]
    print("PASS exact weighted dissymmetry coefficients",list(zip(U[1:],S[1:])))
    try:import networkx as nx
    except ImportError:return
    def state(G,v,parent=None):
        s=[state(G,w,v) for w in G[v] if w!=parent]
        b=prod(x[2] for x in s)
        a=b+sum(x[1]*prod(y[2] for j,y in enumerate(s) if i!=j) for i,x in enumerate(s))
        c=sum(x[0] for x in s)
        d=sum(x[3] for x in s)+sum(x[0]*y[0] for i,x in enumerate(s) for y in s[i+1:])
        return a,b,c,d
    count=0
    for n in range(1,13):
        trees=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        f=[a+d for a,b,c,d in (state(G,0) for G in trees)]
        assert len(f)==U[n] and sum(f)==S[n]
        count+=len(f)
    print("PASS direct unrooted tree enumeration",count)

if __name__=="__main__":
    check_prerequisite_constants()
    by=enumerate_states(N)
    brackets=critical_brackets(by)
    print("PASS exact rho and r brackets")
    prefactor(by,*brackets)
    check_dissymmetry(by)
