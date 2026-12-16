"""Exact equality-only certificate; Python 3, no group enumeration."""
from math import isqrt, prod
from functools import lru_cache
from collections import Counter
N=3**9-1

def prime(n):
 return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
fields={}
for p in range(3,N+1):
 if prime(p): fields[p]=(p,1)
for p in [2]+[p for p in fields if p<=isqrt(N)]:
 q=p*p; f=2
 while q<=N:
  fields[q]=(p,f); q*=p; f+=1
fields=dict(sorted(fields.items()))
blocks=[]
for q,(p,f) in fields.items():
 c=q;j=1
 while c<=N:
  blocks.append((c,(q-1)*q**(j+j*j//4),q,j)); c*=q;j+=1
blocks.sort()
opts=[];maxg=0
for c in sorted({b[0] for b in blocks}):
 g=max(b[1] for b in blocks if b[0]==c)
 if g>maxg:opts.append((c,g));maxg=g
P=[1]*(N+1)
for x in range(3,N+1):
 P[x]=max([P[x-1]]+[g*P[x//c] for c,g in opts if c<=x])
steps=[1]+[x for x in range(3,N+1) if P[x]>P[x-1]]
ends=[x-1 for x in steps[1:]]+[N]
@lru_cache(None)
def divs(n):
 return [d for d in range(1,n+1) if n%d==0]
@lru_cache(None)
def loglo(x):return (x**1000).bit_length()-1

def local(x,target):
 out=[]
 for q,(p,f) in fields.items():
  if q>x//6:break
  j=1;c=q
  while c<=x//6:
   if target%c==0:
    for m in divs(q-1):
     if m==1 or any(pow(p,k,m)==1 for k in range(1,f)):continue
     for d in divs(m):
      for k in range(f*(j*j//4)+1):
       e=p**k;v=c*d*e
       if target%v:continue
       r=max(r for r in range(1,j+1) if k<=f*r*(j-r))
       a=((m-1)*r*loglo(c)+r*loglo(d)+loglo(e))//(m*r)
       out.append((c,m,d,e,q,j,r,a,v))
   j+=1;c*=q
 return sorted(out,reverse=True)

def fits(x,t):
 bs=[b for b in blocks if b[0]<=x and t%b[1]==0]
 out=[]
 def rec(i,budget,target,chosen):
  if target==1:out.append(chosen);return
  for k in range(i,len(bs)):
   c,g,q,j=bs[k]
   if c>budget:break
   if target%g==0:rec(k,budget//c,target//g,chosen+[(q,j)])
 rec(0,x,t,[])
 return out

def overs(x,t):
 ls=local(x,t);out=[]; stats=Counter()
 for first in ls:
  c,m,d,e,q,j,r,a,v=first
  if m!=d:continue
  cap=min(c,x//(2*c))
  rest=[o for o in ls if o[0]<=cap]
  def rec(i,remaining,chosen,weight,cond):
   if remaining==1:
    if len(chosen)<3 or weight<=x or all(o[1]==o[2] for o in chosen):return
    stats['exact_order_over']+=1
    S=prod(o[2] for o in chosen)
    if any(S%o[1] for o in chosen):stats['scalar_div']+=1;return
    if sum(o[4]==3 for o in chosen)>S-1:
     stats['q3_distinct']+=1
     print('REJECT',x,t,chosen,'S',S)
     return
    sa=sum(o[7] for o in chosen)
    if any(loglo(o[0])+sa-o[7]>loglo(x)+1 for o in chosen):stats['conditional']+=1;return
    out.append(chosen);return
   for k in range(i,len(rest)):
    o=rest[k]
    if remaining%o[8]:continue
    if cond+o[7]>loglo(x)+1:continue
    rec(k,remaining//o[8],chosen+[o],weight*o[0],cond+o[7])
  rec(0,t//v,[first],c,loglo(c))
 return out,stats

if __name__=='__main__':
 total=Counter()
 exceptions={81:[(3,4)],243:[(3,5)],567:[(7,1),(3,4)],625:[(5,4)],729:[(3,6)],2187:[(3,7)],4096:[(4,6)],6561:[(3,8)],16384:[(4,7)]}
 for a,x in zip(steps,ends):
  t=P[a];f=fits(x,t);o,st=overs(x,t);total.update(st)
  assert len(f)==1 and not o,(a,x,t,f,o)
  assert prod(q**j for q,j in f[0])==a
  assert f[0]==exceptions.get(a,[] if a==1 else [(a,1)])
  print(a,x,t,f,'over',len(o),dict(st),flush=True)
 assert len(steps)==67
 assert total==Counter(exact_order_over=3,q3_distinct=3)
 print('PASS: 67 plateaus, 67 unique full-block multisets, 3 dependent equality records all rejected')
