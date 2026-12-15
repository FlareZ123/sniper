#!/usr/bin/env python3
"""Mass p+1, constant nonzero two-value marked fibers, nonaligned shapes.
Exact integer/rational certificates; modular rank is only a pivot guide.
No finite-prime extrapolation: all bad specialization primes are enumerated.
"""
from itertools import product,combinations
from functools import lru_cache
from fractions import Fraction as F
from math import comb,gcd,lcm,prod
import argparse,json,time
import numpy as np
SHAPES=((4,5,6,8),(4,5,8,10),(4,5,8,12),(4,5,8,14))
def hit(w,g):return (w&g).bit_count()%2
@lru_cache(None)
def K(n,j,k):return sum((-1)**h*comb(k,h)*comb(n-k,j-h) for h in range(max(0,j+k-n),min(k,j)+1))
def prime_factors(n):
 n=abs(int(n));a=set();d=2
 while d*d<=n:
  if n%d==0:
   a.add(d)
   while n%d==0:n//=d
  d+=1 if d==2 else 2
 if n>1:a.add(n)
 return a
@lru_cache(None)
def grids(E,B,g,c,s,r,h=-1,t=0):
 # c minority pair blocks; g has 2s+1 equal actual singleton positions.
 remaining=c-int(h>=0)
 other=next((i for i in range(4) if B>>i&1 and i!=g),-1)
 types=((0,) if remaining else ())+E
 sizes=((remaining,) if remaining else ())+tuple(1+2*s*(i==g)+2*t*(i==other)+2*(i==h) for i in range(4))
 rows=tuple(x for x in product(*(range(n+1) for n in sizes)) if x<=tuple(n-v for n,v in zip(sizes,x)))
 assert rows[0]==(0,)*len(sizes)
 U=tuple(x for x in range(4,16) if x not in E)
 opts=[];seen=set();degree=5-r;par=(1+r)%2
 for Q in combinations(U,r):
  G=[sum(hit(w,u)*(1-2*(u in Q)) for u in U) for w in range(16)]
  if min(G)<0:continue
  degs=[]
  for j in product(*(range(n+1) for n in sizes)):
   if sum(j)%2!=par:continue
   if any(G[w]+sum(n-v if hit(w,t) else v for n,v,t in zip(sizes,j,types))<=degree for w in range(16)):
    degs.append(j)
  key=tuple(degs)
  if key in seen:continue
  seen.add(key)
  mat=np.array([[prod(K(n,j,k) for n,j,k in zip(sizes,js,x)) for js in key] for x in rows],dtype=np.int64)
  opts.append((len(key),Q,mat))
 return sizes,rows,tuple(sorted(opts,key=lambda x:(x[0],x[1])))

def moddual(mat,inds,p,weights=True):
 # Forward row elimination, exact arithmetic modulo p (p small enough for int64).
 assert 2<=p<2**31
 A=np.asarray(mat[inds],dtype=np.int64)%p;n,d=A.shape
 rhs=np.zeros(n,dtype=np.int64);rhs[0]=1
 W=np.eye(n,dtype=np.int64) if weights else None
 used=0
 for j in range(d):
  ii=np.flatnonzero(A[used:,j])
  if not len(ii):continue
  i=used+int(ii[0]);A[[used,i]]=A[[i,used]];rhs[[used,i]]=rhs[[i,used]]
  if weights:W[[used,i]]=W[[i,used]]
  inv=pow(int(A[used,j]),-1,p);A[used]=A[used]*inv%p;rhs[used]=rhs[used]*inv%p
  if weights:W[used]=W[used]*inv%p
  if used+1<n:
   a=A[used+1:,j].copy()
   A[used+1:]=(A[used+1:]-a[:,None]*A[used])%p
   rhs[used+1:]=(rhs[used+1:]-a*rhs[used])%p
   if weights:W[used+1:]=(W[used+1:]-a[:,None]*W[used])%p
  used+=1
  if used==n:break
 for i in range(used,n):
  if rhs[i]:
   assert not A[i].any()
   if not weights:return True
   w={int(inds[j]):int(x) for j,x in enumerate(W[i]) if x}
   assert w.get(0) and all(sum(v*int(mat[i,j]) for i,v in w.items())%p==0 for j in range(d))
   return w
 return None

def exactdual(mat,inds):
 d=mat.shape[1];piv={}
 for i in inds:
  row=[F(int(x)) for x in mat[i]];v={i:F(1)}
  for j in range(d):
   a=row[j]
   if not a:continue
   if j not in piv:
    piv[j]=([x/a for x in row],{k:x/a for k,x in v.items()});break
   b,u=piv[j];row=[x-a*y for x,y in zip(row,b)]
   for k,x in u.items():
    z=v.get(k,F(0))-a*x
    if z:v[k]=z
    elif k in v:del v[k]
  else:
   if v.get(0):
    den=lcm(*(x.denominator for x in v.values()));z={i:int(x*den) for i,x in v.items()}
    common=gcd(*(abs(x) for x in z.values()));z={i:x//common for i,x in z.items()}
    assert z[0] and all(sum(v*int(mat[i,j]) for i,v in z.items())==0 for j in range(d))
    return z
 return None

def known(rows,vals,C,p=0):
 # vals are doubled scalars, total 2C. Pool counts exist unless
 # doubled leftover sum is 2,...,2(C-1).
 bad={2*h for h in range(1,C)}
 if p:bad={h%p for h in bad}
 out=[]
 for i,x in enumerate(rows):
  L=sum(a*b for a,b in zip(x,vals))
  if p:L%=p
  if L not in bad:out.append(i)
 assert out[0]==0
 return out

def case(E,B,g,c,p=0,h=-1):
 R=B.bit_count();num=2*c-R-2;den=2*c+4-R
 if p:
  if den%p==0:
   assert num%p!=0;return ('void',None)
  q=num*pow(den,-1,p)%p
 else:q=F(num,den)
 if q in (0,1):return ('void',None)
 # g has the largest mass among majority types. p>=11.
 # At least ceil((p+1-c)/R) ordinary pure pairs available at g.
 maxs=min(4,(12-c+R-1)//R)
 choices=[(s,0) for s in range(max(0,2-c),maxs+1)]
 if h>=0:
  assert c==1 and R==2 and not(B>>h&1)
  # The other majority type has at least two pairs: their total is p,
  # and the individual mass cap is p-2 (A57 Theorem 1).
  choices += [(s,t) for t in (1,2) for s in range(max(0,2-c-t),maxs+1)]
 for r in (2,1,0):
  for s,t in choices:
   C=c+s+t-1
   if not 1<=C<=7 or 11-C<5-r:continue
   sizes,rows,opts=grids(E,B,g,c,s,r,h,t)
   vals=((2*q,) if c-int(h>=0) else ())+tuple(1 if B>>i&1 else q for i in range(4))
   assert (sum(a*b for a,b in zip(sizes,vals))-2*C)%(p or 1)==0 if p else sum(a*b for a,b in zip(sizes,vals))==2*C
   inds=known(rows,vals,C,p)
   for _,Q,mat in opts:
    if p:
     w=moddual(mat,inds,p)
    else:
     w=None
     for guide in (65537,65521):
      v=moddual(mat,inds,guide)
      if v:
       w=exactdual(mat,sorted(v));
       if w:break
    if w:
     if p:return ('pass',{'r':r,'s':s,'t':t,'h':h,'Q':Q,'w':w})
     bad=prime_factors(den)|prime_factors(w[0]);
     for i in w:
      L=sum(a*b for a,b in zip(rows[i],vals))
      for miss in range(1,C):
       delta=F(L-2*miss);assert delta
       bad|=prime_factors(delta.numerator)|prime_factors(delta.denominator)
     return ('pass',{'r':r,'s':s,'t':t,'h':h,'Q':Q,'w':w,'bad':sorted(bad)})
 if h<0 and c==1 and R==2:
  branches=[]
  for minor in range(4):
   if B>>minor&1:continue
   st,ce=case(E,B,g,c,p,minor)
   if st!='pass':return ('fail',None)
   branches.append(ce)
  result={'branches':branches}
  if not p:result['bad']=sorted(set(x for ce in branches for x in ce['bad']))
  return ('pass',result)
 return ('fail',None)

def perms(E):
 out=set()
 # All 576 family-B binary linear automorphisms, using independent
 # low and high images as in A33's literal interface replay.
 for a,b in product(range(1,4),repeat=2):
  if a==b:continue
  for c,d in product(range(4,16),repeat=2):
   if c//4==d//4:continue
   im=[]
   for g in E:
    x=0
    for k,t in enumerate((a,b,c,d)):
     if g>>k&1:x^=t
    im.append(x)
   if set(im)==set(E):out.add(tuple(E.index(x) for x in im))
 return sorted(out)

def patterns(E):
 ps=perms(E);out=[]
 for B in range(1,15):
  for g in range(4):
   if not B>>g&1:continue
   if (B,g)!=min((sum(1<<p[i] for i in range(4) if B>>i&1),p[g]) for p in ps):continue
   for c in range(5):out.append((B,g,c))
 return out

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--shape',type=int,required=True);ap.add_argument('--index',type=int);ap.add_argument('--p',type=int,default=0);ap.add_argument('--output');args=ap.parse_args()
 E=SHAPES[args.shape];P=patterns(E);passed=void=0;fail=[];certs=[];badall=set();start=time.time()
 for idx,(B,g,c) in enumerate(P):
  if args.index is not None and idx!=args.index:continue
  state,cert=case(E,B,g,c,args.p)
  if state=='void':void+=1;continue
  if state=='fail':fail.append((idx,B,g,c,args.p));print('FAIL',fail[-1],flush=True);continue
  if not args.p:
   for p in cert['bad']:
    if p<11:continue
    badall.add(p);st,ce=case(E,B,g,c,p)
    if st=='fail':fail.append((idx,B,g,c,p));print('FAIL',fail[-1],flush=True)
    certs.append({'idx':idx,'p':p,'state':st,'cert':ce})
  passed+=1;certs.append({'idx':idx,'p':args.p,'state':state,'cert':cert})
  if passed%10==0:print('progress',idx+1,len(P),'passed',passed,'void',void,'fail',len(fail),'seconds',round(time.time()-start,1),flush=True)
 print('SHAPE',args.shape,'patterns',len(P),'passed',passed,'void',void,'fail',fail,'badprimes',sorted(badall),'seconds',round(time.time()-start,1),flush=True)
 if args.output:json.dump({'shape':args.shape,'patterns':P,'certificates':certs,'fail':fail},open(args.output,'w'),sort_keys=True)
 if fail:raise SystemExit(1)
if __name__=='__main__':main()
