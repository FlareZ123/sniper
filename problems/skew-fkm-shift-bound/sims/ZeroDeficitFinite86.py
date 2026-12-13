from math import comb,prod
from collections import Counter
from time import time
import argparse

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c
def add(a,b):return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def scale(a,c):return [x*c for x in a]
def word(c,n,T):
 p=[1]
 for h in range(c,c+n):p=mul(p,[T-h,h])
 return p
def multin(N,x,y):return comb(N,x)*comb(N-x,y)
def coeffs(z,j,u,v,T):
 q=z+j;p=q+u;r=z+v;a=q+u+v;A=a-1;R=q+v;N=p+q+r;m=min(u,v);k=min(j,v)
 D0=multin(N,p,q);B1=multin(N,p+1,q-1);B2=multin(N,p,R+1);E=multin(N,p+1,R+1);C=multin(N,a+2,q-1);B3=multin(N,a+2,q)
 X=[T-1,1];Y=[T+1,-1];Z=[T+2,-2]
 P=add(scale(X,D0*T*T),scale(mul(X,Y),-B1*T))
 Cc=add(scale(mul(X,Y),-B2*T),scale(mul(Y,Y),E*T))
 D=add(scale(mul(Y,Z),-B3*T),scale(mul(mul(X,Y),Z),C))
 U=word(q,m,T);V=word(z,k,T);Vp=word(R-k,k,T);H=word(a-m,m,T)
 return add(add(mul(mul(U,V),P),mul(mul(U,Vp),Cc)),mul(mul(H,Vp),D))
def carry(c,A):
 d=len(c)-1
 levels=[[0]*(d-b+1) for b in range(d+1)]
 for b in range(d+1):levels[b][d-b]=c[b]
 for b in range(d,0,-1):
  for i,s in enumerate(levels[b]):
   x,y=divmod(s,A)
   levels[b][i]=y
   levels[b-1][i+1]+=(A-1)*x
   levels[b-1][i]+=x
 return levels[0]
def budget(z,j,u,v):
 q=z+j;p=q+u;r=z+v;a=q+u+v;R=q+v
 den=(p+1)*R*(R+1);num=q*R*(R+1)+q*r*(p+1)
 return 3*a*num<=(3*a-4)*den
def check(z,j,u,v):
 q=z+j;p=q+u;r=z+v;a=q+u+v;A=a-1;R=q+v;N=p+q+r;m=min(u,v);k=min(j,v);d=m+k+3
 if A>=40 and budget(z,j,u,v):return 'budget'
 B1=multin(N,p+1,q-1)
 mu=prod(min(h,A-h) for h in range(q,q+m));mv=prod(min(h,A-h) for h in range(z,z+k))
 if B1*mu*mv>=16*d*(A-1)*A**(m+k+4):return 'reserve'
 f=coeffs(z,j,u,v,A);assert len(f)==d+1 and min(f)>=0,(z,j,u,v,'cone',f)
 if min(f[:-1])>=d*(A-1)*A**d:return 'endpoint'
 c=coeffs(z,j,u,v,1);out=carry(c,A)
 assert min(out)>=0,(z,j,u,v,'carry',out)
 return 'carry'
def forq(q):
 cnt=Counter()
 for z in range(2,q):
  j=q-z
  for u in range(1,q+1):
   for v in range(1,q+1):cnt[check(z,j,u,v)]+=1
   for v in range(q+1,max(q*q,40)+1):
    res=check(z,j,u,v)
    if res=='budget':cnt['v-tail']+=1;break
    cnt[res]+=1
   else:raise AssertionError(('v-tail',q,z,u))
  for v in range(1,q+1):
   for u in range(q+1,max(q*q,40)+1):
    res=check(z,j,u,v)
    if res=='budget':cnt['u-tail']+=1;break
    cnt[res]+=1
   else:raise AssertionError(('u-tail',q,z,v))
  for u in range(q+1,40-q):
   for v in range(q+1,41-q-u):
    if q+u+v-1<40:cnt[check(z,j,u,v)]+=1
 return q,cnt
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--max-q',type=int,default=39);ap.add_argument('--workers',type=int,default=1);args=ap.parse_args()
 from multiprocessing import Pool
 start=time();total=Counter()
 if args.workers>1:
  with Pool(args.workers) as pool:
   for q,cnt in pool.imap_unordered(forq,range(3,args.max_q+1)):
    print(q,dict(cnt),flush=True);total.update(cnt)
 else:
  for q in range(3,args.max_q+1):
   q,cnt=forq(q);print(q,dict(cnt),flush=True);total.update(cnt)
 print('TOTAL',dict(total),'seconds',time()-start,flush=True)
