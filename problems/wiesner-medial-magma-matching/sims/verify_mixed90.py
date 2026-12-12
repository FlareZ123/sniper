"""Rational support certificate; no numerical optimizer is needed for replay."""
from fractions import Fraction as F
from bisect import bisect_left
from pathlib import Path
import json,gzip
from exact90 import TS,GRID,N,TS0,check_test,sqrt_up,read_b64

T=[F(t,GRID) for t in TS]
S=10**10
ZERO=[F(0)]*N
D=F(177,25)

def vector(x): return [F(x.get(t,0)) for t in TS]
def widen(a): return vector(dict(zip([8*t for t in TS0],a)))
def old_row(row,v=F(1)):
    a,b,b0,k,ycap,dcap=row
    return (widen(a),widen(b),b0,k,ZERO,ZERO,ZERO,v,ycap,dcap)

def load_exact(root):
    import verify_joint16 as base
    from verify_charge_capped50 import check_test as check50
    assert base.TS==TS0
    old=base.make_rows(json.load(open(root/'joint16_tests.json')))
    rows={i:old_row((*x,F(0),F(10),F(10))) for i,x in enumerate(old)}
    assert len(rows)==29
    data=json.load(gzip.open(root/'joint50_unified_data.json.gz','rt'))
    cnt=0
    for i,t in enumerate(data['tests'],29):
        if 'vbound' in t: assert F(*t['dmax'])*(1-F(*t['vbound']))**2<=1
        row,c=check50(t);cnt+=c;rows[i]=old_row(row,F(*t.get('vbound',[1,1])))
    assert len(rows)==41
    print('PASS inherited charge-capped profiles',cnt,flush=True)
    return rows

def add_test(rows,name,t):
    row,cnt=check_test(t);print('PASS profile',name,cnt,flush=True)
    a,b,b0,k,ycap,dcap=row;kap=t['kappa'];kg=kap[1:] if isinstance(kap,list) else [0]*len(t['ts'])
    def prices(xs):return vector(dict(zip(t['ts'],[F(x,t['den']) for x in xs])))
    rows[name]=(a,b,b0,k,prices(kg),prices(t.get('eta',[0]*len(kg))),prices(t.get('theta',[0]*len(kg))),F(*t['vbound']),ycap,dcap)
    return cnt

def lower(u,d):
    z=1-u+u**3/d;assert z>0
    return u/sqrt_up(d)*z

def down(x):return F(x.numerator*S//x.denominator,S)
def up(x):return -down(-x)

def tangent(rows,cert,u,b,d,scale):
    L=lower(u,d);w=[F(0)]*(5*N);J=F(0)
    for key,lam,q,C,Ft,W in cert:
        a,B,b0,k,kg,eta,th,v,Y,D=rows[key];assert b<=Y and d<=D,(key,b,Y,d,D)
        lam=F(lam,scale);assert lam>=0
        J+=lam*(1+b0+sum(B)-k*L*L)
        gcoef=u*u/(d*v);fcoef=1/(d*v);wcoef=u*u/(d*v)**2
        for i in range(N):
            q0=F(q.get(str(i),0),scale);c0=F(C.get(str(i),0),scale);f0=F(Ft.get(str(i),0),scale);w0=F(W.get(str(i),0),scale)
            assert 0<=q0<=1 and min(c0,f0,w0)>=0
            H=a[i]-B[i];tau=2*B[i]+2*H*q0 if H>=0 else a[i]+B[i]
            w[i]+=lam*2*a[i];w[N+i]+=lam*tau;w[2*N+i]+=lam*2*gcoef*kg[i]*c0;w[3*N+i]+=lam*2*fcoef*eta[i]*f0;w[4*N+i]+=lam*2*wcoef*th[i]*w0
            J+=lam*(max(F(0),H)*q0*q0+gcoef*kg[i]*c0*c0+fcoef*eta[i]*f0*f0+wcoef*th[i]*w0*w0)
    assert min(w)>=0
    return [list(map(down,w[i*N:(i+1)*N])) for i in range(5)],up(J),L

def pool(K,W):
    blocks=[]
    for k,w in zip(K,W):
        assert k>0
        blocks.append((k,w))
        while len(blocks)>1 and blocks[-2][1]*blocks[-1][0]>blocks[-1][1]*blocks[-2][0]:
            k1,w1=blocks.pop();k2,w2=blocks.pop();blocks.append((k1+k2,w1+w2))
    return [(k,w,F(1)) for k,w in blocks if w>0]

def water(E,blocks):
    assert E>=0
    if not blocks:return F(0)
    seq=sorted((k*cap/w,k,w,cap) for k,w,cap in blocks if cap>0 and w>0)
    Q=sum((w*w/k for _,k,w,cap in seq),F(0)); val=F(0)
    for t,k,w,cap in seq:
        if E<=Q*t*t:return val+sqrt_up(E*Q,S)
        E-=k*cap*cap;Q-=w*w/k;val+=w*cap
        assert E>=0
    return val

def stepweights(omega,eta,theta,kk,r,c):
    W=[];cum=F(0)
    for i in range(kk):
        w=omega[i]-cum/T[i];cum+=eta[i]+c*theta[i];W.append(w+cum/(T[i+1] if i+1<kk else r))
    return W

def verify_support(w,J,L,b,den=GRID,depth=16,slack=F(1,10**9)):
    omega,tau,zeta,eta,theta=w;lim=L-J-slack;inv=1/(b*b)
    assert den%GRID==0 and F(1,4)+4*inv>1
    maxseen=None;visited=0
    for j in range(den//4+1,den//2+1):
        l=F(j-1,den);r=F(j,den);h=min(r,max(l,1/b));E=1-h-inv/h
        if E<0:continue
        n=bisect_left(T,r);kk=n-int(n>0 and T[n-1]==l);K=[(1/T[i]-1/(T[i+1] if i+1<n else l))*inv for i in range(kk)]
        chi=1-sum(zeta[:n]);ccap=sqrt_up(min(E,1-2*l),S);tail=sum(tau[n:]);stack=[(F(0),ccap,0)]
        while stack:
            lo,hi,d=stack.pop();visited+=1
            if lo*lo>E:continue
            W=stepweights(omega,eta,theta,kk,r,lo);blocks=pool(K,W);base=-sum(W)-tail
            u1=base+min(chi,F(0))*lo+water(E,blocks+([(F(1),chi,hi)] if chi>0 else []))
            if u1<lim:
                maxseen=u1 if maxseen is None else max(maxseen,u1);continue
            u2=base+max(chi*lo,chi*hi)+water(E-lo*lo,blocks)
            if u2<lim:
                maxseen=u2 if maxseen is None else max(maxseen,u2);continue
            assert d<depth,('unproved charge box',j,lo,hi,min(u1,u2)+J-L)
            mid=(lo+hi)/2;stack.append((lo,mid,d+1));stack.append((mid,hi,d+1))
    assert maxseen is not None
    return L-J-maxseen,visited

def scalar_tail(d):
    y=F(23,10);z=1-y+y**3/d
    assert 2<d<8 and -1+8/d>0 and -1+12/d>0
    assert y*y/d*z*z+2/y>1 and 2*y/d*z*z+2*y*y/d*z*(-1+3*y*y/d)-2/y**2>0

def verify():
    root=Path(__file__).parent
    rows=load_exact(root)
    tests=read_b64(root/'mixed90_tests.b64');cnt=0
    for name,t in tests.items():cnt+=add_test(rows,name,t)
    cover=read_b64(root/'mixed90_cover.b64');assert F(*cover['d'])==D
    scale=cover['scale'];assert isinstance(scale,int) and scale>0
    scalar_tail(D);x=20000;mins=[];visited=0
    for u,b,k in cover['boxes']:
        assert u==x and u<b<=23000 and all(isinstance(z,int) for z in (u,b,k))
        a,bb=F(u,10000),F(b,10000)
        if k==0:
            L=lower(a,D);U=sqrt_up(1-2/bb);assert L>U;gap=L-U
        else:
            w,J,L=tangent(rows,cover['anchors'][str(k)],a,bb,D,scale)
            gap,nn=verify_support(w,J,L,bb);visited+=nn
        assert gap>0;mins.append(gap);x=b
        print('PASS interval',u,b,'margin floor 1e-10',int(gap*S),flush=True)
    assert x==23000
    print('PASS unified coefficient',D,'new exact endpoint-gate comparisons',cnt,'intervals',len(mins),'charge-box visits',visited,'minimum margin floor 1e-10',int(min(mins)*S),flush=True)

if __name__=='__main__':verify()
