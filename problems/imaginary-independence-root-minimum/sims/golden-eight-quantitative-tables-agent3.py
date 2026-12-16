from fractions import Fraction
from math import comb,isqrt,factorial
from pathlib import Path
import subprocess,sys
S=10**80
I=lambda n:(n*S,n*S)
def add(x,y):return x[0]+y[0],x[1]+y[1]
def neg(x):return -x[1],-x[0]
def sub(x,y):return add(x,neg(y))
def mul(x,y):
 p=[a*b for a in x for b in y];return min(p)//S,-((-max(p))//S)
def div(x,y):
 assert y[0]>0;p=[(a*S,b) for a in x for b in y];return min(a//b for a,b in p),max(-((-a)//b) for a,b in p)
def sqrt(x):return isqrt(x[0]*S),isqrt(x[1]*S)+1
def times(n,x):return (n*x[0],n*x[1]) if n>=0 else (n*x[1],n*x[0])
def cmul(x,y):return sub(mul(x[0],y[0]),mul(x[1],y[1])),add(mul(x[0],y[1]),mul(x[1],y[0]))
def powi(x,n):
 r=I(1)
 for _ in range(n):r=mul(r,x)
 return r
zs=[];tr=[]
for sign in [-1,1]:
 u=div(add(I(3),times(sign,sqrt(I(5)))),I(2));den=add(I(1),u);t=sqrt(u);rho=sqrt(div(I(1),den));assert 10*rho[1]<9*S
 zs.append((div(I(1),den),div(neg(t),den)));tr.append((t,rho))
W=[(0,0,1,0),(1,0,2,0),(1,0,2,1),(1,0,3,0),(2,0,5,1),(4,0,8,3),(9,1,20,7),(45,-7,50,26),(3,-3,3,-1),(18,-17,20,-8),(4,-2,8,-3),(9219,-6361,10000,-229),(2,-2,1,0),(1,0,3,-1),(2,-1,1,0),(2,0,1,1),(4,-1,16,-6),(11,-3,32,-12),(21,-6,50,-16),(4,-4,2,-1),(8,-3,3,1),(30,-32,27,-12),(3,-1,1,1),(3,-1,3,1),(1,0,4,0),(523,-110,2000,-807),(3,0,1,1),(32,-12,28,9),(2,0,8,1),(9,1,32,-11),(18,-6,32,-3),(4,-5,2,-1),(10,-6,4,-1),(200,-142,92,-31),(8,-2,32,3),(5,0,16,-6),(5,-1,16,-7),(142,21,500,-166),(3,-2,8,-5),(769,-1000,406,-236),(12,-6,32,-19),(18,-10,50,-30),(73,-40,200,-120),(65,-15,200,-92),(15,-20,12,-10),(25,-32,20,-15),(26,-3,100,11),(6,-1,10,2),(8,-2,3,2),(323,-75,1000,-461)]
def norm(w):return sum(map(abs,w))
def costs(k,R,w):
 a=[[0]*(R+1) for _ in range(k+1)]
 for j,z in enumerate(zs):
  z1=(sub(I(1),z[0]),neg(z[1]));p=(I(1),I(0))
  for s in range(1,k+1):
   p=cmul(p,z1);v=p
   for d in range(s,R+1):
    a[s][d]+=add(times(w[2*j],v[0]),times(w[2*j+1],v[1]))[0];v=cmul(v,z)
 return a
def stop_minima(k,cap,w,R=None):
 inf=R is not None
 if not inf:R=k*cap
 a=costs(k,R,w);N=R+inf;ans=[]
 for l in range(1,k+1):
  nxt=[0]*(N+1)
  for s in range(l,0,-1):
   here=[None]*(N+1)
   if inf:here[N]=nxt[N]
   for d in range(R if inf else s*cap,s-1,-1):
    v=None if nxt[d] is None else comb(k,s)*a[s][d]+nxt[d];other=here[d+1] if d<N else None
    here[d]=other if v is None else v if other is None else min(v,other)
   for d in range(s):here[d]=here[s]
   nxt=here
  ans.append(Fraction((w[0]+w[2])*S+nxt[1],S))
 return ans
def tail(k,R,w):return (2**k-1)*norm(w)*Fraction(9,10)**(R+1-k)
def contribution(k,D,w=None):
 terms=[mul(mul(powi(rho,D),t),powi(add(I(1),t),k-1))[1] for t,rho in tr]
 return Fraction(max(terms),S) if w is None else Fraction(sum((abs(w[2*j])+abs(w[2*j+1]))*terms[j] for j in range(2)),S)
def cliquevec(k,m):
 adj=[0]*k;p=0
 for j in range(1,k):
  for i in range(j):
   if m>>p&1:adj[i]|=1<<j;adj[j]|=1<<i
   p+=1
 good=[True]+[False]*((1<<k)-1);v=[0]*(k+1)
 for s in range(1,1<<k):
  u=(s&-s).bit_length()-1;t=s&(s-1)
  if good[t] and adj[u]&t==t:good[s]=True;v[s.bit_count()]+=1
 return tuple(v[1:])
def mix(k,v,mins):
 p=[Fraction(v[s-1],comb(k,s)) for s in range(1,k+1)]+[Fraction(0)]
 assert p[0]==1 and all(p[i]>=p[i+1] for i in range(k))
 return sum((p[i]-p[i+1])*mins[i] for i in range(k))
def shapes(k,cap,delta,ws,root=Path(__file__).parent,R=None):
 masks=list(map(int,(root/f'masks{k}').read_text().split()));v={m:cliquevec(k,m) for m in masks};vv=set(v.values());res=vv.copy()
 for w in ws:
  mins=stop_minima(k,cap,w,R);err=0 if R is None else tail(k,R,w)
  res={t for t in res if mix(k,t,mins)-err<=delta*norm(w)}
 print('shape',k,cap,'vectors',len(vv),'remaining',len(res),'types',sum(t in res for t in v.values()),flush=True)
 bad=[m for m,t in v.items() if t in res];(root/f'bad{k}').write_text('\n'.join(map(str,bad))+'\n');return bad
def weights(k,cap,root=Path(__file__).parent,ws=W):
 assert factorial(k)*2**k*(1+max(map(norm,ws)))*10**6<2**63
 with (root/f'weights{k}').open('w') as f:
  print(len(ws),file=f)
  for w in ws:
   print((w[0]+w[2])*10**6,norm(w),file=f);a=costs(k,k*cap,w)
   for s in range(1,k+1):print(*(a[s][d]*10**6//S for d in range(s,s*cap+1)),file=f)
def seven(delta):
 w=(2,0,5,1);low=min(stop_minima(6,None,w,200))-tail(6,200,w);gap=low-contribution(7,16,w)
 print('seven large gap',float(gap/norm(w)),flush=True);assert gap>delta*norm(w)
 shapes(7,15,delta,W[:7]);weights(7,15)
 print('eight cap',next(d-1 for d in range(1,101) if contribution(8,d)<delta),flush=True)
if __name__=='__main__':
 if sys.argv[1]=='7':seven(Fraction(int(sys.argv[2]),10**6))
 else:
  cap=int(sys.argv[2]);shapes(8,cap,Fraction(0),W);weights(8,cap)
