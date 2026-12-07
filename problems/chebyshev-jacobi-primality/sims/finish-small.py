import math,itertools
from pathlib import Path
bound=10**6
prime=bytearray(b'\x01')*(bound+1); prime[0]=prime[1]=0
for p in range(2,math.isqrt(bound)+1):
 if prime[p]:prime[p*p::p]=b'\x00'*(((bound-p*p)//p)+1)
def T(n,m,c):
 def mul(x,y):return ((x[0]*y[0]+c*x[1]*y[1])%m,(x[0]*y[1]+x[1]*y[0])%m)
 def doub(x):a,b=mul(x,x);return ((2*a-1)%m,2*b%m)
 def odd(x,y):a,b=mul(x,y);return ((2*a-1)%m,(2*b-1)%m)
 x,y=(1,0),(1,1)
 for bit in bin(n)[2:]:
  z=odd(x,y)
  if bit=='1':x,y=z,doub(y)
  else:x,y=doub(x),z
 return x
def inert(c,p):return p!=c and pow(c,(p-1)//2,p)==p-1
for c in [3,5,7,11,13,17,19]:
 qs=[]
 for l in Path(f'qr{c}-1e6.out').read_text().splitlines():
  q,d,a,*res=map(int,l.split());qs.append((q,d,res))
 tested=0;hits=[];triples=0;triplehits=[]
 for q,d,res in qs:
  for r in res:
   for p in range(r,bound+1,d):
    if p<3 or p==q or not prime[p] or not inert(c,p):continue
    tested+=1
    if T(q,p,c)==(1,1):hits.append((p,q))
 for (q,d,res),(r,e,res2) in itertools.combinations(qs,2):
  for a in res:
   if math.gcd(r,d)!=1:continue
   u=a*pow(r,-1,d)%d
   for p in range(u,bound+1,d):
    if p<3 or p in [q,r] or not prime[p] or not inert(c,p):continue
    if p*q%e not in res2:continue
    triples+=1
    if T(q*r,p,c)==(1,1):triplehits.append((p,q,r))
 print(c,'eligible QR',len(qs),'semiprime_candidates',tested,'semiprime_hits',hits,'twoQR_triple_candidates',triples,'twoQR_triple_hits',triplehits)
