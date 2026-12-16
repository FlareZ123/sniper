#!/usr/bin/env python3
"""A36 repeated-port universal profile certificate; standard library only."""
from itertools import product
from functools import lru_cache

# One repeated internal port with two exterior incidences; real degree=full-2.
# state c,h,m,l,fa,fb,I,C,delta_real,Q
@lru_cache(maxsize=None)
def sides(d,a,counts,port,ps,adj,pt,side,threshold,higher_pin=False):
    out=[]
    for I in [0,1]:
      have=tuple(int(adj and I and pt==t) for t in range(3))
      miss=tuple(int(adj and not I and pt==t) for t in range(3))
      rr=[range(have[t],counts[t]-miss[t]+1) for t in range(3)]
      for c in [0,1]:
       for h,m,l in product(*rr):
        P=h+m+l
        nonport_mixed=(l-have[2] if a%8==1 else h+m-have[0]-have[1])
        pinC=(a*c+3*h-5*m-l) if side==0 else (-a*c-3*h+5*m+l)
        cost=3 if side==0 else 1
        fmax=(threshold//3-pinC)//cost
        if fmax<0:continue
        for f in range(fmax+1):
         C=pinC+cost*f;z=c+P+f
         if z==0:
          if threshold>=0 and not I:out.append((c,h,m,l,0,0,I,C,0,0))
          continue
         for fa in range(f+1):
          fb=f-fa
          if I and not adj and (fa if ps==0 else fb)==0:continue
          alpha=c+fa;beta=z-alpha
          D=d*z+2*nonport_mixed+I*(port[0]-2-d)
          if d==3 and a%8==5 and counts[0]+counts[1]==0 and not adj and P==3:D+=4
          if higher_pin and l==2:D+=4
          M=fa*beta+c*P
          if I and port[1]:
           potential=(beta if ps==0 else alpha if adj else fa)
           cap=port[0]-2-int(adj and not c)
           M-=max(0,potential-cap)
          delta=max(3,D-2*M,d-P if c else P)
          delta+=(z-delta)%2
          Q=delta+3*C
          if Q<=threshold:out.append((c,h,m,l,fa,fb,I,C,delta,Q))
    return tuple(out)

def joint(d,a,counts,port,ps,adj,pt,sigma,x,y,higher_pin=False):
    cx,hx,mx,lx,fxa,fxb,Ix,Cx,dx,Qx=x
    cy,hy,my,ly,fya,fyb,Iy,Cy,dy,Qy=y
    if cx+cy>1 or Ix+Iy>1:return None
    pins=(hx+hy,mx+my,lx+ly)
    if any(pins[t]>counts[t] for t in range(3)):return None
    I=Ix+Iy
    if adj and not I and counts[pt]==pins[pt]:return None
    C=Cx+Cy
    if C>-4:return None
    c=cx+cy;P=sum(pins);Px=hx+mx+lx;Py=hy+my+ly
    za=c+fxa+fya;zb=P+fxb+fyb;z=za+zb
    if z==0:return None
    nonport_mixed=(pins[2]-int(adj and I and pt==2)) if a%8==1 else (pins[0]+pins[1]-int(adj and I and pt<2))
    D=d*z+2*nonport_mixed+I*(port[0]-2-d)
    if d==3 and a%8==5 and counts[0]+counts[1]==0 and not adj and P==3:D+=4
    if higher_pin and pins[2]==2:D+=4
    M=(za-c)*zb+c*P
    Same=fxa*(fxb+Px)+fya*(fyb+Py)+cx*Px+cy*Py
    if I and port[1]:
      potential=(zb if ps==0 else za if adj else za-c)
      M-=max(0,potential-(port[0]-2-int(adj and not c)))
      sc,sa,sb=(cx,fxa,fxb+Px) if Ix else (cy,fya,fyb+Py)
      potential=(sb if ps==0 else sc+sa if adj else sa)
      Same-=max(0,potential-(port[0]-2-int(adj and not sc)))
    E=cx*Py+cy*Px
    B=max(D-2*Same,dx+dy)
    Delta=max(3,D-2*M,d-P if c else P)
    Delta+=(z-Delta)%2
    b=max(Delta,B-2*E);b+=(z-b)%2
    tau=b//3 if c else min(b//3,1+(b-max(3,P))//3)
    q=C+max(B,b+2*E)-2*tau+2*I*(1-sigma)
    full=None
    if c and P==d and I and z>=2*d and z%2==0 and za>=d and zb>=d:
       full=C+max(B,2*E,6 if any(x[:7]) and any(y[:7]) else 0)+2*(1-sigma)
    return q,full,(C,D,M,Same,E,B,Delta,b,tau,z,za,zb)

def certify(d,a,counts,port,ps,adj,pt,sigma,higher_pin=False):
    if higher_pin:
        assert (d,a,counts,port,ps,adj,pt,sigma)==(3,-3,(1,0,2),(5,True),1,1,0,1)
    hp,hm,lo=counts
    if 3*(d-1)+a+3*hp-5*hm-lo<0:return False,('full X not covered',)
    if d-1-a-3*hp+5*hm+lo<0:return False,('full Y not covered',)
    xs0=sides(d,a,counts,port,ps,adj,pt,0,-1,higher_pin)
    ys0=sides(d,a,counts,port,ps,adj,pt,1,-1,higher_pin)
    mx=min([0]+[x[-1] for x in xs0]);my=min([0]+[y[-1] for y in ys0])
    if mx+my>-12:return True,('separate',mx,my,len(xs0),len(ys0))
    xs=sides(d,a,counts,port,ps,adj,pt,0,-12-my,higher_pin)
    ys=sorted(sides(d,a,counts,port,ps,adj,pt,1,-12-mx,higher_pin),key=lambda x:x[-1])
    n=0
    for x in xs:
      for y in ys:
        if x[-1]+y[-1]>-12:break
        a0=joint(d,a,counts,port,ps,adj,pt,sigma,x,y,higher_pin)
        if a0 is None:continue
        n+=1
        q,full,details=a0
        if q<=-4 or (full is not None and full<=-4):return False,('profile',x,y,a0,mx,my,len(xs),len(ys),n)
    return True,('joint',mx,my,len(xs),len(ys),n)

def portcats(d):
    if d==3:return [(5,True),(7,False),(9,False)]
    return [(e,True) for e in range(5,d+2,2)]+[(d+2,False),(d+4,False)]

def candidates(d,m,port,adj,sigma):
    for a in sorted([a for a in range(-d,d+1,2) if a%4==1],key=lambda a:(m if a%8==1 else d-m, abs(a),0 if a%8==1 else 1)):
      k=m if a%8==1 else d-m
      p_high=adj and (((port[0]-d)%4==0)==(a%8==1))
      for nminus in range(k+1):
       hp=k-nminus;hm=nminus;lo=d-k
       if hm>hp+1:continue
       if d==3 and hm and a%8==1 and hm>int(p_high):continue
       for pt in ([0,1] if p_high else [2] if adj else [-1]):
        if pt>=0 and not [hp,hm,lo][pt]:continue
        if d==3 and hm and a%8==1 and pt!=1:continue
        if adj and port[1] and abs([3,-5,-1][pt])==port[0] and sigma:continue
        yield a,(hp,hm,lo),pt

def run(d):
    bad=[];n=0;tries=0
    for ps,adj in [(0,0),(1,0),(1,1)]:
     for port in portcats(d):
      same=int(adj and (port[0]-d)%4==0)
      for m in range(same,d-adj+same+1):
       for sigma in [0,1]:
        n+=1;found=False
        for a,counts,pt in candidates(d,m,port,adj,sigma):
          ok,desc=certify(d,a,counts,port,ps,adj,pt,sigma)
          tries+=1
          if ok:found=True;break
        if not found:bad.append((ps,adj,port,m,sigma))
        sides.cache_clear()
    print('d',d,'configs',n,'bad',len(bad),'tries',tries,flush=True)
    for b in bad:print('residual cubic configuration',b,flush=True)
    expected_n={3:66,5:102,7:184,9:290}
    assert n==expected_n[d]
    assert bad==([(1,1,(5,True),2,1)] if d==3 else [])
    if d==3:
        ok,desc=certify(3,-3,(1,0,2),(5,True),1,1,0,1,True)
        assert ok,desc
        print('higher nonport pin strengthened certificate:',desc,flush=True)
    return bad

if __name__=='__main__':
 import sys
 for d in map(int,sys.argv[1:] or [3,5,7,9]):run(d)
