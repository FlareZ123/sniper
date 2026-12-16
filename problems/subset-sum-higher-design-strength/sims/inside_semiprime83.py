from math import comb,isqrt
from time import perf_counter

def prime(n):
 return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def row(n):
 r=[1]
 for i in range(1,n+1): r.append(r[-1]*(n-i+1)//i)
 return r

def coeff(r,i): return r[i] if 0<=i<len(r) else 0

def scalars(p,q,k,ro,re):
 j=k//2;s=(k-1)//p;d=k-p*s;t=(j-1)//p;w=j-p*t
 a=d*(d+1)//2-(d==p);b=(p-d-1)*(p-d-2)//2 if d<=p-2 else 0;c=p*(p-1)-a-b
 o=(-1 if s%2 else 1)*(a*coeff(ro,s)-c*coeff(ro,s-1)+b*coeff(ro,s-2))
 ae=min(w,p-1);e=(-1 if t%2 else 1)*(ae*coeff(re,t)-(p-1-ae)*coeff(re,t-1))
 N=k//p;lo=k*(k+1)//2-N*(k+1)+p*N*(N+1)//2;le=j-j//p
 return o,e,lo,le

def raw_dist(p,q,k,v):
 n=2*q;diff=[0]*(n+1);base=0
 for r in range(1,k+1):
  if r%p==0:continue
  f,L=divmod(k-r+1,n);base+=f
  if not L:continue
  st=r*v%n;end=st+L
  diff[st]+=1
  if end<=n:diff[end]-=1
  else:diff[n]-=1;diff[0]+=1;diff[end-n]-=1
 out=[]
 for x in range(n):base+=diff[x];out.append(base)
 return out

def run(P):
 total=[0]*5;survivors=[];start=perf_counter()
 for p in P:
  counts=[0]*5
  for q in range(5,26*p):
   if q==p or not prime(q):continue
   counts[0]+=1;ro=row(2*q-3);re=row(q-2)
   for k in range(4,p*q-1,2):
    if k<p:continue
    counts[1]+=1
    o,e,lo,le=scalars(p,q,k,ro,re)
    poss={}
    for delta in [0,1]:
     sign=1-2*delta
     z=lo+sign*le-o-sign*e
     if z<0 or abs(o+sign*e)>=2*q*k+k//2 or z%(2*q):continue
     B=z//(2*q);poss[delta]=B;counts[2]+=1
    if not poss:continue
    cand=[x for x in range(2*q) if x%2 in poss]
    for v in dict.fromkeys([q,q+1,2,3,4,2*q-1,*range(2,2*q)]):
     if not cand:break
     dist=raw_dist(p,q,k,v)
     cand=[x for x in cand if dist[x]==poss[x%2]]
    if cand:
     survivors.append((p,q,k,cand));counts[3]+=len(cand)
    counts[4]+=1
  total=[a+b for a,b in zip(total,counts)]
  print('p',p,'counts',counts,'elapsed',round(perf_counter()-start,2),flush=True)
 print('total',total,'survivors',survivors,flush=True)

def check_literal(p,q):
 n=2*p*q;U=[y for y in range(n) if y not in (0,p)];M=(p*q-1)
 D=[[0]*n for _ in range(M+1)];D[0][0]=1
 for idx,y in enumerate(U):
  for k in range(min(idx+1,M),0,-1):
   for x in range(n):D[k][x]+=D[k-1][(x-y)%n]
 forced={}
 for y in U:
  E=[D[0][:]]
  for k in range(1,M):E.append([D[k][x]-E[-1][(x-y)%n] for x in range(n)])
  forced[y]=E
 ro=row(2*q-3);re=row(q-2);tested=0
 for k in range(4,M,2):
  o,e,lo,le=scalars(p,q,k,ro,re)
  for v in range(2,2*q):
   y0=p*v;y1=(y0+2*q*pow(2*q,-1,p))%n
   B=raw_dist(p,q,k,v)
   for X in range(2*q):
    x=p*X;sign=1-2*(X%2)
    diff=-n*(forced[y0][k-1][(x-y0)%n]-forced[y1][k-1][(x-y1)%n])
    expect=n*B[X]+p*(o-lo)+sign*p*(e-le)
    assert diff==expect,(p,q,k,v,X,diff,expect)
    if v==2:assert abs(lo+sign*le-2*q*B[X])*2<5*q*q
    tested+=1
 return tested

if __name__=='__main__':
 run([3,5,7,11,13,17,19,23,29,31])
 print('literal cross-fiber checks',sum(check_literal(p,q) for p,q in [(3,5),(3,7),(5,7),(7,5)]))
