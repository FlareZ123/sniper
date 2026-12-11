from math import isqrt
from collections import Counter

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def kn(q,x,y):return min(((x+j-1)//j+(y+j-1)//j-1)*j for j in (1,2,q//2,q))
def poll(q,x,y,k):return max(k*max(x,y),k*min(q//2,x+y-k)-1)
def rows(q):
 for b in range(1,q//2+1):
  for c in range(2,q-2*b+2):
   for s in range(2*b+c-1,q):
    t=((4*q-17)*s)//(68*b)+1
    if t>min(c-1,q-s):continue
    ell=s-2*b-c+1
    if ell<b-1 and ell<t-1:continue
    yield b,c,s,t

def filt(q,b,c,s,t):
 u=q-s;g=c-t;L=kn(q,c,c);E=kn(q,b,c)
 if (L-1)*max(0,2*t-u)>c*(c-1):return 'R'
 for k in range(1,c+1):
  if poll(q,c,c,k)>k*u+c*g:return 'CC'
 if 2*t-u>g:
  if L+E>q:return 'support'
  for k in range(max(1,2*g),min(b,c)+1):
   if 2*poll(q,b,c,k)>k*(q-L):return 'BP'
 for l in range(g+1,c+1):
  for k in range(1,min(b,c)+1):
   if k*l<2*g*(l-g):continue
   if k*poll(q,c,c,l)+2*(l-g)*poll(q,b,c,k)>k*l*q:return 'W'
 return None
N=Counter();bad=[]
for p in range(17,120):
 if not prime(p):continue
 q=2*p
 for b,c,s,t in rows(q):
  N['rows']+=1
  r=filt(q,b,c,s,t)
  if r:N[r]+=1
  else:bad.append((q,b,c,s,t))
print(N,len(bad));print(*bad,sep='\n')
