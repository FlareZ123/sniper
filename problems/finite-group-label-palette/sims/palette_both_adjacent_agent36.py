#!/usr/bin/env python3
"""Finite profile certificate for the A36 both-adjacent same-shore theorem.
Standard library only. Run with no arguments to replay all seven degrees.
The unresolved configurations are failures of sufficient certificates, not graph counterexamples.
"""
from itertools import product
from functools import lru_cache

# Full port degree category (lower, exact); pin 0=high+3,1=high-5,2=low-1.
# State c,h,m,l,fa,fb,mask,C,delta_real,Q.
@lru_cache(maxsize=None)
def sides(d,a,counts,ports,ptypes,side,threshold):
    result=[]
    for mask in range(4):
      have=tuple(sum(1 for i in range(2) if mask>>i&1 and ptypes[i]==t) for t in range(3))
      miss=tuple(sum(1 for i in range(2) if not(mask>>i&1) and ptypes[i]==t) for t in range(3))
      rr=[range(have[t],counts[t]-miss[t]+1) for t in range(3)]
      I=mask.bit_count()
      port_adjust=sum(ports[i][0]-1-d for i in range(2) if mask>>i&1)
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
          if threshold>=0:result.append((c,h,m,l,0,0,mask,C,0,0))
          continue
         # A whole-graph side is handled separately by its nonnegative C.
         for fa in range(f+1):
          alpha=c+fa;beta=z-alpha
          D=d*z+2*nonport_mixed+port_adjust
          M=fa*beta+c*P
          for i in range(2):
           if mask>>i&1 and ports[i][1]:M-=max(0,alpha-(ports[i][0]-1-(1-c)))
          delta=max(2 if I==1 else 3,D-2*M,d-P if c else P)
          delta+=(z-I-delta)%2
          Q=delta+3*C
          if Q<=threshold:result.append((c,h,m,l,fa,f-fa,mask,C,delta,Q))
    return tuple(result)

def joint(d,a,counts,ports,ptypes,sigma,x,y):
    cx,hx,mx,lx,fxa,fxb,maskx,Cx,dx,Qx=x
    cy,hy,my,ly,fya,fyb,masky,Cy,dy,Qy=y
    if cx+cy>1 or maskx&masky:return None
    pins=(hx+hy,mx+my,lx+ly)
    if any(pins[t]>counts[t] for t in range(3)):return None
    mask=maskx|masky
    if any(counts[t]-pins[t]<sum(1 for i in range(2) if not(mask>>i&1) and ptypes[i]==t) for t in range(3)):return None
    C=Cx+Cy
    if C>-4:return None
    c=cx+cy;P=sum(pins);Px=hx+mx+lx;Py=hy+my+ly
    za=c+fxa+fya;zb=P+fxb+fyb;z=za+zb
    if z==0:return None
    I=mask.bit_count();virt=int(I==2)
    vbad=int(virt and ((maskx==3 or masky==3) != bool(sigma)))
    mixed_total=(pins[2]-sum(1 for i in range(2) if mask>>i&1 and ptypes[i]==2)) if a%8==1 else (pins[0]+pins[1]-sum(1 for i in range(2) if mask>>i&1 and ptypes[i]<2))
    D=d*z+2*mixed_total+sum(ports[i][0]-d for i in range(2) if mask>>i&1)
    M=(za-c)*zb+c*P+virt
    Same=fxa*(fxb+Px)+fya*(fyb+Py)+cx*Px+cy*Py+virt-vbad
    for i in range(2):
      if not(mask>>i&1) or not ports[i][1]:continue
      real=ports[i][0]-1
      M-=max(0,za-(real-(1-c)))
      sc,sa=(cx,cx+fxa) if maskx>>i&1 else (cy,cy+fya)
      Same-=max(0,sa-(real-(1-sc)))
    E=cx*Py+cy*Px+vbad
    B=max(D-2*Same,dx+dy+(1 if I==1 else 2*vbad))
    Delta=max(3,D-2*M,d-P if c else P)
    Delta+=(z-Delta)%2
    b=max(Delta,B-2*E);b+=(z-b)%2
    tau=b//3 if c else min(b//3,1+(b-max(3,P))//3)
    q=C+max(B,b+2*E)-2*tau
    full=None
    if c and P==d and I==2 and z>=2*d+2 and z%2==0 and za>=d and zb>=d:
       full=C+max(B,2*E,4 if any(x[:7]) and any(y[:7]) else 0)
    return q,full,(C,D,M,Same,E,B,Delta,b,tau,z,za,zb)

def certify(d,a,counts,ports,ptypes,sigma):
    hp,hm,lo=counts
    if 3*(d+1)+a+3*hp-5*hm-lo<0:return False,('full X not covered',)
    if d+1-a-3*hp+5*hm+lo<0:return False,('full Y not covered',)
    xs0=sides(d,a,counts,ports,ptypes,0,-1)
    ys0=sides(d,a,counts,ports,ptypes,1,-1)
    mx=min([0]+[x[-1] for x in xs0]);my=min([0]+[y[-1] for y in ys0])
    if mx+my>-12:return True,('separate',mx,my,len(xs0),len(ys0))
    xs=sides(d,a,counts,ports,ptypes,0,-12-my)
    ys=sorted(sides(d,a,counts,ports,ptypes,1,-12-mx),key=lambda x:x[-1])
    n=0
    for x in xs:
      for y in ys:
        if x[-1]+y[-1]>-12:break
        a0=joint(d,a,counts,ports,ptypes,sigma,x,y)
        if a0 is None:continue
        n+=1
        q,full,details=a0
        if q<=-4 or (full is not None and full<=-4):return False,('profile',x,y,a0,mx,my,len(xs),len(ys),n)
    return True,('joint',mx,my,len(xs),len(ys),n)

def portcats(d):
    if d==3:return [(3,True),(5,False),(7,False)]
    return [(e,True) for e in range(3,d,2)]+[(d,False),(d+2,False)]

def candidates(d,m,ports,sigma):
    for a in sorted([a for a in range(-d,d+1,2) if a%4==1],key=lambda a:(m if a%8==1 else d-m, abs(a),0 if a%8==1 else 1)):
      k=m if a%8==1 else d-m
      p_high=[((p[0]-d)%4==0)==(a%8==1) for p in ports]
      for nminus in range(k+1):
       hp=k-nminus;hm=nminus;lo=d-k
       if hm>hp+1:continue
       if d==3 and hm and a%8==1:continue
       for negmask in range(4):
        if any(negmask>>i&1 and (not p_high[i] or ports[i][0]<5) for i in range(2)):continue
        pt=tuple(1 if negmask>>i&1 else 0 if p_high[i] else 2 for i in range(2))
        if any(pt.count(t)>[hp,hm,lo][t] for t in range(3)):continue
        forced=[]
        for i in range(2):
          t=[3,-5,-1][pt[i]]
          if ports[i][1] and t==ports[i][0]:forced.append(0)
          elif ports[i][1] and -t==ports[i][0]:forced.append(1)
          else:forced.append(None)
        if None not in forced and (forced[0]^forced[1])!=sigma:continue
        yield a,(hp,hm,lo),pt

def run(d):
    cats=portcats(d);bad=[];n=0;tries=0
    for i,p in enumerate(cats):
     for q in cats[i:]:
      ports=(p,q);same=sum((e-d)%4==0 for e,_ in ports)
      for m in range(same,d-2+same+1):
       for sigma in [0,1]:
        n+=1
        found=False
        for a,counts,pt in candidates(d,m,ports,sigma):
          ok,desc=certify(d,a,counts,ports,pt,sigma)
          tries+=1
          if ok:
           found=True;break
        if not found:bad.append((ports,m,sigma))
        sides.cache_clear()
    print('d',d,'configs',n,'bad',len(bad),'tries',tries,flush=True)
    for b in bad:print('unresolved',b,flush=True)
    expected_n={3:24,5:48,7:120,9:240,11:420,13:672,15:1008}
    cubic=((3,True),(3,True))
    expected_bad={3:[(cubic,2,1),(cubic,3,1),(((3,True),(5,False)),2,0)],
                  5:[(cubic,3,1)],7:[(cubic,2,1)],9:[(cubic,7,1)],
                  11:[],13:[],15:[]}
    assert n==expected_n[d]
    assert bad==expected_bad[d],(d,bad)
    return bad

if __name__=='__main__':
 import sys
 for d in map(int,sys.argv[1:] or [3,5,7,9,11,13,15]):run(d)
