from functools import lru_cache
from fractions import Fraction as F
from math import comb
import itertools,sys,time
def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def phi(m,p,s):
 if s<0:return 0
 if s==0:return 1
 if s==1:return m-2*p
 z=(m-2*p)*phi(m,p,s-1)+(m+s-2)*phi(m,p,s-2)
 assert z%s==0
 return z//s
Q=2**32
H=int(sys.argv[1]) if len(sys.argv)>1 else 12
N=int(sys.argv[2]) if len(sys.argv)>2 else 50

def polyprod(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

@lru_cache(None)
def forward(h,eps,k):
 d=h-eps
 a=eps+2*k;b=d-2*k
 return [x*2**b for x in polyprod([(-1)**j*C(a,j) for j in range(a+1)],[C(b,j) for j in range(b+1)])]

@lru_cache(None)
def backward(h,eps,k):
 d=h-eps;out=[]
 for l in range(d//2+1):
  b=eps+2*l
  p=sum((-1)**i*C(2*k,i)*C(2*h-2*k,b-i) for i in range(b+1))
  out.append(p-sum(out[u]*C(d-2*u,l-u) for u in range(l)))
 return out

def nd(h,eps):return (h-eps)//2+1

@lru_cache(None)
def matrix(L,K,j,h):
 n=L+K;eps0=L%2;eps=n%2;r=h-j;s=K-r;a=L+1-2*j;m=2*h
 if r<0 or s<0 or a+s<r or (j==0 and r==0):return None
 fac=1 if r==0 else C(a+s-1,r-1)
 if not fac:return None
 cols=[]
 for l in range(nd(j,eps0)):
  old=forward(j,eps0,l);f=[0]*(h+1)
  for k0,c in enumerate(old):
   for k1 in range(r+1):
    k=k0+k1
    w=phi(m,2*k,s) if r==0 else a*phi(m,2*k,s)+(2*j-4*k0)*phi(m+2,2*k+1,s-1)+2*j*phi(m+2,2*k+1,s-2)
    f[k]+=c*(-1)**k1*C(r,k1)*w*fac
  g=[sum(f[k]*backward(h,eps,k)[u] for k in range(h+1)) for u in range(nd(h,eps))]
  den=(r or 1)*2**(2*h)
  assert all(x>=0 and x%den==0 for x in g),(L,K,j,h,l,g,den)
  cols.append([x//den for x in g])
 if not any(any(g) for g in cols):return None
 return list(zip(*cols))

# normalized gamma corner vectors, with weighted sum 1
# store integer vector and its positive denominator
@lru_cache(None)
def corners(L,j,bounds):
 d=j-L%2;ell=d//2
 assert len(bounds)==ell
 out=[]
 for v in itertools.product(*[(l,u) if l!=u else (l,) for l,u in bounds]):
  a=[Q**ell];x=1
  for k,r in enumerate(v,1):x*=r;a.append(x*Q**(ell-k))
  den=sum(a[k]*2**(d-2*k) for k in range(ell+1));out.append((a,den))
 return out

# exact rational optimization over rank ratio intervals.
# each row has a collection of (a,b,den) normalized linear form values
# use Dinkelbach on finite corners; current bound pruning
# returns floor or ceiling scaled by Q.
def optimize(rows,rank,up,old):
 # rows indexed j=1..v for positive prefix, or singleton j=0 for root
 def opt(num,den):
  aa=[];bb=[];zz=[]
  for row in rows:
   # choose exact best gamma corner for signed objective
   best=None
   for a,b,d in row:
    x=a*den-b*num
    if best is None or ((x*best[2]>best[3]*d) if up else (x*best[2]<best[3]*d)):
     best=(a,b,d,x)
   a,b,d,x=best;aa.append(F(a,d));bb.append(F(b,d));zz.append(F(x,d))
  # rank corner via backwards recurrence
  z=zz[-1];rr=[]
  for k in range(len(rows)-2,-1,-1):
   l,u=rank[k];v=u if (z>0)==up else l;rr.append(v);z=zz[k]+z*v/Q
  # z is optimum sign, need actual ratio only when improving
  return z,aa,bb,rr[::-1]
 def ratio(aa,bb,rr):
  a=aa[0];b=bb[0];x=F(1)
  for k,r in enumerate(rr,1):x*=F(r,Q);a+=x*aa[k];b+=x*bb[k]
  assert b>0,(a,b,rr)
  return a/b
 if old is not None:
  z,aa,bb,rr=opt(old,Q)
  if z<=0 if up else z>=0:return old
  cur=ratio(aa,bb,rr)
 else:
  aa=[F(row[0][0],row[0][2]) for row in rows];bb=[F(row[0][1],row[0][2]) for row in rows];cur=ratio(aa,bb,[v[0] for v in rank])
 for it in range(1000):
  z,aa,bb,rr=opt(cur.numerator,cur.denominator)
  if z==0:break
  nxt=ratio(aa,bb,rr);assert nxt>cur if up else nxt<cur
  cur=nxt
 else:raise RuntimeError('iterations')
 return -((-cur.numerator*Q)//cur.denominator) if up else (cur.numerator*Q)//cur.denominator

# Every candidate sign is checked exactly; the floating grid only proposes points.
def robust_gamma_signs(bounds):
 from math import exp,log
 m=len(bounds);pts=[];prev=F(0)
 for e in range(1,m):
  # Search between inverse adjacent-ratio scales, extended in both directions.
  x0=Q/bounds[e-1][0];x1=Q/bounds[e][1]
  center=(log(x0)+log(x1))/2;span=max(1.0,abs(log(x1)-log(x0)))
  candidates=[exp(center+span*t/100) for t in range(-100,101)]
  def approx(t):
   z=(-1)**(m+e)
   for i in range(m-1,-1,-1):
    z=(-1)**(i+e)+t*z*(bounds[i][0] if z>0 else bounds[i][1])/Q
   return z
  found=None
  for t in sorted(candidates,key=approx,reverse=True):
   x=F(t).limit_denominator(1000000000)
   if x<=prev:continue
   z=F((-1)**(m+e))
   for i in range(m-1,-1,-1):z=(-1)**(i+e)+x*z*F(bounds[i][0] if z>0 else bounds[i][1],Q)
   if z>0:found=x;break
  if found is None:return None
  pts.append(found);prev=found
 return pts

# Direct pre-transition sign optimization, avoiding loss of output correlations.
def direct_signs(outcomes,rank,bounds):
 from math import exp,log,isfinite
 m=len(bounds);pts=[];prev=F(0)
 # normalized old-row corner output vectors (only floating candidate proposals)
 of=[[[float(F(v,d)) for v in a] for a,d in out] for out in outcomes]
 rf=[(l/Q,u/Q) for l,u in rank]
 def score(x,e,exact=False):
  if exact:
   a,b=x.numerator,x.denominator
   w=[(-1)**(i+e)*a**i*b**(m-i) for i in range(m+1)]
   z=[min(F(sum(x*y for x,y in zip(v,w)),d) for v,d in out) for out in outcomes]
   val=z[-1]
   for k in range(len(z)-2,-1,-1):val=z[k]+val*F(rank[k][0] if val>0 else rank[k][1],Q)
   return val
  w=[(-1)**(i+e)*x**i for i in range(m+1)]
  z=[min(sum(v*w0 for v,w0 in zip(a,w)) for a in out) for out in of];val=z[-1]
  for k in range(len(z)-2,-1,-1):val=z[k]+val*(rf[k][0] if val>0 else rf[k][1])
  return val
 for e in range(1,m):
  x0=Q/bounds[e-1][0];x1=Q/bounds[e][1]
  center=(log(x0)+log(x1))/2;span=max(1.0,abs(log(x1)-log(x0)))
  candidates=[exp(center+span*t/100) for t in range(-150,151)]
  candidates=[t for t in candidates if t>float(prev)]
  found=None
  for t in sorted(candidates,key=lambda x:score(x,e),reverse=True):
   x=F(t).limit_denominator(1000000000)
   if x<=prev:continue
   if score(x,e,True)>0:found=x;break
  if found is None:return None
  pts.append(found);prev=found
 return pts

# Compose a fixed suffix with one additional block, still as a positive
# linear map on the gamma coordinates of every rank of the new prefix.
def prepend(L,K,A,h,n):
 L0=L-K;js=range(1 if L0 else 0,min(h,(L0+1)//2)+1);d=nd(h,n%2)
 out={}
 for j0 in js:
  B=[[0]*nd(j0,L0%2) for _ in range(d)]
  for j,M in A.items():
   if j<j0:continue
   T=matrix(L0,K,j0,j)
   if T is None:continue
   for u in range(d):
    for v in range(len(T)):
     x=M[u][v]
     if x:
      for w,y in enumerate(T[v]):B[u][w]+=x*y
  if any(any(row) for row in B):out[j0]=B
 return out

def suffix_outcomes(L,A,h,n):
 js=list(range(1 if L else 0,min(h,(L+1)//2)+1));rank=[R[L][j] for j in js[1:]];d=nd(h,n%2)
 out=[]
 for j in js:
  m=A.get(j)
  if m is None:out.append([([0]*d,1)]);continue
  out.append([([sum(x*y for x,y in zip(row,a)) for row in m],den) for a,den in corners(L,j,G[L][j])])
 return out,rank

def output_ratios(outcomes,rank,d):
 local=[]
 for k in range(1,d):
  t=[[(a[k],a[k-1],den) for a,den in out] for out in outcomes]
  local.append((optimize(t,rank,False,None),optimize(t,rank,True,None)))
 return local

BRANCH_LIMIT=int(__import__('os').environ.get('BRANCH_LIMIT','100000'))
branch_stats=[0,0,0,0] # nodes, splits, leaves, maximum depth

def suffix_certify(L,A,h,n,depth=1):
 branch_stats[0]+=1;branch_stats[3]=max(branch_stats[3],depth)
 if branch_stats[0]>BRANCH_LIMIT:return False
 out,rank=suffix_outcomes(L,A,h,n);d=nd(h,n%2)
 local=output_ratios(out,rank,d)
 if all(local[i][0]>4*local[i+1][1] for i in range(len(local)-1)) or robust_gamma_signs(local) is not None or direct_signs(out,rank,local) is not None:
  branch_stats[2]+=1;return True
 if L==0:return False
 branch_stats[1]+=1
 # large blocks first; typically only small remaining blocks need deeper search
 for K in range(L,0,-1):
  if not suffix_certify(L-K,prepend(L,K,A,h,n),h,n,depth+1):return False
 return True

# R[n][h]=(lower,upper) rank ratios, G[n][h]=gamma ratio interval tuples
R=[{0:(Q,Q)}];G=[{0:()}]
certified=0; split_nodes=0; splits=0; leaves=0; maxdepth=0
for n in range(1,N+1):
 start=time.time();v=min(H,(n+1)//2);rankout={};fails=[];gammaout={h:[[None,None] for _ in range(nd(h,n%2)-1)] for h in range(1,v+1)}
 for K in range(1,n+1):
  L=n-K;jmin=1 if L else 0;vv=min(H,(L+1)//2)
  for h in range(1,v+1):
   v0=min(h,vv);js=list(range(jmin,v0+1));rank=[R[L][j] for j in js[1:]]
   mats=[matrix(L,K,j,h) for j in js]
   assert any(m is not None for m in mats),(n,K,h)
   for j,m in zip(js,mats):
    if m is None:continue
    a0=sum(m[k][0]*2**(h-n%2-2*k) for k in range(len(m)))
    assert all(sum(m[k][l]*2**(h-n%2-2*k) for k in range(len(m)))*2**(2*l)==a0 for l in range(nd(j,L%2)))
   # rank total output multiplier independent of gamma input; use first column
   if h>1:
    t=[]
    for j,m in zip(js,mats):
     m0=matrix(L,K,j,h-1) if j<=h-1 else None
     a=sum(m[k][0]*2**(h-n%2-2*k) for k in range(len(m))) if m else 0
     b=sum(m0[k][0]*2**(h-1-n%2-2*k) for k in range(len(m0))) if m0 else 0
     d=2**(j-L%2)
     t.append([(a,b,d)])
    if any(row[0][1] for row in t):
     lo,hi=rankout.get(h,(None,None));rankout[h]=(optimize(t,rank,False,lo),optimize(t,rank,True,hi))
   # all gamma corner transformed vectors
   outcomes=[]
   for j,m in zip(js,mats):
    if m is None:outcomes.append([([0]*nd(h,n%2),1)]);continue
    outcomes.append([([sum(x*y for x,y in zip(row,a)) for row in m],den) for a,den in corners(L,j,G[L][j])])
   local=[]
   for k in range(1,nd(h,n%2)):
    t=[[(a[k],a[k-1],d) for a,d in out] for out in outcomes]
    assert any(any(b for a,b,d in row) for row in t),(n,K,h,k)
    lo,hi=gammaout[h][k-1]
    if n>=27 and h>=9:
     l,u=optimize(t,rank,False,None),optimize(t,rank,True,None);local.append((l,u));gammaout[h][k-1]=[l if lo is None else min(l,lo),u if hi is None else max(u,hi)]
    else:gammaout[h][k-1]=[optimize(t,rank,False,lo),optimize(t,rank,True,hi)]
   if n>=27 and h>=9 and local:
    if not all(local[i][0]>4*local[i+1][1] for i in range(len(local)-1)) and robust_gamma_signs(local) is None and direct_signs(outcomes,rank,local) is None:
     A={j:m for j,m in zip(js,mats) if m is not None};branch_stats[:]=[0,0,0,0];ok=suffix_certify(L,A,h,n);print("SUFFIX",n,h,K,ok,branch_stats,flush=True);
     assert ok,(n,h,K,branch_stats)
     split_nodes+=branch_stats[0];splits+=branch_stats[1];leaves+=branch_stats[2];maxdepth=max(maxdepth,branch_stats[3])
    certified+=1
 for h,b in rankout.items():assert 0<b[0]<=b[1],(n,h,b)
 for h,bs in gammaout.items():
  assert all(0<l<=u for l,u in bs),(n,h,bs)
 R.append(rankout);G.append({h:tuple(tuple(v) for v in bs) for h,bs in gammaout.items()})
 if n>=2*H-1:
  for h in range(H,H+1):
   bs=G[n][h];m=min((F(bs[k][0],bs[k+1][1]) for k in range(len(bs)-1)),default=F(100));print(n,h,'min-factor',float(m),'signs',robust_gamma_signs(bs),'ratios',[(round(l/Q,5),round(u/Q,5)) for l,u in bs],flush=True)
 assert not fails
 print('n',n,'sec',round(time.time()-start,3),'fails',fails,flush=True)
print(f'certified {certified} (n,h,K) states; suffix nodes={split_nodes}, splits={splits}, leaves={leaves}, max depth={maxdepth}')
if H==12 and N==50:assert certified==3696
