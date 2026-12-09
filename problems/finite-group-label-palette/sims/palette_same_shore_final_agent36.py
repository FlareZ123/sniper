#!/usr/bin/env python3
"""Final same-shore two-cut arithmetic certificate (Agent 36).
Run beside palette_both_adjacent_agent36.py; standard library only.
"""
from itertools import product
from functools import lru_cache

# Special IDs: v=0, u=1,w=2, a=3,b=3 if coincident else 4.
# Regular pins: all d-2 neighbors of v not ports; same degree residue.
# State mask,hp,hm,lo,fa,fb,C,delta_real,Q.
@lru_cache(maxsize=None)
def sides(d,regdeg,secdegs,spins,counts,side,threshold):
    nsec=len(secdegs);ns=3+nsec;bidx=3 if nsec==1 else 4
    edges=((0,1),(0,2),(1,3),(2,bidx))
    out=[]
    for mask in range(1<<ns):
      c=mask&1;I=(mask>>1&3).bit_count();sec=(mask>>3).bit_count()
      Csp=sum(spins[i] for i in range(ns) if mask>>i&1)*(1 if side==0 else -1)
      Dsp=d*c+2*I+sum(secdegs[i] for i in range(nsec) if mask>>(3+i)&1)
      Einside=sum(1 for u,v in edges if mask>>u&1 and mask>>v&1)
      Ecut=sum(1 for u,v in edges if (mask>>u^mask>>v)&1)
      for hp,hm,lo in product(*(range(k+1) for k in counts)):
       P=hp+hm+lo
       pinC=Csp+(3*hp-5*hm-lo)*(1 if side==0 else -1)
       cost=3 if side==0 else 1
       fmax=(threshold//3-pinC)//cost
       if fmax<0:continue
       for f in range(fmax+1):
        C=pinC+cost*f;z=c+I+sec+P+f
        if z==0:
         if threshold>=0:out.append((mask,hp,hm,lo,0,0,C,0,0))
         continue
        for fa in range(f+1):
         fb=f-fa
         D=Dsp+regdeg*P+d*f
         M=(sec+fa)*(P+fb)+Einside+c*P
         delta=max(2 if I==1 else 3,D-2*M,Ecut+(d-2-P if c else P))
         delta+=(z-I-delta)%2
         Q=delta+3*C
         if Q<=threshold:out.append((mask,hp,hm,lo,fa,fb,C,delta,Q))
    return tuple(out)

def joint(d,regdeg,secdegs,spins,counts,x,y):
    X,hx,mx,lx,fxa,fxb,Cx,dx,Qx=x
    Y,hy,my,ly,fya,fyb,Cy,dy,Qy=y
    if X&Y:return None
    pins=(hx+hy,mx+my,lx+ly)
    if any(pins[t]>counts[t] for t in range(3)):return None
    Z=X|Y;C=Cx+Cy
    if C>-4:return None
    c=Z&1;Px=hx+mx+lx;Py=hy+my+ly;P=Px+Py
    I=(Z>>1&3).bit_count();sec=(Z>>3).bit_count();f=fxa+fxb+fya+fyb
    za=c+sec+fxa+fya;zb=I+P+fxb+fyb;z=za+zb
    if z==0:return None
    nsec=len(secdegs);ns=3+nsec;bidx=3 if nsec==1 else 4
    edges=((0,1),(0,2),(1,3),(2,bidx))
    virt=int(I==2);vbad=int(virt and (X>>1&3) in (1,2))
    D=d*c+3*I+sum(secdegs[i] for i in range(nsec) if Z>>(3+i)&1)+regdeg*P+d*f
    def Mreal(U,pa,fa,fb):return ((U>>3).bit_count()+fa)*(pa+fb)+sum(1 for i,j in edges if U>>i&1 and U>>j&1)+(U&1)*pa
    M=Mreal(Z,P,fxa+fya,fxb+fyb)+virt
    Same=Mreal(X,Px,fxa,fxb)+Mreal(Y,Py,fya,fyb)+virt-vbad
    E=(X&1)*Py+(Y&1)*Px+sum(1 for i,j in edges if (X>>i&1 and Y>>j&1) or (Y>>i&1 and X>>j&1))+vbad
    B=max(D-2*Same,dx+dy+(1 if I==1 else 2*vbad))
    Ecut=sum(1 for i,j in edges if (Z>>i^Z>>j)&1)+(d-2-P if c else P)+(I==1)
    Delta=max(3,D-2*M,Ecut);Delta+=(z-Delta)%2
    b=max(Delta,B-2*E);b+=(z-b)%2
    maxoutside=3
    for i in range(ns):
     if Z>>i&1:continue
     degcut=sum(1 for j,k in edges if (j==i and Z>>k&1) or (k==i and Z>>j&1))
     if i==0:degcut+=P
     if i in (1,2):degcut+=int(bool(Z>>(3-i)&1))
     maxoutside=max(maxoutside,degcut)
    tau=min(b//3,1+(b-maxoutside)//3)
    q=C+max(B,b+2*E)-2*tau
    full=None
    if Z==(1<<ns)-1 and P==d-2 and z>=2*d+2 and z%2==0 and za>=d and zb>=d:
       full=C+max(B,2*E,4 if any(x[:6]) and any(y[:6]) else 0)
    return q,full,(C,D,M,Same,E,B,Delta,b,tau,z,za,zb,maxoutside)

def certify(d,regdeg,secdegs,spins,counts):
    hp,hm,lo=counts;nsec=len(secdegs)
    fmin=d+1-nsec
    pin=sum(spins)+3*hp-5*hm-lo
    if 3*fmin+pin<=-4:return False,('full X not covered',)
    if fmin-pin<=-4:return False,('full Y not covered',)
    xs0=sides(d,regdeg,secdegs,spins,counts,0,-1)
    ys0=sides(d,regdeg,secdegs,spins,counts,1,-1)
    mx=min([0]+[x[-1] for x in xs0]);my=min([0]+[y[-1] for y in ys0])
    if mx+my>-12:return True,('separate',mx,my,len(xs0),len(ys0))
    xs=sides(d,regdeg,secdegs,spins,counts,0,-12-my)
    ys=sorted(sides(d,regdeg,secdegs,spins,counts,1,-12-mx),key=lambda x:x[-1])
    n=0
    for x in xs:
      for y in ys:
        if x[-1]+y[-1]>-12:break
        a0=joint(d,regdeg,secdegs,spins,counts,x,y)
        if a0 is None:continue
        n+=1
        q,full,details=a0
        if q<=-4 or (full is not None and full<=-4):return False,('profile',x,y,a0,mx,my,len(xs),len(ys),n)
    return True,('joint',mx,my,len(xs),len(ys),n)

def candidates(d,regdeg,secdegs):
    nsec=len(secdegs)
    for a in sorted([a for a in range(-d,d+1,2) if a%4==1],key=lambda a:(int(((regdeg-d)%4==0)==(a%8==1)),abs(a))):
      k=d-2 if ((regdeg-d)%4==0)==(a%8==1) else 0
      for pu,pw in [(1,1),(1,-3),(-3,1)]:
        if nsec==1 and pu!=pw:continue
        sp=[]
        for p,D in zip((pu,pw),secdegs):
          r=(10-2*D-p)%8
          assert r in [3,7]
          vals=[x for x in [-1,3,-5,7] if x%8==r and abs(x)<=D]
          sp.append(vals)
        for sec in product(*sp):
          spins=(a,pu,pw)+sec
          for hm in range(k+1):
            if hm and regdeg<5:continue
            counts=(k-hm,hm,d-2-k)
            yield spins,counts

def triple():
    for d,regdeg,base in [(3,5,5),(3,7,5),(5,5,5),(7,9,7),(9,9,9)]:
      for secdegs in [(base,),(base+2,),(base,base),(base,base+2),(base+2,base+2)]:
        # Distinct degree-five secondary vertex itself supplies sparse center;
        # otherwise both secondary degrees in this residue are at least nine.
        if d==5 and secdegs==(5,5):secdegs=(9,9)
        for spins,cs in candidates(d,regdeg,secdegs):
          ok,desc=certify(d,regdeg,secdegs,spins,cs)
          if ok:
            print('PASS triple',d,regdeg,secdegs,spins,cs,desc,flush=True)
            break
        else:raise AssertionError((d,regdeg,secdegs))
        sides.cache_clear()

# Strengthened mixed-port single flip: v,u,w,x are explicitly distinguished;
# exact degrees v=3,u=3,w=5, x>=7 in residue 3.
D=(3,3,5,7)
t=(-3,-1,3,-1)
def pc(mask):return mask.bit_count()
def portcount(mask):return pc(mask&6)
def cost(mask,side):return sum(t[i] for i in range(4) if mask>>i&1)*(1 if side==0 else -1)
def degrees(mask,f,real):return sum(D[i] for i in range(4) if mask>>i&1)+3*f-(portcount(mask) if real else 0)
def internal(mask,fa,fb):
 c=mask&1;P=pc(mask>>1);alpha=c+fa
 M=fa*(P+fb)+c*P
 for i in (1,2):
  if mask>>i&1:M-=max(0,alpha-(D[i]-1-(1-c)))
 return M

@lru_cache(None)
def mixed_sides(side,threshold):
 out=[]
 for U in range(16):
  c=U&1;I=portcount(U);P=pc(U>>1);C0=cost(U,side);k=3 if side==0 else 1
  for f in range((threshold//3-C0)//k+1):
   z=pc(U)+f;C=C0+k*f
   if not z:
    if threshold>=0:out.append((U,0,0,C,0,0))
    continue
   for fa in range(f+1):
    fb=f-fa
    delta=max(2 if I==1 else 3,degrees(U,f,True)-2*internal(U,fa,fb),3-P if c else P)
    delta+=(z-I-delta)%2
    Q=delta+3*C
    if Q<=threshold:out.append((U,fa,fb,C,delta,Q))
 return out

def mixed():
 mx=min([0]+[x[-1] for x in mixed_sides(0,-1)]);my=min([0]+[y[-1] for y in mixed_sides(1,-1)])
 assert 12+sum(t)>-4 and 4-sum(t)>-4
 if mx+my>-12:return (mx,my,0)
 n=0
 for X,fxa,fxb,Cx,dx,Qx in mixed_sides(0,-12-my):
  for Y,fya,fyb,Cy,dy,Qy in mixed_sides(1,-12-mx):
   if X&Y or Qx+Qy>-12:continue
   Z=X|Y;C=Cx+Cy
   if C>-4:continue
   c=Z&1;P=pc(Z>>1);I=portcount(Z);virt=int(I==2);z=pc(Z)+fxa+fxb+fya+fyb
   if z==0:continue
   vbad=int(virt and (portcount(X)==2 or portcount(Y)==2))
   D0=degrees(Z,fxa+fxb+fya+fyb,False)
   M=internal(Z,fxa+fya,fxb+fyb)+virt
   Same=internal(X,fxa,fxb)+internal(Y,fya,fyb)+virt-vbad
   E=(X&1)*pc(Y>>1)+(Y&1)*pc(X>>1)+vbad
   B=max(D0-2*Same,dx+dy+(1 if I==1 else 2*vbad))
   Delta=max(3,D0-2*M,3-P if c else P);Delta+=(z-Delta)%2
   b=max(Delta,B-2*E);b+=(z-b)%2
   tau=b//3 if c else min(b//3,1+(b-max(3,P))//3)
   q=C+max(B,b+2*E)-2*tau
   assert q>-4,(X,Y,q)
   if Z==15 and z>=8 and z%2==0 and 1+fxa+fya>=3 and 3+fxb+fyb>=3:
    qfull=C+max(B,2*E,4 if (X or fxa or fxb) and (Y or fya or fyb) else 0)
    assert qfull>-4
   n+=1
 return mx,my,n

if __name__=='__main__':
    triple()
    from palette_both_adjacent_agent36 import certify as old_certify
    ok,desc=old_certify(3,-3,(1,0,2),((3,True),(9,False)),(2,0),0)
    assert ok,desc
    print('PASS mixed higher port',desc)
    out=mixed()
    assert out==(-9,-5,2),out
    print('PASS mixed higher nonport',out)
