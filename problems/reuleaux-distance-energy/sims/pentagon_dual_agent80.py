#!/usr/bin/env python3
"""Exact regular Reuleaux pentagon signed zero-mass witness. Run without -O."""
from regular_reuleaux_intervals_agent80 import *
from pathlib import Path
import hashlib, base64, zlib
T=W=10**18;N=5;DEN=2*N*W*S
PI=pi_interval();alpha=PI/(2*N);ca=trig(alpha,True);sa=trig(alpha)
R=I(1)/(2*ca);EX=-ca;EY=sa;FX=-sa;FY=-ca
U=trig(alpha/2)/trig(alpha/2,True)
ROT=[(trig(PI*F(2*j,N),True),trig(PI*F(2*j,N))) for j in range(N)]

def data():
    p=Path(__file__).with_name('pentagon_dual_data_agent80.b64')
    d=zlib.decompress(base64.b64decode(p.read_bytes()));
    assert hashlib.sha256(d).hexdigest()=='5743f2017b1dbe9b8061dc44e59e84f7f829afb694c5778cd47eaa6f17864e12';rows=[tuple(map(int,l.split())) for l in d.decode().splitlines() if l and not l.startswith('#')]
    print('raw data sha256',hashlib.sha256(d).hexdigest(),flush=True)
    assert len(rows)==533 and rows[0][0]==0
    assert all(0<=a<b for (a,_),(b,_) in zip(rows,rows[1:]))
    assert rows[-1][0]*S<U.l*T
    assert sum(w for _,w in rows)==0
    assert sum(abs(w) for _,w in rows)<58000*W
    return rows

def atoms(rows):
    out=[];off=[]
    for i,(k,w) in enumerate(rows):
        if not w:continue
        t=I(F(k,T));q=t.sq();den=1+q
        x=R+((1-q)*EX+2*t*FX)/den
        y=((1-q)*EY+2*t*FY)/den
        for ref in (0,1):
            yy=-y if ref else y
            for j,(c,s) in enumerate(ROT):
                X=c*x-s*yy-R;Y=s*x+c*yy
                A=(EX-X).sq()+(EY-Y).sq()
                B=-4*(FX*X+FY*Y)
                C=(-EX-X).sq()+(-EY-Y).sq()
                RR=(1-X.sq()-Y.sq()).sq()
                # For positive k the only images on the original circle
                # are the two j=0 images. For the vertex k=0, the other
                # two same-circle images are j=1 nonref and j=N-1 ref.
                a=(A.l,A.h,B.l,B.h,C.l,C.h,RR.l,RR.h,w)
                out.append(a)
                if j!=0 and (i!=0 or j!=(N-1 if ref else 1)):
                    off.append(a)
    return out,off

def sqrtfloor(x):return isqrt(max(0,x)*S)
def sqrtceil(x):
    assert x>=0
    v=isqrt(x*S)
    return v+int(v*v<x*S)

def evalF(k,out):
    kk=k*k;kt=k*T;tt=T*T;z=0
    for al,ah,bl,bh,cl,ch,rl,rh,w in out:
        ql=(al*tt+bl*kt+cl*kk)//tt
        qh=ceildiv(ah*tt+bh*kt+ch*kk,tt)
        z+=w*(sqrtfloor(ql) if w>=0 else sqrtceil(qh))
    return z

def curvature(a,b,off):
    # m=(a+b)/(2T), h=(b-a)/(2T). All quantities in this
    # function have scale S; signed sums also have weight scale W.
    m=a+b;h=b-a;t=2*T;t2=t*t;mm=m*m;mt=m*t;hh=h*h;K=0
    for al,ah,bl,bh,cl,ch,rl,rh,w in off:
        pl=(bl*t+2*cl*m)//t
        ph=ceildiv(bh*t+2*ch*m,t)
        p=max(abs(pl),abs(ph))
        if w>=0:
            q=(al*t2+bl*mt+cl*mm)//t2-ceildiv(p*h,t)
            if q<=0:return None
            d=q*sqrtfloor(q)//S
            if d<=0:return None
            K+=w*ceildiv(rh*S,d)
        else:
            q=ceildiv(ah*t2+bh*mt+ch*mm+p*h*t+ch*hh,t2)
            d=ceildiv(q*sqrtceil(q),S)
            assert d>0
            K+=w*(rl*S//d)
    return max(0,K)

def verify():
    rows=data();out,off=atoms(rows)
    nodes=[k for k,_ in rows];fs={k:evalF(k,out) for k in nodes}
    target=ceildiv(2*DEN,10**8)
    assert min(fs.values())>target
    stack=[(a,b,0) for a,b in zip(nodes,nodes[1:])];accepted=0;worst=DEN;depthmax=0
    while stack:
        a,b,dep=stack.pop();H=curvature(a,b,off)
        lb=None if H is None else min(fs[a],fs[b])-ceildiv(H*(b-a)**2,8*T*T)
        if lb is not None and lb>=target:
            accepted+=1;worst=min(worst,lb);depthmax=max(depthmax,dep)
        else:
            assert dep<20 and b-a>1,(a,b,dep,lb)
            m=(a+b)//2
            fs[m]=evalF(m,out)
            assert fs[m]>target,(m,fs[m])
            stack.extend([(a,m,dep+1),(m,b,dep+1)])
    last=nodes[-1];tail=F(U.h,S)-F(last,T)
    assert 0<tail<F(1,10**14)
    tv=F(sum(abs(w) for _,w in rows),W)
    assert F(fs[last],2*DEN)-2*tv*tail>F(1,10**8)
    print('PASS pentagon U_sigma >= 1e-8, mass zero, TV < 58000')
    print('nodes',len(nodes),'accepted intervals',accepted,'max depth',depthmax,
          'minimum node lower',float(F(min(fs.values()),DEN)),
          'minimum interval F lower',float(F(worst,DEN)),
          'TV',float(tv),'tail',float(tail))

if __name__=='__main__':verify()
