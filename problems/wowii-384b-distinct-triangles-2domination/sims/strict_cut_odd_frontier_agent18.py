"""Exact standard-library replay of the odd frontier certificates.
The optional coverage check invokes the earlier integer-certified assignment checker.
Each certificate is [h,profile,D,double,samples,potentials,feature_weights,bound].
"""
from itertools import product,combinations
from functools import lru_cache
from math import comb,lcm,prod
from fractions import Fraction

def C(n,r):return comb(n,r) if 0<=r<=n else 0

def sizes(h,a,b,s,t,z,q):
 K=(h+1)//2;J=h//2
 return (a-z,z,s,K-a-s,b,q,t-q,J-b-t)

@lru_cache(None)
def vectors(ns):return tuple((v,sum(v)) for v in product(*(range(n+1) for n in ns)))
@lru_cache(None)
def edgeA(v,own=False):
 u,z,s,w=v;n=sum(v)
 if own:return min(C(n,2),C(s,2)+(z+min(s,1)*z)//2)
 return min(C(n,2),C(s,2)+(2*z+u+w+min(s,2)*z+min(s,1)*(u+w))//2)
@lru_cache(None)
def edgeB(v,own=False):
 u,q,t,w=v;s=q+t;n=sum(v)
 if own:return C(s,2)
 return min(C(n,2),C(s,2)+((u+w) if s else (u+w)//2))

def mixed(j,A,B,sat):
 a,z,s,w=A;b,q,t,v=B
 nonA=s+w;nonB=q+t+v
 if j<4:
  base=nonA*nonB+b*min(1,nonA if sat else nonA+a)
  if sat:base+=min(a*min(2,t),0 if j==0 else t)+min(z*min(2,q),0 if j==1 else q)
  else:base+=a*min(2,nonB)+z*min(2,q+v)
 else:
  base=nonA*nonB+b*min(2,nonA)
  if sat:base+=a*min(1,t)+z*min(1,q)
  else:base+=a*min(1,sum(B))+z*min(1,q+v)
 return min(sum(A)*sum(B),base)

def options(h,a,b,s,t,z,q,aug=False,double=False):
 N=sizes(h,a,b,s,t,z,q);sat=t==2*a and a>0
 for j,nj in enumerate(N):
  if not nj:continue
  nn=list(N);nn[j]-=1
  own=nn[:4] if j<4 else nn[4:];cross=nn[4:] if j<4 else nn[:4]
  if j in (0,4):IV=[(v,i) for v,i in vectors(tuple(own)) if i==1]
  elif j==1:IV=[(v,i) for v,i in vectors(tuple(own)) if i==2 and v[1]==z-1]
  elif j in (3,7):IV=[(v,i) for v,i in vectors(tuple(own)) if i<=1]
  else:IV=vectors(tuple(own))
  CV=vectors(tuple(cross))
  if j in (0,1,4):CV=[(v,c) for v,c in CV if c==2 or (aug and j==0 and c==1)]
  if j==0 and sat:CV=[(v,c) for v,c in CV if v[2]==c]
  if j==1:CV=[(v,c) for v,c in CV if v[0]==v[2]==0 and (not sat or v[3]==0)]
  if j>=4:
   if j==5:CV=[(v,c) for v,c in CV if v[1]>=1 and (not sat or v[0]+v[1]==1)]
   elif j==6:CV=[(v,c) for v,c in CV if v[1]==0 and v[0]>=1 and (not sat or v[0]==1)]
   elif sat:CV=[(v,c) for v,c in CV if v[0]+v[1]==0]
  for iv,i in IV:
   for cv,c in CV:
    if c<i+(j>=4):continue
    if j<4 and i==c and (iv[1]!=z-(j==1) or cv[0]):continue
    if j>=4 and c-i==1 and cv[1]:continue
    if j==1 and not aug and iv[0]+iv[1]>cv[3]:continue
    ls=(2-c,) if j in (0,1,4) else range(3)
    A,B=(iv,cv) if j<4 else (cv,iv)
    E=edgeA(iv,True)+edgeB(cv) if j<4 else edgeB(iv,True)+edgeA(cv)
    U0=min(C(i+c,2),E+mixed(j,A,B,sat))
    for l in ls:
     if j not in (0,1,4):
      if l<2 and (c+l<3 or i+c+l<3):continue
      if (i+l>=2)!=(j in (2,5,6)):continue
     elif i+c+l<3:continue
     cap=(2 if j<4 else 1) if aug else 1
     margin=0 if aug else 1+(j>=4)
     # double marked vertex among B heavy vertices; d=1 only if l>=2 and margin>=2
     marks=(0,1) if double and j in (5,6) and l>=2 and c-i>=2 else (0,)
     for m in marks:
      U=U0+(min(l,cap+m) if c-i>=margin else 0)
      if j==1:U=min(U,6 if z<=1 else 5 if z==2 else 4)
      if U>=2:yield (j,A+B,l,min(h+1,U),m)

def count(N,d,q,l):
 base=1;zero=1;one=0
 for n,r,k in zip(N,d,q):
  base*=C(n,k);zz=C(n-r,k);oo=r*C(n-r,k-1);zero,one=zero*zz,one*zz+zero*oo
 return base-(zero if l<2 else 0)-(one if l==0 else 0)

def max_adj(p):return max(min(p,C(p,2)),3*(p-1)//2 if p>=2 else 0,2*p-4 if p>=2 else 0)
@lru_cache(None)
def pair_feasible(p,a,b,t,z):
 d=a+b-z
 if not 0<=d<=2:return False
 tied_max=6 if z<=1 else 5 if z==2 else 4
 for D in combinations(range(2,4),d):
  for Z in combinations([L for L in range(2,tied_max+1) if L not in D],z):
   available=[L for L in range(2,7) if L not in D+Z]
   high=min(t,2,2*(a-z))
   for r in range(p+1):
    f=p-r;e=f if r==0 else 3*f//2 if r==1 else 2*f;e=min(e,C(p,2))
    cap=high+sum(max(1,min(3,6-L+C(min(r,3),2))) for L in available)
    if r==2 and e==2*f:
     eqcap=high+sum(3 if L<=3 else 1 for L in available)
     if C(p,2)<=max(e-1+cap,e+eqcap):return True
    elif C(p,2)<=e+cap:return True
 return False

def profiles(h,aug):
 K,J=(h+1)//2,h//2
 for a in range(min(4 if aug else 3,K)+1):
  for b in range(min(2,J,(4 if aug else 3)-a)+1):
   extra=max(p for p in range(K+1) if C(p,2)-max_adj(p)<=3*(5-a-b)+2)
   for s in range(min(2*b+extra,K-a)+1):
    for t in range(min(2*a,J-b)+1):
     if s>2*b+max(p for p in range(K+1) if C(p,2)-max_adj(p)<=3*(5-a-b)+min(2,t,2*(2-b))):continue
     if aug and s>2*b+2:continue
     zmax=min(a,3 if aug and a+b<4 else 2)
     if not aug and t>=2*a-1:zmax=min(zmax,1)
     for z in range(zmax+1):
      if not any(pair_feasible(p,a,b,t,z) for p in range(max(0,s-2*b),min(s,2 if aug else s)+1)):continue
      for q in range(max(0,t-2*(a-z)),min(t,2*z)+1):yield a,b,s,t,z,q

def lowbonus(N,q,aug,double=False):
 K=sum(N[:4]);J=sum(N[4:])
 if len(q)==2:
  if tuple(q)==(K,J):return Fraction(0)
  return Fraction(q[0]*(q[0]-1),K*(K-1)) if aug else Fraction((1+double)*q[0]*q[1],K*J)
 if aug:
  L=[]
  for i in range(4):
   for j in range(i,4):
    if i==j and N[i]>=2:L.append(Fraction(q[i]*(q[i]-1),N[i]*(N[i]-1)))
    elif i!=j and N[i] and N[j]:L.append(Fraction(q[i]*q[j],N[i]*N[j]))
  return min(L)
 return (1+double)*min(Fraction(q[j],N[j]) for j in (2,3) if N[j])*min(Fraction(q[j],N[j]) for j in (5,6,7) if N[j])

def guard_rhs(h,profile,aug,double=False):
 a,b,s,t,z,q=profile;slack=2*a-t
 ps=[p for p in range(max(0,s-2*b),min(s,2 if aug or double else s)+1) if pair_feasible(p,a,b,t,z)]
 if not ps:return None
 return (0 if aug else 1,0 if aug else 1,max(0,a-2*slack),max(0,z-2*slack),max(0,a-z-2*slack),min(ps),-max(ps),min(C(p,2)-max_adj(p) for p in ps))

def guard_values(j,d,l,a,z):
 i,c=(sum(d[:4]),sum(d[4:])) if j<4 else (sum(d[4:]),sum(d[:4]))
 A=j in (2,3);B=j>=5;gA=A and c+l==3;P=j==2 and d[4]==0
 return (int(A and l>=1 and c-i>=1),int(B and l>=1 and c-i>=2),int(gA and d[5]+d[6]>=2),int(gA and d[5]>=2 and c>i and d[1]<z),int(gA and d[6]>=2 and d[0]<a-z),int(P),-int(P),C(d[2],2) if B and c+l==3 else 0)

import json,gzip,base64,sys
from pathlib import Path
pairs=list(combinations(range(8),2))
def tlabels(profile):
 a,bb,s,t,z,q=profile;d=a+bb-z;tm=6 if z<=1 else 5 if z==2 else 4
 return [D+Z for D in combinations(range(2,4),d) for Z in combinations([L for L in range(2,tm+1) if L not in D],z)]

def feature_rhs(h,p,aug,double):
 K=(h+1)//2;J=h//2
 rhs=list(guard_rhs(h,p,aug,double))
 # Dense ordinary flexible pair capacities, B to A, and A to B+u (or B-w+two lows).
 specs=[(1,0,range(1,J//2+1))]
 if aug:specs.append((0,2,range(1,K//2+1)))
 # double branch not using reverse lemma here (extra removed common vertex issue).
 for side,loss,ps in specs:
  for v in ps:rhs.append(-4*v*(v+1+loss))
 if double:rhs.extend([1,-1])
 # Global truncated triangle sums, both no-tight budget and mixed triangle budgets.
 labels=range(2,h+2);ts=tlabels(p)
 for r in range(0,h+1,4):
  demand=sum(max(0,L-r) for L in labels)
  rhs.append(demand-max(2*sum(ls)+sum(max(0,L-r) for L in ls) for ls in ts))
  rhs.extend([2*demand,demand,2*demand,2*demand])
 return rhs

def features(h,p,aug,double,j,d,l,U,m):
 a,bb,s,t,z,q=p;K=(h+1)//2;J=h//2;side=int(j>=4)
 own,cross=(d[:4],d[4:]) if not side else (d[4:],d[:4]);i,c=sum(own),sum(cross)
 val=list(guard_values(j,d,l,a,z))
 flex=(j in (3,7) and i+l==1 and (cross[0]+cross[1] if side else cross[0])==0 and 2*c>(K if side else J))
 guard=(j not in (0,1,4) and c+l==3)
 cap=C(cross[3],2) if guard else 0
 specs=[(1,0,range(1,J//2+1))]
 if aug:specs.append((0,2,range(1,K//2+1)))
 for sd,loss,ps in specs:
  for v in ps:val.append(cap*int(side==1-sd)-4*v*int(side==sd and flex))
 if double:val.extend([m,-m])
 # Triangle cap from existing mixed and side-edge bounds.
 lowcap=min(l,(2 if aug and not side else 1)+m) if c-i>=(0 if aug else 1+side) else 0
 A=d[:4];B=d[4:];sat=t==2*a and a>0
 O=edgeA(A,True) if not side else edgeB(B,True)
 X=edgeB(B) if not side else edgeA(A)
 M=mixed(j,A,B,sat)
 A0=(0,0,A[2],A[3]);B0=(0,B[1],B[2],B[3]);O0=edgeA(A0,True) if not side else edgeB(B0,True);X0=edgeB(B0) if not side else edgeA(A0)
 V=min(C(sum(A0)+sum(B0),2),O0+X0+sum(A0)*sum(B0))+lowcap
 if j in (0,1,4):V=0
 for r in range(0,h+1,4):
  val.append(max(0,V-r))
  # Remove all X, all M, orientation BBA (A-X and B-M), orientation AAB.
  val.extend([2*max(0,O+M+lowcap-r)+M,
              max(0,O+X+lowcap-r)+2*X,
              2*max(0,O+lowcap+(M if not side else X)-r)+3*M*side,
              2*max(0,O+lowcap+(X if not side else M)-r)+3*M*(1-side)])
 return val


def verify(row):
 h,profile,aug,double,samples,beta,eta,reported=row
 assert type(aug) is bool and type(double) is bool and not (aug and double)
 assert h>=3 and h%2==1
 p=tuple(profile);a,bb,s,t,z,q=p;N=sizes(h,*p);K=sum(N[:4]);J=sum(N[4:]);active=[j for j,n in enumerate(N) if n]
 assert p in set(profiles(h,aug))
 if double:assert s<=2*bb+2 and t>0
 assert guard_rhs(h,p,aug,double) is not None
 if not samples:
  assert not beta and not eta and reported is None
  ops=0
  for j,d,l,U,m in options(h,*p,aug,double):
   assert U<h+1;ops+=1
  return None,ops
 assert len(beta)==len(active)+28 and all(type(v) is int for v in beta)
 rhs=feature_rhs(h,p,aug,double)
 assert len(eta)==len(rhs) and all(type(v) is int and v>=0 for v in eta)
 B=dict(zip(active,beta));G=[[0]*8 for _ in range(8)]
 for (u,v),x in zip(pairs,beta[len(active):]):G[u][v]=x;G[v][u]=-x
 ss=[(tuple(q),w) for q,w in samples];Ds=[];bon=[]
 for q,w in ss:
  cap=(K,J) if len(q)==2 else N
  assert len(q)==len(cap) and type(w) is int and w>0
  assert all(type(m) is int and 0<=m<=n for m,n in zip(q,cap))
  Ds.append(prod(C(n,m) for n,m in zip(cap,q)));bon.append(lowbonus(N,q,aug,double))
 M=lcm(*Ds,*(v.denominator for v in bon));P=sum(w for _,w in ss)
 alpha=[None]*h;num=0
 @lru_cache(None)
 def side_count(j,da,db,l,q):return count((K-(j<4),J-(j>=4)),(da,db),q,l)
 nonzero=[(i,x) for i,x in enumerate(eta) if x]
 for j,d,l,U,m in options(h,*p,aug,double):
  num+=1;NN=list(N);NN[j]-=1
  assert j in active and 2<=U<=h+1 and all(0<=v<=n for v,n in zip(d,NN))
  f=features(h,p,aug,double,j,d,l,U,m)
  assert len(f)==len(rhs)
  r=-B[j]-sum(g*v for g,v in zip(G[j],d))-sum(g*f[i] for i,g in nonzero)
  for (q,w),D in zip(ss,Ds):
   c=side_count(j,sum(d[:4]),sum(d[4:]),l,q) if len(q)==2 else count(NN,d,q,l)
   assert 0<=c<=D;r+=w*(M//D)*c
  if alpha[U-2] is None or r<alpha[U-2]:alpha[U-2]=r
 for k in range(h-2,-1,-1):
  if alpha[k+1] is not None and (alpha[k] is None or alpha[k]>alpha[k+1]):alpha[k]=alpha[k+1]
 if None in alpha:assert reported is None;return None,num
 lower=Fraction(sum(alpha)+sum(N[j]*B[j] for j in active)+sum(g*v for g,v in zip(eta,rhs))+sum(w*int(M*v) for (_,w),v in zip(ss,bon)),M*P)
 assert lower==Fraction(reported) and lower>K,(h,p,aug,double,lower,reported)
 return lower,num

def main(path,full=False,orders=()):
 rows=json.loads(gzip.decompress(base64.b64decode(Path(path).read_text())))
 checked={};stats={}
 for row in rows:
  h,p,aug,double=row[:4];key=(h,aug,double,tuple(p));assert key not in checked
  val,n=verify(row);checked[key]=val;stats.setdefault((h,aug,double),[]).append((val,n))
  vectors.cache_clear();edgeA.cache_clear();edgeB.cache_clear()
 for (h,aug,double),vals in sorted(stats.items(),reverse=True):
  print('h=',h,'D=',aug,'double=',double,'profiles=',len(vals),'options=',sum(n for v,n in vals),'min finite=',min((v for v,n in vals if v is not None),default=None),flush=True)
 print('PASS exact certificate replay:',len(checked),'profiles',sum(n for vals in stats.values() for _,n in vals),'local options',flush=True)
 if full:
  from strict_cut_odd_augmentation_agent18 import prove
  for h in orders or sorted({k[0] for k in checked},reverse=True):
   missing=[]
   for aug in (True,False):
    fail=prove(h,int(aug));keys={(h,aug,bool(x[6]),tuple(x[:6])) for x in fail}
    actual={k for k in checked if k[:2]==(h,aug)}
    assert actual<=keys,(h,aug,actual-keys)
    missing.extend(sorted(keys-actual))
   print('COVERAGE h=',h,'remaining=',len(missing),missing,flush=True)
   assert not missing,(h,missing)
   print('PASS full profile coverage h=',h,flush=True)
if __name__=='__main__':
 default=Path(__file__).resolve().parent.parent/'im-results'/'strict-cut-odd-frontier-certs-agent18.json.gz.b64'
 args=sys.argv[1:];full='--full' in args;args=[a for a in args if a!='--full']
 main(args[0] if args else default,full,tuple(map(int,args[1:])))
