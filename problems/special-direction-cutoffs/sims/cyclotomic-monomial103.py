from math import gcd,isqrt

def phi(m):return sum(gcd(i,m)==1 for i in range(1,m+1))
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def good(g,m,e,f):
 p=g*m+1;k=g+2
 return (4*k*(p-1)*f)**f <= e**(2*f)*p**(f+2)

def cases():
 out=[];maxraw=(0,0,0)
 for m in range(7,256):
  f=phi(m);es=[(e,phi(e)) for e in range(3,m+1) if m%e==0 and phi(e)>2]
  hi=2
  while good(hi,m,m,f):hi*=2
  lo=1
  while hi-lo>1:
   x=(hi+lo)//2
   if good(x,m,m,f):lo=x
   else:hi=x
  maxraw=max(maxraw,(lo*m+1,m,lo))
  for g in range(2,lo+1):
   p=g*m+1
   if g>=14 and p>2*g*g:continue
   if 7<=g<14 and p>4*(g-1)**2:continue
   if 3<=g<7 and p>49*(g-1)**2:continue
   if g==2 and p>79:continue
   if not prime(p) or any(not good(g,m,e,f) for e,f in es):continue
   out.append((p,g,m))
 assert maxraw==(76441,210,364)
 assert len(out)==746 and max(out)==(11617,968,12) and max(m for p,g,m in out)==202
 print('raw bound',maxraw,'norm candidates',len(out),'max',max(out),'max m',max(m for p,g,m in out),flush=True)
 return out

def profile_options(p,g,m):
 H=sorted({pow(x,g,p) for x in range(1,p)});assert len(H)==m
 used=set();best=None;tests=0
 for a in range(1,p):
  if a in used:continue
  cos=sorted(a*x%p for x in H);used.update(cos)
  starts=[0]+[p-z for z in cos[::-1]]+[p]
  for c,cnext in zip(starts,starts[1:]):
   z=[(x+c)%p for x in cos];S=c+g*sum(z);Q=c*c+g*sum(x*x for x in z)
   assert S%p==Q%p==0
   n=S//p;v=Q//p-n*n;end=n+cnext-c-1
   assert 0<=n<=end<=p-1
   nn=min(max(p//2,n),end)
   tests+=1
   gap=(g+2)*v-nn*(p-nn)
   if best is None or gap<best[0]:best=(gap,a,c+nn-n,nn,v)
 assert len(used)==p-1 and tests==g*(m+1)
 return best,tests
if __name__=='__main__':
 R=cases();surv=[];T=0
 for i,(p,g,m) in enumerate(sorted(R)):
  b,t=profile_options(p,g,m);T+=t
  if b[0]<=0:
   surv.append((p,g,m,b));print('LOW',surv[-1],flush=True)
  if i%100==99:print('progress',i+1,flush=True)
 print('intervals',T,'survivors',len(surv),surv,flush=True)
 assert len(R)==746 and T==2361674
 expected=[(17,2,8,4),(19,2,9,4),(23,2,11,4),(29,2,14,4),(31,2,15,4),(31,3,10,5),(37,2,18,4),(41,4,10,6),(41,5,8,7),(43,3,14,5)]
 result=[]
 for p,g,m,_ in surv:
  H={pow(x,g,p) for x in range(1,p)};used=set();maxk=0
  for a in range(1,p):
   if a in used:continue
   cos={a*x%p for x in H};used.update(cos)
   for c in range(p):
    z=[(x+c)%p for x in cos];S=c+g*sum(z);Q=c*c+g*sum(x*x for x in z)
    assert S%p==Q%p==0
    n=S//p;v=Q//p-n*n;assert v>0
    maxk=max(maxk,n*(p-n)//v)
  result.append((p,g,m,maxk))
 assert result==expected
 print('all exceptional triples and maximum k:',result)
