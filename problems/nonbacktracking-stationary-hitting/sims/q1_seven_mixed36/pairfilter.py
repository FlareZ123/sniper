# Seven-spoke specialization of the preceding six-spoke rational certificate.
from stars import Problem,caps_filter,aff,add,sub,scale,interval,ev
from count import h,phi
from fractions import Fraction as F
from itertools import combinations

def cubic_bounds(P,z,i,j):
 r,n,lab,sig,cap,iv,gz=z
 assert r==3 and n[i]==n[j]==1
 b=P.b;hi=h(3,b[i]);hj=h(3,b[j]);Ri=1/hi;Rj=1/hj
 if sum(n)==3:
  k=next(k for k in range(7) if k not in (i,j) and n[k]);hl=h(3,b[k])*lab[k];low=high=hl
 else:low=min(h(3,s) for s in P.rs);high=F(6)
 v0=Ri*(1-Ri)+Rj*(1-Rj)-1/(hi*hj)
 v1=-Ri*lab[i]-Rj*lab[j]-(hi*lab[i]+hj*lab[j])/(hi*hj)
 return aff(v0,v1+low/(hi*hj)),aff(v0,v1+high/(hi*hj))

def local(P,z):
 r,n,lab,sig,cap,iv,gz=z
 if r!=3 or sum(n)<2:return z
 con=[];Q=P.short(r,n)
 for i,j in combinations([i for i in range(7) if n[i]],2):
  L,U=cubic_bounds(P,z,i,j)
  con.append(sub(U,aff(Q[i][i]+Q[j][j]-2*Q[i][j])))
  con.append(sub(add(P.g[i],P.g[j]),L))
  con.append(sub(U,sub(P.g[i],P.g[j])));con.append(sub(U,sub(P.g[j],P.g[i])))
  con.append(sub(add(scale(add(P.g[i],P.g[j]),2),scale(L,-1)),aff(Q[i][i]+Q[j][j]+2*Q[i][j])))
  if P.w[i][j]:
   R=1/h(P.b[i],P.b[j]);v=aff(R*(1-R),-R*P.l[i][j]);con.extend((sub(v,L),sub(U,v)))
 iv2=interval(con,*iv)
 if iv2 is None:return None
 return (r,n,lab,sig,cap,iv2,gz)

def compat(P,z,w,i):
 r,n,lab,sig,cap,iv,gz=z;s,m,lb,sg,cp,jv,gw=w
 if sig!=(s,lb[i]) or sg!=(r,lab[i]):return False
 if any(x+y>t for x,y,t in zip(n,m,P.t)):return False
 if cap[i]+cp[i]<=P.need[i]:return False
 lo=max(iv[0],jv[0]);hi=min(iv[1],jv[1])
 if hi<=0 or hi<lo:return False
 for j in range(7):
  if j==i or P.b[j]!=3 or P.t[j]!=2 or not (n[j] and m[j]):continue
  val=2/(P.c[i]+h(3,r)+h(3,s));con=[]
  if r==3:
   L,U=cubic_bounds(P,z,i,j);con.extend((sub(aff(val),L),sub(U,aff(val))))
  if s==3:
   L,U=cubic_bounds(P,w,i,j);con.extend((sub(aff(val),L),sub(U,aff(val))))
  if interval(con,lo,hi) is None:return False
 return True

def filterpairs(P,types):
 types=[v for z in types if (v:=local(P,z)) is not None]
 while True:
  types=caps_filter(P,types)
  if not types:return []
  idx={}
  for z in types:
   r,n,lab,sig,*_=z
   for i in range(7):
    if n[i] and P.b[i]==3 and P.t[i]==2:idx.setdefault((i,r,lab[i],sig),[]).append(z)
  out=[]
  for z in types:
   r,n,lab,sig,*_=z
   if all(not n[i] or P.b[i]!=3 or P.t[i]!=2 or any(compat(P,z,w,i) for w in idx.get((i,*sig,(r,lab[i])),())) for i in range(7)):out.append(z)
  if len(out)==len(types):return out
  types=out
