"""Exact order-23 six-server profile certificates. Python standard library only."""
from math import comb
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
import json,gzip,base64
from pathlib import Path

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def H(N,k,h):return F(C(N-h,k), C(N,k))
def K(x,M,B):
 assert 0<=x<=M and B>=1
 z=0
 while x:
  x-=(x*min(M,B)+M-1)//M;M-=1;z+=1
 return z

def minB(d,q,r,l):return min(max(d-h,q-1+(l<q-1) if h==1 else 0)+1 for h in range(1,r+1))
def no1(a,b,M,A,B,l):return a*A+b<=M and b*B+a<=M and a*b<=M-a-b and 2*a*b-l<=M-a-b
def minUnion(a,B):
 if a<2:return a*B
 if a==2:return B
 return min((a-1)*B,(3*B+1)//2+(a-3)*B)
def no2(a,b,M,A,B,l):
 if a and b and no1(a-1,b-1,M-1,A,B,l):return True
 if no1(a,b,M,A,B,l):return True
 if a>=2 and b*B<=M-a and minUnion(a,max(A,2*b-min(b,l)+1) if b else A)<=M-b:return True
 if b>=2 and a*A<=M-b and minUnion(b,max(B,2*a-min(a,l)+1) if a else B)<=M-a:return True
 return a>=2 and b>=2 and a*A-(a-1)<=M-b and b*B-(b-1)<=M-a and a*b-(max(a,b) if l else 0)<=M-a-b-1

def minX(n,d,A,l):
 q=A-d;M=n-d-1;B=minB(d,q,d//2,l);E=minB(d,q,d-d//2,l)
 if any(no1(a,q+1-a,M,B,E,l) for a in range(q+2)):return q+1
 if any(no2(a,q+2-a,M,B,E,l) for a in range(q+3)):return q+2
 return q+3

def profiles(n,d,k,l,c,A=11):
 V=n-d-1;q=A-d;M=(k,d-k,l,V-l);min_x=minX(n,d,A,l);a=d//2;b=d-a;D=C(d,a)
 for g,m in enumerate(M):
  if m==0:continue
  for s in product(*(range(v+1-(i==g)) for i,v in enumerate(M))):
   h=s[0]+s[1];j=s[2]+s[3];deg=h+j+(g<2)
   if h<1 or deg<d or ((g%2==0)!=(deg>=c)):continue
   if deg==d and s[0]+s[2]<k:continue
   if h==1 and (s[0]!=1 or j<q-1 or (g<2 and j<q) or (j==q-1 and s[3]>0)):continue
   W=g>=2;center=g==0;weak=h==1 and j==q-1;sing=h==1 and W;special=sing and j==q and s[3]>0
   wcap=(min(j,1) if j<=q else j) if center else 0
   wweak=2*int(center and j>=2*q and h>=2 and s[2]>=q-1)
   wsp=j*int(center and j>=q+3)
   lowcap=(min(s[3],1) if j<=q else s[3]) if center else 0
   highcap=(min(s[2],1) if j<=q else s[2]) if center else 0
   tri=2*int(center and h>=d-2 and j>=2*max(q-1,A-2-h)+2)
   def eligible(z):
    if not center or j<q+3:return False
    if j>=2*q:return True
    m=j-q-1;lo=max(z,q-s[2],1);hi=min(q,s[3]-int(q+1<c),m*(m-1))
    return any(all(C(t,r)<=(V-j)*C(t-2,r-2)+m*C(m-r,r) for r in range(1,t+1)) for t in range(lo,hi+1))
   row=[int(weak)-wweak,int(sing)-wcap,int(h==1 and not W)-h*int(center),int(special)-wsp,int(sing and g==3)-lowcap,int(sing and g==2)-highcap]
   f=C(d-h,a-h)+C(d-h,b-h)
   row.append((D*min_x-V*f) if W else 0)
   for z in range(1,q+1):row.append(int(special and s[3]>=z)-int(eligible(z))*(s[3] if q+1<c else j))
   if k<d:row.append(int(special)-tri)
   if q+1<c:
    m=d-1-h;Cm=max(((c-1-z)*min(z-1,m) for z in range(2,d+1)),default=0)
    maxs=Cm*s[3]//(Cm+2*m) if m>0 and Cm+2*m>0 else s[3]
    maxs=max(maxs,min(2,s[3]) if s[3]>=q else 0)
    row.append(int(special and s[2]==0)-int(eligible(q))*maxs)
   for e in range(1,min(3,V-1-q)+1):
    jv=q+e;low_v=jv+1<c;r=e+1
    for z in range(r,jv+1):
     ok=j>=q+2 or z*(z-1)<=(V-j)*e*(e+1)
     if e==1 and j==q+2 and q>=3 and j<2*q:ok=C(z,2)<=(V-j)+z//2
     cap0=min(wcap,s[3] if low_v else s[2]) if ok else 0
     row.append(int(sing and j==jv and s[3]>=z)-cap0)
   yield (g,*s),row

def cross(p):
 g,*s=p;I=len(s)
 return [s[j]*(g==i)-s[i]*(g==j) for i in range(I) for j in range(i+1,I)]

def value(M,p,a):
 g,*s=p;I=len(M);u=a[0];r=a[1:1+I];b=a[1+I:];S=[x+y for x,y in zip(r,b)]
 if S[g]==M[g]:return F(1)
 R=B=Z=F(1)
 for i,m in enumerate(M):
  if not m:continue
  N=m-(i==g);R*=H(N,r[i],s[i]);B*=H(N,b[i],s[i]);Z*=H(N,S[i],s[i])
 if u and g<2:R=Z=F(0)
 return F(S[g],M[g])+F(M[g]-S[g],M[g])*(R+B-Z)

def bound(M,ps,aa,ww,th,la,D):
 I=len(M);assert len(th)==I*(I-1)//2 and all(type(t)==int for t in th);assert all(type(t)==int and t>=0 for t in la)
 assert len(aa)==len(ww) and all(type(w)==int and w>0 for w in ww)
 if aa:assert sum(ww)==D>0
 else:assert D==1
 u=0
 for a,w in zip(aa,ww):
  assert len(a)==1+2*I and a[0] in (0,1) and all(type(x)==int and x>=0 for x in a)
  r=a[1:1+I];b=a[1+I:]
  assert all(r[i]+b[i]<=M[i] for i in range(I)) and sum(r)+a[0]>0 and sum(b)>0 and sum(a)<=11
  u+=w*int(a[0] or not sum(r[:2]) or not sum(b[:2]))
 mx={}
 for p,cc in ps:
  assert len(cc)==len(la);g=p[0]
  val=sum((w*value(M,p,a) for a,w in zip(aa,ww)),F(0))+sum(t*x for t,x in zip(th,cross(p)))-sum(t*x for t,x in zip(la,cc))
  mx[g]=max(mx.get(g,val),val)
 assert set(mx)=={i for i,m in enumerate(M) if m}
 return F(u+sum(M[g]*x for g,x in mx.items()),D)

def expand(pairs,size):
 out=[0]*size;seen=set()
 for i,v in pairs:
  assert type(i)==type(v)==int and 0<=i<size and i not in seen and v
  seen.add(i);out[i]=v
 return out

def verify_file(path,n,d,c,missing=()):
 doc=json.loads(gzip.decompress(base64.b64decode(path.read_bytes(),validate=False)))
 assert (doc['n'],doc['d'],doc['c'])==(n,d,c)
 V=n-d-1;seen=set();worst=F(0)
 for k,l,tag,*data in doc['rows']:
  assert type(k)==type(l)==int and 0<=k<=d and 0<=l<=V and (k,l) not in seen
  seen.add((k,l));M=(k,d-k,l,V-l);ps=list(profiles(n,d,k,l,c))
  if tag=='i':
   assert len(data)==1
   if data[0]=='no singleton centre':assert k==l==0
   else:assert data[0]=='empty region' and any(m and all(p[0]!=i for p,_ in ps) for i,m in enumerate(M))
   continue
  assert ps
  L=len(ps[0][1])
  if tag=='s':
   th,la=data;assert bound(M,ps,[],[],expand(th,6),expand(la,L),1)<0
  else:
   assert type(tag)==int and tag>0
   aa,ww,th,la=data
   z=bound(M,ps,aa,ww,expand(th,6),expand(la,L),tag)
   assert z<12,(n,d,k,l,z)
   worst=max(worst,z)
 expect={(k,l) for k in range(d+1) for l in range(V+1) if k!=0 or d*(c-4)>=2*V}
 assert seen==expect-set(missing),(expect-seen,seen-expect)
 print(n,d,len(seen),'PASS; maximum',worst,float(worst),flush=True)

def scalar():
 for n,cs in [(23,{4:7,5:11,6:12,7:12})]:
  for d,c in cs.items():
   M=n-2
   for m in range(3,c-2):
    for t in range(2,m):
     a=2+t+K(min(M-t,M-max(2*d,11)+3),M-t,max(1,d-t+1))
     b=min(2+m+K(int((M-m-1)*(H(m,r,t)+H(m,m-r,t))),M-m,max(1,d-max(r,m-r)+1)) for r in range(1,m))
     assert min(a,b)<=11,(n,d,m,t)
 for n,p,z,j,S in [(23,4,1,7,19),(24,3,1,8,20),(24,3,0,7,6)]:
  M=n-4;f=F(2,3)*H(M-1,p,j)+F(1,3)*H(M-1,z,j);g=F(1,3)*H(M-1,p,1)
  assert max(3+p+z+F(M-p-z,M)*(s*f+(M-s)*g) for s in range(S+1))<12
 for n,d0 in [(23,8),(24,9)]:
  for d in range(d0,n):
   assert min(k+(n-k)*(H(n-1,k//2,d)+H(n-1,(k+1)//2,d)-H(n-1,k,d)) for k in range(2,12))<12
 print('scalar thresholds, d=3, and dense cases PASS',flush=True)

if __name__=='__main__':
 scalar()
 root=Path(__file__).with_name('agent38_certificates')
 for d,c in {4:7,5:11,6:12,7:12}.items():
  verify_file(root/f'23_{d}.b64',23,d,c)
