from six_typed import *
from math import ceil, floor, gcd

# exact affine helper
Z=(F(0),F(0))
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def scl(a,k):return a[0]*k,a[1]*k
def val(a,x):return a[0]+a[1]*x

def inv(A):
 n=len(A);B=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
 for i in range(n):
  # SPD elimination has positive pivot (without row swap)
  p=B[i][i];assert p>0
  B[i]=[x/p for x in B[i]]
  for j in range(n):
   if i==j:continue
   k=B[j][i]
   if k:B[j]=[x-k*y for x,y in zip(B[j],B[i])]
 return [b[n:] for b in B]

# epsilon interval, lower endpoint may be zero (strict >0 separately)
class Bounds:
 def __init__(self,lo=F(0),hi=F(1)):
  self.lo=lo;self.hi=hi;self.ok=hi>0 and lo<=hi
 def ge(self,a):
  if not self.ok:return False
  a,b=a
  if b>0:self.lo=max(self.lo,-a/b)
  elif b<0:self.hi=min(self.hi,a/(-b))
  elif a<0:self.ok=False
  self.ok=self.ok and self.hi>0 and self.lo<=self.hi
  return self.ok
 def eq(self,a):return self.ge(a) and self.ge(scl(a,-1))
 def restrict_m(self,d,t=T):
  if not self.ok:return False
  # m multiple d/gcd(d,t). If lo>0 then finite upper m.
  unit=d//gcd(d,t);m0=ceil(1/self.hi/unit)*unit
  if self.lo>0 and F(1,m0)<self.lo:self.ok=False
  return self.ok
 def copy(self):return Bounds(self.lo,self.hi)


def cubic_pairs(d,comp,edges,B,known,edgeinfo):
 # General weighted three-neighbor identity: for cubic z with two A neighbors,
 # r(Ai,Aj)=1/3-(12e-kg)*eps/9, where kg is label*conductance of third incidence.
 ds,E,labs,g,mu=comp;n=len(ds);t=len(E);R=F(2,3)-F(1,d);c=1/R;x=(R*(1-R),-R)
 inc=[[] for _ in range(n)]
 for i,(z,w,h,k,D,l,f) in enumerate(edgeinfo):
  inc[z].append((i,w,h,k,D));inc[w].append((i,z,k,h,D))
 lower=defaultdict(list);upper=defaultdict(list)
 for i in range(n):
  for j in range(i,n):
   v=known.get((i,j))
   if v is not None:lower[i,j].append(v);upper[i,j].append(v)
   else:lower[i,j].append(Z);upper[i,j]+=[g[i],g[j]]
 for z in range(n):
  r,e=labs[z]
  if r!=3 or ds[z]<2:continue
  # z has only one non-A incidence when a=2; if known direct edge, fix kg.
  if ds[z]==3:kg0=kg1=3*e
  else:
   kg0=H(3,d-1);kg1=F(6)
   for i,j,k,l in edges:
    if z in (i,j):
     assert k==1
     w=j if z==i else i;kg0=kg1=l*H(3,labs[w][0]);break
  for (i,u,h,k,D),(j,w,h2,k2,D2) in combinations(inc[z],2):
   assert h==h2==3 and i!=j
   # G_Ai,Aj via block inverse; solve for V_uw. kg large -> lower.
   const=add(scl(g[z],9),add(scl(known[tuple(sorted((z,u)))],3*k),scl(known[tuple(sorted((z,w)))],3*k2)))
   key=tuple(sorted((u,w)))
   for kg,arr in [(kg1,lower),(kg0,upper)]:
    ga=sub(x,(F(1,6),-(12*e-kg)/18))
    v=scl(sub(scl(ga,D*D2),const),1/(k*k2))
    arr[key].append(v)
   if kg0==kg1:
    v=lower[key][-1]
    if key in known and not B.eq(sub(v,known[key])):return None
    known[key]=v
 for key,ls in lower.items():
  for l in ls:
   for u in upper[key]:
    if not B.ge(sub(u,l)):return None
 # Full J: exact V b=1, b is Schur ground vector after eliminating A.
 b=[F(0)]*n
 for z,w,h,k,D,l,f in edgeinfo:b[z]+=c*h/D;b[w]+=c*k/D
 for i in range(n):
  # Select any valid affine lower/upper; try both interval endpoints to sharpen.
  for ep in (B.lo,B.hi):
   low=Z;up=Z
   for j in range(n):
    key=tuple(sorted((i,j)));l=max(lower[key],key=lambda v:val(v,ep));u=min(upper[key],key=lambda v:val(v,ep))
    low=add(low,scl(l,b[j]));up=add(up,scl(u,b[j]))
   if not B.ge(sub((F(1),F(0)),low)):return None
   if t==T:
    if not B.ge(sub(up,(F(1),F(0)))):return None
   else:
    # Other A contribute total ground vector <=(t_missing)*c; V_ij<=G_ii.
    if not B.ge(sub(add(up,scl(g[i],(T-t)*c)),(F(1),F(0)))):return None
 if not B.restrict_m(d):return None
 return lower,upper

def init(d,comp):
 ds,E,labs,g,mu=comp;n=len(ds);e=len(E)
 R=F(2,3)-F(1,d);c=1/R;x=(R*(1-R),-R)
 q=[];edgeinfo=[];known={(z,z):g[z] for z in range(n)}
 for i,(z,w) in enumerate(E):
  r,l=labs[z];s,f=labs[w];h=H(r);k=H(s);D=c+h+k
  # exact A-Z resistance physical
  rz=(F(1,h)*(1-F(1,h)),-F(l,h));rw=(F(1,k)*(1-F(1,k)),-F(f,k))
  iz=scl(sub(add(x,g[z]),rz),F(1,2));iw=scl(sub(add(x,g[w]),rw),F(1,2))
  zw=scl(sub(scl(iz,D),scl(g[z],h)),1/k)
  assert zw==scl(sub(scl(iw,D),scl(g[w],k)),1/h)
  if (z,w) in known:assert known[z,w]==zw
  known[z,w]=zw
  known[z,n+i]=iz;known[w,n+i]=iw;known[n+i,n+i]=x
  edgeinfo.append((z,w,h,k,D,l,f))
  q.append((z,w,h,k,D))
 # twin A rows / exact A-A if both neighbor pair values known, etc.
 def get(i,j):return known.get(tuple(sorted((i,j))))
 for i,(z,w,h,k,D,l,f) in enumerate(edgeinfo):
  for j in range(n):
   a=get(z,j);b=get(w,j)
   if a is not None and b is not None:
    aij=scl(add(scl(a,h),scl(b,k)),1/D)
    if (j,n+i) in known:assert known[j,n+i]==aij
    else:known[j,n+i]=aij
 for i,(z,w,h,k,D,l,f) in enumerate(edgeinfo):
  for j in range(i+1,e):
   a=get(z,n+j);b=get(w,n+j)
   if a is not None and b is not None:known[n+i,n+j]=scl(add(scl(a,h),scl(b,k)),1/D)
 # branch lower cost: other t-e A each contributes min3. remaining Z degrees need at least ceil(res/2)
 cost=3*T+sum(a*(l-1) for a,(r,l) in zip(ds,labs))+(sum(r-a for a,(r,l) in zip(ds,labs))+1)//2
 B=Bounds(F(0),min(F(T,d*cost),F(1,3*d)))
 if mu is not None:B.eq((-F(1,d)/mu,F(1)))
 # Sharper centered cap using actual epsilon (not just epsilon=0).
 for i,j in E:
  K=Ccap(d,labs[i][0],ds[i])+Ccap(d,labs[j][0],ds[j])
  pmin=(5*c+K)/(5*c+6*K)
  B.hi=min(B.hi,1-R-pmin)
  B.ok=B.ok and B.hi>0 and B.lo<=B.hi

 # constraints for all known entries, maximum principle, row sums over boundary
 for (i,j),v in known.items():
  if not B.ge(v):break
  if not B.ge(sub(known[i,i],v)) or not B.ge(sub(known[j,j],v)):break
 if B.ok:
  for i in range(n+e):
   total=Z;count=0
   for j in range(n,n+e):
    a=get(i,j)
    if a is not None:total=add(total,a);count+=1
   if not B.ge(sub((R,F(0)),total)):break
   # if all A known, exact row sum
   if e==T and count==T and not B.eq(sub((R,F(0)),total)):break
   # bound unseen entries by min(diagonal, x) using two separately safe inequalities
   if not B.ge(sub(add(total,scl(known[i,i],T-count)),(R,F(0)))):break
   if not B.ge(sub(add(total,scl(x,T-count)),(R,F(0)))):break
 B.restrict_m(d)
 if B.ok and cubic_pairs(d,comp,(),B,known,edgeinfo) is None:B.ok=False
 return B,known,edgeinfo

# direct hidden-edge possibilities. Label one allowed for single edge, label two for equal degrees.
# For a J pair exact target resistance must match the known affine expression for some label.
def direct_options(d,comp,B,known):
 ds,E,labs,g,mu=comp;n=len(ds)
 res=[r-a for a,(r,l) in zip(ds,labs)]
 opts={}
 for i in range(n):
  for j in range(i+1,n):
   r,l=labs[i];s,f=labs[j];h=H(r,s);R=1/h
   choices=[]
   for k in range(1,min(res[i],res[j])+1):
    if k>1 and r!=s:break
    for ell in ([1,2] if k==1 and r==s else [1] if r!=s else [2]):
     target=(R*(1-R),-ell*R)
     C=B.copy()
     if (i,j) in known and not C.eq(sub(sub(add(g[i],g[j]),scl(known[i,j],2)),target)):continue
     if not C.restrict_m(d):continue
     choices.append((k,ell,C.lo,C.hi))
   opts[i,j]=choices
 return res,opts


def direct_gen(res,opts,B):
 n=len(res);pairs=list(opts)
 def rec(j,ed,b):
  if j==len(pairs):yield tuple(ed),tuple(res),b;return
  i,k=pairs[j]
  yield from rec(j+1,ed,b)
  for c,ell,lo,hi in opts[i,k]:
   if c>res[i] or c>res[k]:continue
   bb=Bounds(max(b.lo,lo),min(b.hi,hi))
   if not bb.ok:continue
   res[i]-=c;res[k]-=c;ed.append((i,k,c,ell))
   yield from rec(j+1,ed,bb)
   ed.pop();res[i]+=c;res[k]+=c
 yield from rec(0,[],B)


def short_inv(d,comp,edges,rem,edgeinfo,inflate=1):
 ds,E,labs,g,mu=comp;n=len(ds);e=len(E);c=1/(F(2,3)-F(1,d))
 M=[[F(0) for _ in range(n)] for _ in range(n)]
 for z,w,h,k,D,l,f in edgeinfo:
  M[z][z]+=h-h*h/D;M[w][w]+=k-k*k/D;M[z][w]-=h*k/D;M[w][z]-=h*k/D
 for i,j,cnt,l in edges:
  k=cnt*H(labs[i][0],labs[j][0]);M[i][i]+=k;M[j][j]+=k;M[i][j]-=k;M[j][i]-=k
 s=[inflate*a*H(r) for a,(r,l) in zip(rem,labs)];S=sum(s)+(T-e)*c*6/(c+6)
 if S:
  for i in range(n):
   M[i][i]+=s[i]
   for j in range(n):M[i][j]-=s[i]*s[j]/S
 V=inv(M)
 G=[row+[F(0)]*e for row in V]+[[F(0)]*(n+e) for _ in range(e)]
 for i,(z,w,h,k,D,l,f) in enumerate(edgeinfo):
  for j in range(n):G[j][n+i]=G[n+i][j]=(h*V[z][j]+k*V[w][j])/D
 for i,(z,w,h,k,D,l,f) in enumerate(edgeinfo):
  for j in range(i,e):G[n+i][n+j]=G[n+j][n+i]=(h*G[z][n+j]+k*G[w][n+j]+F(i==j))/D
 return G


def harmonic(d,comp,edges,rem,B):
 # y_z = h_z^-1 * (mu-alpha_z), mu=m/d; each stored y is affine in mu.
 # At every z, solve L_UU y = incidence label sum; exterior y>=0,
 # and for a complete J outside vertices have y>=min_Z y.
 ds,E,labs,g,mu=comp;n=len(ds);e=len(E);R=F(2,3)-F(1,d)
 ys=[None]*n
 for i,j in E:
  for z,w in [(i,j),(j,i)]:
   r,l=labs[z];s,f=labs[w];Tz=1/H(r)
   y=(-Tz*(1+l+R*(l*H(r)-f*H(s))),Tz)
   if ys[z] is not None:assert ys[z]==y
   ys[z]=y
 # an affine inequality a+b*mu>=0 is equivalent to b/d+a*epsilon>=0
 def to_eps(y):return (y[1]/d,y[0])
 rows=[scl(ys[z],ds[z]*H(labs[z][0])) for z in range(n)]
 lengths=[ds[z]*labs[z][1]+rem[z] for z in range(n)]
 for i,j,k,l in edges:
  a=k*H(labs[i][0],labs[j][0]);v=scl(sub(ys[i],ys[j]),a)
  rows[i]=add(rows[i],v);rows[j]=sub(rows[j],v)
  lengths[i]+=k*l;lengths[j]+=k*l
 for z in range(n):
  if not B.ge(to_eps(ys[z])):return False
  a,b=rows[z];r,l=labs[z]
  if not rem[z]:
   if not B.eq(to_eps(sub(rows[z],(F(lengths[z]),F(0))))):return False
  else:
   # y>=0 and conductances <=H(r) per residual stub.
   upper=add(rows[z],scl(ys[z],rem[z]*H(r)))
   if not B.ge(to_eps(sub(upper,(F(lengths[z]),F(0))))):return False
 if e!=T:return B.restrict_m(d)
 # Global minimum among U lies in Z. Split on a possible minimizing z0.
 bounds=[]
 for z0 in range(n):
  C=B.copy()
  if not all(C.ge(to_eps(sub(y,ys[z0]))) for y in ys):continue
  ok=True
  for z in range(n):
   if rem[z]:
    upper=add(rows[z],scl(sub(ys[z],ys[z0]),rem[z]*H(labs[z][0])))
    if not C.ge(to_eps(sub(upper,(F(lengths[z]),F(0))))):ok=False;break
  if ok and C.restrict_m(d):bounds.append(C)
 if not bounds:return False
 # Hull is only a relaxation, so safe to retain possible gaps.
 B.lo=min(C.lo for C in bounds);B.hi=max(C.hi for C in bounds)
 return True

def gate(d,comp,edges,rem,b,known,edgeinfo,inflate=1):
 ds,E,labs,g,mu=comp;n=len(ds);e=len(E)
 if e<T and not any(rem):return None
 # For an uncertain direct graph only use half the remaining stub cost.
 cost=3*T+sum(a*(l-1) for a,(r,l) in zip(ds,labs))+sum(k*ell for i,j,k,ell in edges)+(sum(rem) if inflate==1 else (sum(rem)+1)//2)
 B=Bounds(b.lo,min(b.hi,F(T,d*cost)))
 if not B.restrict_m(d):return None
 if inflate==1 and not harmonic(d,comp,edges,rem,B):return None
 known=dict(known)
 for i,j,k,ell in edges:
  R=1/H(labs[i][0],labs[j][0]);target=(R*(1-R),-ell*R)
  v=scl(sub(add(g[i],g[j]),target),F(1,2))
  if (i,j) in known and not B.eq(sub(v,known[i,j])):return None
  known[i,j]=v
 limits=cubic_pairs(d,comp,edges,B,known,edgeinfo)
 if limits is None:return None
 G=short_inv(d,comp,edges,rem,edgeinfo,inflate)
 delta={key:sub(v,(G[key[0]][key[1]],F(0))) for key,v in known.items()}
 # Unknown V entries with affine lower/upper bounds also constrain PSD pair contrasts.
 lower,upper=limits
 for (i,j),ls in lower.items():
  if i==j:continue
  q=add(delta[i,i],delta[j,j])
  for l in ls:
   if not B.ge(sub(q,scl(sub(l,(G[i][j],F(0))),2))):return None
  for u in upper[i,j]:
   if not B.ge(add(q,scl(sub(u,(G[i][j],F(0))),2))):return None
 # A full incidence configuration with no remaining stubs is the entire connected branch.
 if e==T and not any(rem):
  if not B.eq((-F(T,d*cost),F(1))):return None
  for v in delta.values():
   if not B.eq(v):return None
  if not B.restrict_m(d):return None
  return B,known,G

 for i in range(n+e):
  if not B.ge(delta[i,i]):return None
 for (i,j),v in delta.items():
  if i==j:continue
  q=add(delta[i,i],delta[j,j])
  if not B.ge(add(q,scl(v,2))) or not B.ge(sub(q,scl(v,2))):return None
 for (i,j),v in delta.items():
  if i==j:continue
  a,b=delta[i,i];c,f=delta[j,j];g0,h=v
  z0=a*c-g0*g0;z1=a*f+b*c-2*g0*h;z2=b*f-h*h
  vals=[z0+z1*t+z2*t*t for t in (B.lo,B.hi)]
  if z2<0:
   t=-z1/(2*z2)
   if B.lo<t<B.hi:vals.append(z0+z1*t+z2*t*t)
  if max(vals)<0:return None
 for ai,(z,w,h,k,D,l,f) in enumerate(edgeinfo,n):
  I=[z,w,ai]
  for signs in [(1,1,1),(1,-1,1),(-1,1,1),(1,1,-1),(1,1,-2),(1,-1,2),(1,-2,1)]:
   q=Z
   for i,x in zip(I,signs):
    for j,y in zip(I,signs):q=add(q,scl(delta[tuple(sorted((i,j)))],x*y))
   if not B.ge(q):return None
 if not B.restrict_m(d):return None
 return B,known,G
