from itertools import combinations
from math import comb
import sys

def p3(t):return 0 if t<0 else (t*t+6*t+12)//12

def gauge(n):
 lo=n+2;hi=2*n+2
 z={t:(1 if lo<sum(t)<hi else 0 if sum(t) in (lo,hi) else -1) for t in combinations(range(1,n),3)}
 fix=set()
 for a,b in combinations(range(1,n),2):
  for h,delta in [(lo,-1),(hi,1)]:
   x=h-a-b
   if (x==a and a%2==0) or (x==b and b%2==1):
    q=tuple(sorted((a,b,x+delta)));assert len(set(q))==3 and min(q)>=1 and max(q)<n
    assert z[q]==-1;fix.add(q)
 for t in fix:z[t]=0
 for a,b in combinations(range(1,n),2):
  seq=[z[tuple(sorted((a,b,x)))] for x in range(1,n) if x not in (a,b)]
  assert abs(sum((-1)**i*v for i,v in enumerate(seq)))<=1,(n,a,b,seq)
 return z,fix

def cell_type(n,t):
 o=(0,)+t;s=sum(t);G=[(a,b) for a,b in zip(o,o[1:]+(n,)) if (b-a)%2==0]
 if len(G)!=1:return 0
 a,b=G[0]
 for h in range(3):
  if a+3<=s-h*n<=b+2:return -1 if h%2==0 else 1
 return 0

def run(n):
 L=(n-3)//2;k=comb(L+2,3);z,fix=gauge(n);types={t:cell_type(n,t) for t in z};N=sum(abs(x) for x in types.values());H=sum(x==1 and sum(t)==2*n+2 for t,x in types.items());W=sum(z[t]*x for t,x in types.items());D0=p3(L-1)+p3(L-3)+p3(L-4)
 assert N==k+D0,(n,N,k,D0)
 assert H==p3(L-4),(n,H,p3(L-4))
 assert len(fix)==2*((L-1)//2)+1
 assert all(types[t]==-1 for t in fix)
 assert W==k+p3(L-1)+p3(L-3)-len(fix)
 assert all(z[t]*x>=0 for t,x in types.items())
 print(n,L,k,'support',N,'boundary loss',H,'fix',len(fix),'cochain',W,'excess',W-k,'upper',k+3*k//n,flush=True)
if __name__=='__main__':
 for n in map(int,sys.argv[1:]):run(n)
