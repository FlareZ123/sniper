"""Exact local terminal enumeration. Each exclusion is a necessary integer inequality."""
from functools import lru_cache
from collections import Counter
from math import gcd,isqrt
import sys

def solve(q,b,c,s,t,verbose=False):
 u=q-s;a=b+c;g=c-t;h=s-a-t
 ds=[j for j in range(1,q+1) if q%j==0]; cap=q if q%2 else q//2
 mu=max(j for j in ds if j<cap); err=mu*mu//4
 def cd(x,j):return (x+j-1)//j
 @lru_cache(None)
 def kn(x,y,avoid=False):
  if min(x,y)<=0:return max(x,y)
  return min(max(x,y,(cd(x,j)+cd(y,j)-1)*j) for j in ds if not avoid or j<cap and j*2!=q)
 @lru_cache(None)
 def grow(M,i,avoid=False):
  return min(max(M,(i*(cd(M,j)-1)+1)*j) for j in ds if not avoid or j<cap and j*2!=q)
 @lru_cache(None)
 def trunc(x,y,k):return max(k*max(x,y),k*min(cap,x+y-k)-err,k*min(cap,x+y-max((4*k+2)//3,mu)))
 @lru_cache(None)
 def avoid_ok(M,rad,n,loss):
  # D_X(rad) contains 0 and size >= M, r_X(v) <= loss on mixed supports.
  if n<=loss:return True
  for i in range(1,1+(n-loss-1)//rad if rad else q):
   V=grow(M,i,True)
   if V+kn(b,c)>q:return False
   for k in range(max(1,2*g),min(b,c)+1):
    if 2*trunc(b,c,k)>k*(q-V):return False
   if V==q:return False
  return True
 @lru_cache(None)
 def tail_ok(M,rad,n):
  if M<=1:return True
  if rad==0:
   # D_X(0) is exact stabilizer; no need to assume trivial.
   # capped Dyson applies for all k and lower sum M*k.
   return all(M*k<=k*k+err for k in range(1,min(n,cap-n)+1))
  # exact repeated sumset lower, D_X(i rad) contains iD_X(rad)
  lower=0
  for k in range(1,min(n,cap-n)+1):
   j=k-1
   lower+=grow(M,j//rad,False) if j>=rad else 1
   if lower>k*k+err:return False
  return True
 @lru_cache(None)
 def recttail(M,rad,n,loss):
  if rad<0:return False
  return avoid_ok(M,rad,n,loss) and tail_ok(M,rad,n)
 # Global mixed C-difference capacity. If r_C(d)>0, p<=pc. Use exact r_C lower.
 K=u+c-3*t;pc=0
 if K>=0:
  J=min(g,K)
  pc=min(b,c)
  if a<=cap:
   for k in range(J+1,t+1):
    pc=min(pc,k+(k*K+err)//(k-J),k+max(0,k*(max((4*k+2)//3,mu)+K-k)//(k-J)))
 # Stronger global support lower from graph-specific cores can be imported if needed.
 N=Counter();out=[]
 for w in range(min(h,b-2)+1):
  for l in range(1,min(h+1,b-w-1)+1):
   p=b-w-l
   if p>c:continue
   full=p>g and p>pc
   if full and w>h-g:continue
   M=kn(p,l)
   for y in range(c if full else t,min(c,t+h-w)+1):
    if y>h+g:
     if not recttail(M,h-w,y,g):N['PL']+=1;continue
    # L-L near-period radius in complement U
    if not tail_ok(kn(l,l),s-a-y-w,u):N['LL']+=1;continue
    # exact z bound (largest z is most permissive in rectangle/terminal checks)
    Z=min(u,s-a-l+1)
    if Z<t:continue
    if y<c and p>g:Z=min(Z,u-max(0,2*t-c))
    if Z<t:continue
    j=y-t
    # For any row from C, P+d subset C gives >=p-g good neighbors, each in Z+d.
    if Z<max(t,p-g):continue
    if any(trunc(y,p,k)>k*Z+p*j for k in range(1,min(y,p)+1)):N['trunc']+=1;continue
    # stronger C+C good-mass packing: residual good pairs in C\(P+d)
    if any(trunc(c,c,k)>k*Z+min((c-p)**2,min(k,c-p)*(u-Z))+c*g for k in range(1,c+1)):N['CCZ']+=1;continue
    RP=2*(p-g)-Z;RY=2*t-Z;HP=p-RP;HY=y-RY
    MY=kn(y,y);MP=kn(p,p)
    # all nonzero directions in C-C avoid mixed if 2t-u>g
    globalavoid=2*t-u>g
    if globalavoid:MY=kn(y,y,True);MP=kn(p,p,True)
    common=RP>0 and (RY>0 or y==c)
    if common:
     MY=MP=max(MY,MP)
     if RP>g or RY>g:MY=MP=max(MY,kn(y,y,True),kn(p,p,True))
     if (2*RP>p or 2*RY>y) and (RP>g or RY>g):
      if max(p,y)>mu:N['subgroup']+=1;continue
    if RP>0 and (MY-1)*RP>p*(p-1):N['energyP']+=1;continue
    if RY>0 and (MP-1)*RY>y*(y-1):N['energyY']+=1;continue
    if not recttail(MY,HP,p,min(g,h+1)):N['row']+=1;continue
    if not recttail(MP,HY,y,g):N['col']+=1;continue
    out.append((w,p,l,y,Z))
 if verbose:print('row',q,b,c,s,t,'g,h',g,h,'pc',pc,'surv',len(out),'N',N,'out',out[:100],flush=True)
 return out

if __name__=='__main__':
 for line in sys.stdin:
  q,b,c,s,t=map(int,line.split())
  solve(q,b,c,s,t,True)
