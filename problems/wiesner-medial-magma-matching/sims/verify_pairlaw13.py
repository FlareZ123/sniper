"""Exact rational dual checker for joint row and pair law relaxation, A13."""
from fractions import Fraction as F
from math import isqrt,lcm
from bisect import bisect_left
import json,sys,lzma
from pathlib import Path
TINT=[25,29,33,36,41,43,44,47,48,56,58,60,61,62,64,68,69,71,72,73,77,80,82,84,86]
T=[F(t,192) for t in TINT];N=len(T);S=960000;ZDEN=10**10;Y=F(12,5)

def sqrt_up(x):
 assert x>=0
 z=isqrt((x.numerator*ZDEN**2)//x.denominator)
 if z*z*x.denominator<x.numerator*ZDEN**2:z+=1
 return F(z,ZDEN)

def lower(y,d):
 return y*(1-y+y**3/d)/sqrt_up(d)

def scalar(d):
 assert 4<d<8
 assert F(1,5)+1/(Y*Y*F(1,5))>1
 z=1-Y+Y**3/d
 assert z>0 and -1+3*Y*Y/d>0
 assert Y*Y/d*z*z+2/Y>1
 assert 2*Y/d*z*z+2*Y*Y/d*z*(-1+3*Y*Y/d)-2/(Y*Y)>0

def bounds(a,b,d):
 cm=sqrt_up(1-2/b);L=lower(a,d);lo=[F(0)]*N;hi=[F(1)]*N
 if L>cm:return None
 for i,t in enumerate(T):
  if t<1/b:
   v=1-t-1/(b*b*t)
   if v<0:hi[i]=F(0)
   else:
    cl=sqrt_up(v)
    if cl<cm:hi[i]=min(F(1),max(F(0),(cm-L)/(cm-cl)))
  ch=sqrt_up(max(F(0),min(1-2*t,1-t-1/(b*b*t) if t>1/b else F(1))))
  if ch<cm:lo[i]=min(F(1),max(F(0),(L-ch)/(cm-ch)))
 if any(l>h for l,h in zip(lo,hi)):return None
 v0=F(1)
 for k in range(1100,2000):
  v=F(k,2000)
  if v<a*a/d:continue
  # D>=4, v>=1/2: monotonicity of 1/sqrt(v) -(1-v)sqrt(D).
  ll=1/sqrt_up(v)-(1-v)*sqrt_up(d)
  if ll>0 and a*a/d*ll>cm:v0=v;break
 zcap=sqrt_up(v0*(1-2/b));p0=sum(t<1/b and t+1/(b*b*t)>1 for t in T)
 return L,lo,hi,zcap,p0,v0

def combine(a,b,d,recipe,bd):
 L,lo,hi,zcap,p0,v0=bd
 # Aggregate upper-bound objective c - sum lambda * row part; pair part -sum lambda * pair part.
 WP=[F(0)]*N;WQ=WP.copy();WF=WP.copy();WC=WP.copy();C=F(1);J=F(0);H=F(0)
 # Pair objective coefficients, integer scale S^3. linN, linM, linA, linZ, QNN, zN, z2.
 A=[0]*N;M=A.copy();G=A.copy();Z=[0]*(N+1);QQ=[[0]*N for _ in range(N)];ZN=A.copy();ZZ=Z.copy();S2=S*S
 for cut in recipe:
  typ,w,*v=cut;assert isinstance(w,int) and w>=0;lam=F(w,S)
  if typ=='m':
   i,=v;assert 0<=i<N;WP[i]+=2*lam;WQ[i]-=2*lam;M[i]+=w*S2;G[i]-=w*S2
  elif typ=='a':
   i,q=v;assert 0<=i<N and 0<=q<=S;qq=F(q,S);WQ[i]-=lam*(2*qq-2);G[i]+=w*S2;J+=lam*(qq*qq-1)
  elif typ=='b':
   i,=v;assert 0<=i<N;WQ[i]-=lam*(2-lo[i]-hi[i]);G[i]-=w*S2;J+=lam*(1-lo[i]*hi[i])
  elif typ=='l':
   i,=v;assert 0<=i<N;WQ[i]+=lam;J-=lam*lo[i]
  elif typ=='h':
   i,=v;assert 0<=i<N;WQ[i]-=lam;J+=lam*hi[i]
  elif typ=='f':
   i,f=v;assert 0<=i<N and f>=0;ff=F(f,S);WF[i]-=2*lam*ff/(b*b);A[i]+=w*S2;J+=lam*ff*ff/(b*b)
  elif typ=='c':
   g,c=v;assert 0<=g<=N and c>=0;cc=F(c,S)
   if g:WC[g-1]-=2*lam*cc
   else:C-=2*lam*cc
   Z[g]+=w*S2;J+=lam*cc*cc
  elif typ=='z':
   assert not v;Z[0]+=w*S2;J-=lam*L*L
  elif typ=='s':
   g,=v;assert 0<=g<=N
   cap2=1-2/b
   if g and T[g-1]>1/b:cap2=min(cap2,1-T[g-1]-1/(b*b*T[g-1]))
   cap2=max(F(0),cap2)
   ZZ[g]-=w*S2
   if g:
    # Outward rounding of the gate coefficient to the common integer scale.
    v=w*S2*cap2*cap2;G[g-1]+=-(-v.numerator//v.denominator)
   else:J+=lam*cap2*cap2
  elif typ in ('e','n'):
   g,=v;assert 0<=g<=N;start=max(0,g-1);prev=F(0)
   for i in range(start,N):
    z=w*S2*(T[i]-prev);assert z.denominator==1;A[i]-=int(z);prev=T[i]
   Z[g]-=w*S2
   if g:
    z=w*S2*(1-T[g-1]);assert z.denominator==1;G[g-1]+=int(z)
   else:H-=lam;J+=lam
   if typ=='n':
    assert g>0
    for i in range(g,N):
     z=w*S2*(T[i]-T[i-1]);assert z.denominator==1;G[i]-=int(z)
  elif typ=='r':
   g,e,zz,r=v;assert 0<=g<=N and zz>=0 and r>=0
   assert [i for i,_ in e]==sorted(set(i for i,_ in e))
   pref=0
   for i,z in e:
    assert max(g-1,0)<=i<N and z>0
    A[i]-=w*(2*r*z+z*z+2*z*pref);pref+=z
    for j,zj in e:QQ[i][j]+=w*z*zj
    ZN[i]+=2*w*zz*z
   Z[g]-=2*w*r*zz;ZZ[g]+=w*zz*zz
   if g:G[g-1]+=w*r*r
   else:J+=lam*F(r,S)**2
  else:raise ValueError(cut)
 assert all(v<=0 for v in WF)
 return (WP,WQ,WF,WC,C,H,J),(A,M,G,Z,QQ,ZN,ZZ)

def prefix(a):
 out=[];v=0
 for x in a:v+=x;out.append(v)
 return out

def profiles(ts,cap):
 if not ts:yield ()
 else:
  for k in range(cap//ts[0]+1):
   for tail in profiles(ts[1:],cap-k*ts[0]):yield (k,)+tail

PRO=[]
for x in profiles(TINT,191):
 es=[(i,k) for i,k in enumerate(x) if k]
 PRO.append((sum(TINT[i]*k for i,k in es),max((i+1 for i,k in es),default=0),es))

def pool(w,k):
 blocks=[]
 for a,b in zip(w,k):
  assert b>0;blocks.append((a,b))
  while len(blocks)>1 and blocks[-2][0]*blocks[-1][1]>blocks[-1][0]*blocks[-2][1]:
   a,b=blocks.pop();c,d=blocks.pop();blocks.append((a+c,b+d))
 return [(a,b) for a,b in blocks if a>0]


def sqrt_down(x):
 return F(isqrt((x.numerator*ZDEN**2)//x.denominator),ZDEN)

def pair_chord(coeff,a,b,v0,p0):
 # Multiply by x. For a profile, z<=min(z_cost,u(x)) where u^2=v0(1-2/sqrt(x)).
 # x*u is concave on 2<=y<3, x*u^2 convex. On each interval use a fixed
 # enlarged cap (cost or u), convex z maximum at endpoints, and chord/tangent.
 A,M,G,Z,QQ,ZN,ZZ=coeff
 A=prefix(A);M=[0]+prefix(M);G=[0]+prefix(G);Z=prefix(Z);ZZ=prefix(ZZ);ZN=prefix(ZN)
 Q=[prefix(q) for q in QQ]
 for i in range(1,N):Q[i]=[x+y for x,y in zip(Q[i],Q[i-1])]
 m=(a+b)/2;x0=m*m;u0=v0*(1-2/m);ul=sqrt_down(u0);uh=sqrt_up(u0)
 # If interval starts at y=2 and midpoint positive, still finite; singleton y=2 scalar infeasible.
 assert ul>0
 dp_lo=ul+v0/(2*m*uh);dp_hi=uh+v0/(2*m*ul)
 params=[]
 for y in (a,b):
  x=y*y;u2=v0*(1-2/y);delta=x-x0
  fpos=x0*uh+delta*(dp_lo if delta<0 else dp_hi)
  fneg=x*sqrt_down(u2);g=x*u2;gl=x0*u0+v0*(1-1/m)*delta
  # Integerize scalar multipliers for a profile's scaled coefficients.
  factors=[x,fpos,fneg,g,gl,x/192,x/(192*192)]
  den=lcm(*(q.denominator for q in factors));pars=[int(q*den) for q in factors]
  params.append((den,pars))
 vmax=[None,None];args=[None,None];ub=sqrt_up(v0*(1-2/b))
 for cost,p,es in PRO:
  # The choice of enlarged cap is fixed for this profile on the whole interval.
  zc=192-cost;use_cost=F(zc,192)<=uh
  val=M[p]+sum(k*A[i] for i,k in es)+sum(k*l*Q[i][j] for i,k in es for j,l in es)
  cross=sum(k*ZN[i] for i,k in es)
  for g in range(max(p0,p),N+1):
   av=val+G[g];bv=Z[g]+cross;cv=ZZ[g]
   # With negative quadratic coefficient, either a fixed enlarged cap binds
   # throughout or the unrestricted concave vertex gives a safe affine bound.
   vertex=None;zero_only=cv<0 and bv<=0
   if cv<0 and bv>0:
    cap=F(zc,192) if use_cost else ub
    if F(bv,-2*cv)<cap:
     vertex=(bv*bv+(-4*cv)-1)//(-4*cv)
   for j,(den,(xx,fp,fn,gg,gl,xc,xcc)) in enumerate(params):
    zz=av*xx
    if zero_only:z1=zz
    elif vertex is not None:z1=zz+vertex*xx
    elif use_cost:z1=zz+bv*zc*xc+cv*zc*zc*xcc
    else:z1=zz+bv*(fp if bv>=0 else fn)+cv*(gg if cv>=0 else gl)
    z=max(zz,z1)
    if vmax[j] is None or z>vmax[j]:vmax[j]=z;args[j]=(cost,p,es,g,use_cost)
 return [F(v,S**3*params[j][0]) for j,v in enumerate(vmax)],args

def combine_coupled(a,b,d,recipe,bd):
 # Put the exact first-moment factors in WF0/x and JF/x;
 # take kappa L(y)^2 to the left before the x multiplication.
 row,pair=combine(a,b,d,recipe,bd);WP,WQ,WF,WC,C,H,J=row;WF=[v*b*b for v in WF]
 JF=sum(F(w,S)*F(f,S)**2 for typ,w,*v in recipe if typ=='f' for i,f in [v])
 kap=sum(F(w,S) for typ,w,*v in recipe if typ=='z')
 J0=J-JF/(b*b)+kap*bd[0]**2
 return (WP,WQ,WF,WC,C,H,J0,JF,kap),pair

def row_coords(l,r,y,coef):
 WP,WQ,WF,WC,C,H,J0,JF,kap=coef;x=y*y
 h=min(r,max(l,1/y));E=x*(1-h)-1/h
 n=bisect_left(T,r);kk=n-int(n>0 and T[n-1]==l);W=[];pref=F(0);C=C+sum(WC[:n]);const=x*(sum(WP[n:])+sum(WQ[n:])+H*l)
 for i in range(n):
  tp=T[i+1] if i+1<n else r
  W.append(x*WP[i]+pref*(1/T[i]-1/tp)-WF[i]/tp);pref+=WF[i]
 const+=pref/r
 if kk<n:
  w=W.pop()
  if w>=0:const+=w
  elif W:W[-1]+=w
 K=[1/T[i]-1/(T[i+1] if i+1<n else l) for i in range(kk)]
 coords=[(w,k,F(1)) for w,k in pool(W,K)]
 if C>0:coords.append((x*C,x,sqrt_up(1-2*l)))
 return const,E,coords

def choose_price(E,coords):
 if E<=0:return F(10**7)
 coords=sorted(coords,key=lambda t:t[1]*t[2]/t[0]);Q=sum(w*w/k for w,k,u in coords)
 for w,k,u in coords:
  if E<=Q*(k*u/w)**2:return sqrt_up(Q/E)/2
  E-=k*u*u;Q-=w*w/k
 return F(0)

def dual(E,coords,lam):
 v=lam*E
 for w,k,u in coords:
  if lam==0:v+=w*u
  else:
   p=min(u,w/(2*lam*k));v+=w*p-lam*k*p*p
 return v

def lower_tangent(a,b,d,k):
 y=(a+b)/2;x=y*y;s=sqrt_up(d);L=(y-x+x*x/d)/s;Lp=(1/(2*y)-1+2*x/d)/s
 assert L>=0 and Lp>=0
 f=x*(L+k*L*L);fp=L+k*L*L+x*Lp*(1+2*k*L)
 return [f+fp*(z*z-x) for z in (a,b)]

def check_coupled(a,b,d,recipe,maxdepth=15,verbose=False):
 assert 2<=a<=b<=Y
 bd=bounds(a,b,d)
 if bd is None:return True,F(1),0,None
 L,lo,hi,zcap,p0,v0=bd
 row,pair=combine_coupled(a,b,d,recipe,bd);pvs,args=pair_chord(pair,a,b,v0,p0);J0,JF,k=row[-3:];lts=lower_tangent(a,b,d,k)
 targets=[lt-y*y*J0-JF-pv for y,lt,pv in zip((a,b),lts,pvs)]
 cnt=0;gap=None;fail=None
 def cell(l,r,depth):
  nonlocal cnt,gap,fail
  cnt+=1;R=row_coords(l,r,b,row)
  if R[1]<0:return True
  C=row_coords(l,r,(a+b)/2,row);A=row_coords(l,r,a,row)
  prices=[choose_price(C[1],C[2])]
  if C[1]<=0:prices.append(choose_price(R[1],R[2]))
  z=max(min(t-co[0]-dual(co[1],co[2],lam) for t,co in zip(targets,(A,R))) for lam in prices)
  if z>0:gap=z if gap is None else min(gap,z);return True
  if depth>=maxdepth:fail=(l,r,z);return False
  m=(l+r)/2
  return cell(l,m,depth+1) and cell(m,r,depth+1)
 cuts=[F(1,5)]+[t for t in T if F(1,5)<t<F(1,2)]+[F(1,2)]
 ok=all(cell(l,r,0) for l,r in zip(cuts,cuts[1:]))
 if verbose:print('coupled',float(a),float(b),'pair',list(map(float,pvs)),'J0',float(J0),'JF',float(JF),'kap',float(k),'v0',float(v0),'p0',p0,'cells',cnt,'ok',ok,'gap',float(gap) if gap is not None else None,'fail',None if fail is None else list(map(float,fail)),flush=True)
 return ok,gap,cnt,fail



def verify(manifest):
 manifest=Path(manifest);j=json.loads(manifest.read_text());d,a,b=map(F,(j['d'],j['ymin'],j['ymax']))
 assert 4<d<8 and 2<a<b<=Y and a*a<=F(847,200)
 assert F(1,5)+1/(b*b*F(1,5))>1 and F(1,5)<1/b
 z=1-b+b**3/d
 assert z>0 and -1+3*b*b/d>0
 assert b*b/d*z*z+2/b>1
 assert 2*b/d*z*z+2*b*b/d*z*(-1+3*b*b/d)-2/(b*b)>0
 recipes=[]
 for name in j['parts']:
  recipes.extend(json.loads(lzma.decompress((manifest.parent/name).read_bytes())))
 assert len(recipes)==j['recipe_count']
 cursor=a;visits=0;gap=None;profile_visits=0
 for left,right,ix in j['boxes']:
  l,r=F(left),F(right);assert cursor==l<r<=b;cursor=r
  bd=bounds(l,r,d)
  if ix==-1:assert bd is None;continue
  assert 0<=ix<len(recipes) and bd is not None
  ok,g,n,f=check_coupled(l,r,d,recipes[ix],maxdepth=12);assert ok,(l,r,f)
  visits+=n;gap=g if gap is None else min(gap,g)
  profile_visits+=sum(N+1-max(bd[4],p) for cost,p,es in PRO)
 assert cursor==b and gap>0
 print('PASS strict coefficient',d,'intervals',len(j['boxes']),'recipes',len(recipes),'profiles',len(PRO),'profile/gate visits',profile_visits,'row cell visits',visits,'minimum scaled margin >=',(gap*10**12).__floor__(),'/ 1e12',flush=True)
if __name__=='__main__':
 verify(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('pair71-manifest.json'))
