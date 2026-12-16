"""Exact independent finite tests for layered Hall dual and capped pushes.
Python 3 standard library only. Integer weights (scale rational cases).
"""
from collections import deque
from itertools import product
from random import Random

class Flow:
 def __init__(self,n):self.g=[{} for _ in range(n)]
 def edge(self,u,v,c):
  self.g[u][v]=self.g[u].get(v,0)+c;self.g[v].setdefault(u,0)
 def value(self,s,t):
  out=0
  while True:
   p={s:None};q=deque([s])
   while q and t not in p:
    u=q.popleft()
    for v,c in self.g[u].items():
     if c and v not in p:p[v]=u;q.append(v)
   if t not in p:return out
   v=t;cap=None
   while v!=s:
    u=p[v];cap=self.g[u][v] if cap is None else min(cap,self.g[u][v]);v=u
   v=t
   while v!=s:
    u=p[v];self.g[u][v]-=cap;self.g[v][u]+=cap;v=u
   out+=cap

def layered_transport(mu,nu,r,L,K):
 n,m=len(mu),len(nu);q=L+K;X=q*n;Y=q*m;s=X+Y;t=s+1;F=Flow(t+1);inf=1+q*sum(nu)
 for j in range(q):
  for x in range(n):F.edge(s,j*n+x,mu[x] if j<L else inf)
 for k in range(-K,L):
  for y in range(m):F.edge(X+(k+K)*m+y,t,nu[y])
 for j in range(q):
  for h in range(K+1):
   k=j-h
   if not -K<=k<L:continue
   for x in range(n):
    for y in range(m):
     if r[x][y]>=h:F.edge(j*n+x,X+(k+K)*m+y,inf)
 return F.value(s,t)-L*sum(mu)

def cut(mu,nu,r,L,a):
 # bcount = number of layers -K,...,L-1 in B, computed independently
 return sum(nu[y]*max((L-a[x]+r[x][y] for x in range(len(mu)) if r[x][y]>=0),default=0)
            for y in range(len(nu)))-sum(v*(L-j) for v,j in zip(mu,a))

def brute(mu,nu,r,L):return min(cut(mu,nu,r,L,a) for a in product(range(L+1),repeat=len(mu)))

def unsorted(mu,nu,r,L,K,sets):
 # sets is a Boolean membership array on ordinary X layers; later layers are full.
 n=len(mu);m=len(nu)
 def has(x,j):return j>=L or (j>=0 and sets[x][j])
 return sum(nu[y] for k in range(-K,L) for y in range(m)
            if any(r[x][y]>=h and has(x,k+h) for x in range(n) for h in range(K+1)))-sum(mu[x]*sum(sets[x]) for x in range(n))

def path_pack(w,R,L):
 n=len(w);q=L+1;S=2*n*q;T=S+1;F=Flow(T+1);inf=1+sum(w);Y={v for u,v in R}
 def a(i,v):return 2*(i*n+v)
 for i in range(q):
  for v,c in enumerate(w):F.edge(a(i,v),a(i,v)+1,c)
 for v in Y:F.edge(S,a(0,v),inf)
 for i in range(L):
  for u,v in R:F.edge(a(i,u)+1,a(i+1,v),inf)
 for v in range(n):F.edge(a(L,v)+1,T,inf)
 return F.value(S,T)

def nested_path(w,R,H):
 n=len(w);full=(1<<n)-1;im=[0]*(1<<n);m=[0]*(1<<n);nr=[0]*n
 for u,v in R:nr[u]|=1<<v
 for s in range(1,1<<n):
  b=s&-s;i=b.bit_length()-1;im[s]=im[s-b]|nr[i];m[s]=m[s-b]+w[i]
 c=[m[im[s]] for s in range(1<<n)];out=[]
 for L in range(H):
  out.append(c[full]);nc=[]
  for s in range(1<<n):
   z=s;v=10**30
   while True:
    v=min(v,c[z]+m[im[s]&~z])
    if z==0:break
    z=(z-1)&s
   nc.append(v)
  c=nc
 return out

def capped(w,f,H):
 z=[w[i] if i in f else 0 for i in range(len(w))];out=[]
 for L in range(H):
  out.append(sum(z));p=[0]*len(w)
  for i,v in enumerate(f):p[v]+=z[i]
  z=[min(a,b) for a,b in zip(w,p)]
 return out

def check():
 rng=Random(20261208);general=sorts=paths=det=0
 for _ in range(1200):
  n=rng.randrange(1,6);m=rng.randrange(1,6);L=rng.randrange(5);K=rng.randrange(4)
  mu=[rng.randrange(6) for i in range(n)];nu=[rng.randrange(6) for i in range(m)]
  r=[[rng.randrange(-1,K+1) for y in range(m)] for x in range(n)]
  assert layered_transport(mu,nu,r,L,K)==brute(mu,nu,r,L);general+=1
  for z in range(5):
   sets=[[rng.randrange(2) for j in range(L)] for x in range(n)]
   a=[L-sum(s) for s in sets];assert cut(mu,nu,r,L,a)<=unsorted(mu,nu,r,L,K,sets);sorts+=1
 for n in range(1,8):
  for z in range(100):
   w=[rng.randrange(6) for i in range(n)];R={(i,j) for i in range(n) for j in range(n) if rng.randrange(3)==0}
   v=nested_path(w,R,5)
   for L in range(5):
    assert v[L]==path_pack(w,R,L);paths+=1
    r=[[int((i,j) in R) if i==j or (i,j) in R else -1 for j in range(n)] for i in range(n)]
    assert v[L]==layered_transport(w,w,r,L,1)
   f=[rng.randrange(n) for i in range(n)];R=set(enumerate(f));v=nested_path(w,R,5)
   assert v==capped(w,f,5);det+=5
 print('PASS general layered transport='+str(general)+' suffix compression='+str(sorts)+' relation path packing='+str(paths)+' deterministic cap='+str(det))

if __name__=='__main__':check()
