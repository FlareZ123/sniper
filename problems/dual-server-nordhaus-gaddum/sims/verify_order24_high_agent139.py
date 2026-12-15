from math import comb
from fractions import Fraction as F
from itertools import product
from functools import lru_cache as cache
from pathlib import Path
import json,sys,gzip,base64
n=24; A=11

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@cache(None)
def H(N,k,h):return F(C(N-h,k),C(N,k))
def K(x,M,B):
 assert 0<=x<=M and B>=1
 z=0
 while x:x-=(x*min(M,B)+M-1)//M;M-=1;z+=1
 return z

def threshold(d):
 M=n-2
 for m in range(3,M):
  for t in range(2,m):
   a=2+t+K(min(M-t,M-max(2*d-3,A-2)),M-t,max(1,d-t+1))
   b=min(2+m+K(int((M-m-1)*(H(m,r,t)+H(m,m-r,t))),M-m,max(1,d-max(r,m-r)+1)) for r in range(1,m))
   if min(a,b)>A:return m+2
 return M+2

def minB(d,q,r,l,k):return min(max(d-h,q-1+(l<q-1 or k<d) if h==1 else 0)+1 for h in range(1,r+1))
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

def minX(d,l,k):
 q=A-d;M=n-d-1;B=minB(d,q,d//2,l,k);E=minB(d,q,d-d//2,l,k)
 if any(no1(a,q+1-a,M,B,E,l) for a in range(q+2)):return q+1
 if any(no2(a,q+2-a,M,B,E,l) for a in range(q+3)):return q+2
 return q+3

def profiles(d,k,l,c,weak_case=0):
 V=n-d-1;q=A-d;M=(k,d-k,l,V-l);min_x=minX(d,l,k);a=d//2;b=d-a;D=C(d,a)
 for g,m in enumerate(M):
  if m==0:continue
  for s in product(*(range(v+1-(i==g)) for i,v in enumerate(M))):
   h=s[0]+s[1];j=s[2]+s[3];deg=h+j+(g<2)
   if h<1 or deg<d or ((g%2==0)!=(deg>=c)):continue
   if deg==d and s[0]+s[2]<k:continue
   if h==1 and (s[0]!=1 or j<q-1 or (g<2 and j<q) or (j==q-1 and (s[3]>0 or k<d or weak_case==0))):continue
   W=g>=2;center=g==0;weak=h==1 and j==q-1;sing=h==1 and W;special=sing and j==q and s[3]>0
   wcap=(min(j,1) if j<=q else j) if center else 0
   wweak=2*int(center and j>=2*q and h==d-1 and s[2]>=q-1)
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
   if k<d:
    row.append(int(special)-tri)
    row.append(int(h==1 and not W and j==q)-int(center and h==d-1 and j>=2*q+1))
    row.append(int(sing and j==q)-min(wcap,2 if tri else 1))
   if q+1<c:
    m=d-1-h;Cm=max(((c-1-z)*min(z-1,m) for z in range(2,d+1)),default=0)
    maxs=Cm*s[3]//(Cm+2*m) if m>0 and Cm+2*m>0 else s[3]
    maxs=max(maxs,min(2,s[3]) if s[3]>=q else 0)
    row.append(int(special and s[2]==0)-int(eligible(q))*maxs)
   if q>=4:
    for e in range(1,min(3,V-1-q)+1):
     jv=q+e;low_v=jv+1<c;r=e+1
     for z in range(r,jv+1):
      ok=j>=q+2 or z*(z-1)<=(V-j)*e*(e+1)
      if e==1 and j==q+2 and j<2*q:ok=C(z,2)<=(V-j)+z//2
      cap0=min(wcap,s[3] if low_v else s[2]) if ok else 0
      row.append(int(sing and j==jv and s[3]>=z)-cap0)
   if weak_case:
    row.append((d+1)-V*int(sing) if W else 0)
    row.append(1-V*int(weak) if W else 0)
    row.append(V*int(sing)-(V-2*q+2) if W else 0)
   if k<d:
    loss=int(h==d-1);eligible_tri=bool(tri)
    row.extend([int(special)*(max(0,s[3]-1)+int(g==3))-int(eligible_tri)*s[3],
                int(special)*(max(0,s[2]-1)+int(g==2))-int(eligible_tri)*s[2],
                int(special)*(s[3]+int(g==3))-int(eligible_tri)*(s[3]+2*loss),
                int(special)*(s[2]+int(g==2))-int(eligible_tri)*(s[2]+2*loss)])
   if k<d:
    eligible2=center and h>=d-2 and j>=2*q+2
    row.extend([int(special)-2*int(eligible2),
                int(h==1 and not W and j==q)-int(center and h==d-1 and j>=2*q+2),
                int(sing and j==q)-min(wcap,2 if eligible2 else 1),
                int(special)*(s[3]+int(g==3))-int(eligible2)*s[3],
                int(special)*(s[2]+int(g==2))-int(eligible2)*s[2]])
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
def ucost(a):return int(a[0] or not sum(a[1:3]) or not sum(a[5:7]))
def bound(M,ps,aa,ww,th,la,D):
 assert len(th)==6 and all(type(t)==int for t in th);assert all(type(t)==int and t>=0 for t in la)
 assert len(aa)==len(ww) and all(type(w)==int and w>0 for w in ww)
 if aa:assert sum(ww)==D>0
 else:assert D==1
 u=0
 for a,w in zip(aa,ww):
  assert len(a)==9 and a[0] in (0,1) and all(type(x)==int and x>=0 for x in a)
  r=a[1:5];b=a[5:];assert all(r[i]+b[i]<=M[i] for i in range(4)) and sum(r)+a[0]>0 and sum(b)>0 and sum(a)<=11
  u+=w*ucost(a)
 mx={}
 for p,cc in ps:
  assert len(cc)==len(la);g=p[0]
  val=sum((w*value(M,p,a) for a,w in zip(aa,ww)),F(0))+sum(t*x for t,x in zip(th,cross(p)))-sum(t*x for t,x in zip(la,cc))
  mx[g]=max(mx.get(g,val),val)
 assert set(mx)=={i for i,m in enumerate(M) if m}
 return F(u+sum(M[g]*x for g,x in mx.items()),D)

def cases(d):
 c=threshold(d);V=n-d-1
 for k in range(d+1):
  for l in range(V+1):
   if (k==0 and (l==0 or d*(c-4)<2*V)):continue
   yield k,l,0
   if k==d and l>=A-d-1:yield k,l,1

def verify(path):
 doc=json.loads(gzip.decompress(base64.b64decode(Path(path).read_bytes())));d=doc['d'];c=threshold(d);assert doc['c']==c
 assert d in (7,8) and c==12 and doc['sparse'] is True
 seen=set();worst=F(0)
 for k,l,w,cert in doc['rows']:
  assert (k,l,w) in set(cases(d)) and (k,l,w) not in seen;seen.add((k,l,w))
  M=(k,d-k,l,n-d-1-l);ps=list(profiles(d,k,l,c,w))
  if cert is None:assert any(m and all(p[0]!=g for p,_ in ps) for g,m in enumerate(M));continue
  aa,ww,sth,sla,D=cert
  def expand(pairs,size):
   out=[0]*size;seen_idx=set()
   for i,x in pairs:
    assert type(i)==type(x)==int and 0<=i<size and i not in seen_idx and x!=0
    seen_idx.add(i);out[i]=x
   return out
  th=expand(sth,6);la=expand(sla,len(ps[0][1]))
  z=bound(M,ps,aa,ww,th,la,D)
  assert z<(12 if aa else 0),(d,k,l,w,z)
  if aa:worst=max(worst,z)
 assert seen==set(cases(d)) and len(seen)=={7:149,8:157}[d]
 assert worst<12
 print('PASS',d,'cases',len(seen),'of',len(set(cases(d))),'worst',worst)
if __name__=='__main__':verify(sys.argv[1])
