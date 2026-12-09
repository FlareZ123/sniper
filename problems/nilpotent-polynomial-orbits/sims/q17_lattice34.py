#!/usr/bin/env python3
"""Exact split repunit polynomial certificates, t=17 (A34)."""
from sympy.polys.rings import ring
from sympy import QQ, integer_nthroot
from fractions import Fraction as F
from math import gcd,lcm
from functools import lru_cache
import sys,time,json
if hasattr(sys,'set_int_max_str_digits'): sys.set_int_max_str_digits(0)
R,A=ring('A',QQ)
TQ=17
q=A-1; M=sum(A**i for i in range(17)); N=sum(A**i for i in range(16))
def inv(p,q):
 u,v,g=p.gcdex(q);assert g==1;return u.rem(q)
f1=(inv(A*q,M),R.one);f3=(-inv(A,N),R.one)
def wd(row,g):return max((F(v.degree())+i*g,i) for i,v in enumerate(row) if v)
def prim(row):
 d=gcd(*(int(c) for p in row for c in p.values()));e=min(i[0] for p in row for i in p.keys())
 return [p.exquo(A**e)/d for p in row]

def mod_witness(rows):
 if not rows:return None
 cs=[[int(p.get((0,),0)) for p in prim(row)] for row in rows];rs=[0]
 for i in range(1,21):
  m=3**i
  rs=[r+z*(m//3) for r in rs for z in range(3) if (i!=1 or z!=0) and all(sum(v*pow(r+z*(m//3),j,m) for j,v in enumerate(p))%m==0 for p in cs)]
  if not rs:return i
  if len(rs)>3000:return None
 return None

def tconst(beta,gamma,h,m,u,v):
 low=F(9,10) if beta==F(1,2) else F(1);up=F(11,10) if gamma==F(11,3) else F(1)
 T=h+(2+beta)*m+beta*u+(1+beta)*v
 C=F(100,99)**(h+m+v)*16**max(h,u,v)*low**(-m-u-v)
 return T,C,up

def options(beta,gamma,d):
 hs=sorted([(F(h)-F(h*(h+1),d),h) for h in range(d//2+1)],reverse=True)
 ms=sorted([((2+beta)*m-F(16*m*(m+1),2*d),m) for m in range(d+1)],reverse=True)
 us=sorted([(beta*u+(1+beta)*v-F(15*(u*(u+1)+v*(v+1)),2*d),u,v) for u in range(d+1) for v in range(d+1-u)],reverse=True)
 out=[]
 for ch,h in hs[:2]:
  for cm,m in ms[:2]:
   for cu,u,v in us[:3]:
    score=ch+cm+cu-gamma*F(d-1,2)
    out.append((score,(d,h,m,u,v)))
 return sorted(out,reverse=True)


from sympy.polys.rings import ring
from sympy import ZZ
from math import comb,gcd,lcm
from fractions import Fraction as F
from functools import lru_cache
Z,AZ=ring('A',ZZ)
QZ=AZ-1;MZ=sum(AZ**i for i in range(17));NZ=sum(AZ**i for i in range(16))
def zz(p):
 assert all(c.denominator==1 for c in p.values());return Z.from_dict({i:int(c) for i,c in p.items()})
U=zz(-17*f1[0]);V=zz(-f3[0]);assert (AZ*QZ*U+17).rem(MZ)==0 and (AZ*V-1).rem(NZ)==0
@lru_cache(None)
def pw(B,e):return B**e
@lru_cache(None)
def rootpowers(B,e,U,d):
 mod=B**e;r=[Z.one];u=U.rem(mod)
 for i in range(1,d):r.append((r[-1]*u).rem(mod))
 return mod,r

def shifted_member(row,B,root,e,D=1):
 d=len(row)
 for j in range(e):
  if j>=d:break
  mod,ps=rootpowers(B,e-j,root,d-j);r=Z.zero
  for i in range(j,d):
   if row[i]:r+=(row[i].rem(mod)*ps[i-j]*(comb(i,j)*D**(d-1-i))).rem(mod)
  if r.rem(mod):return False
 return True

def member(row,plan):
 _,h,m,u,v=plan;row=[zz(p) for p in row]
 # f0=K^2-K-16: exact monic expansion through power h-1.
 r=list(row)
 for j in range(h):
  while r and not r[-1]:r.pop()
  if not r:break
  n=len(r)-1;z=[Z.zero]*max(0,n-1)
  for i in range(n,1,-1):
   c=r[i];z[i-2]=c
   if c:r[i-2]+=16*c;r[i-1]+=c
  if any(p.rem(QZ**(h-j)) for p in r[:2]):return False
  r=z
 # f2=K
 for j in range(min(u,len(row))):
  if row[j].rem(NZ**(u-j)):return False
 # f1=K-U/17 and f3=K-V
 return shifted_member(row,MZ,U,m,17) and shifted_member(row,NZ,V,v)

def primitive(row):
 g=gcd(*(int(c) for p in row for c in p.values()));assert g
 return [p/g for p in row]

def strip_A(row):
 # A is coprime to q, B, k and C at every proposed solution.
 e=min(i[0] for p in row for i in p.keys());return [p.exquo(A**e) for p in row]

def bound(row,T,C,up,gamma,S):
 gap=T-wd(row,gamma)[0]
 if gap<=0:return False
 L=C*sum(abs(int(c))*up**j for j,p in enumerate(row) for c in p.values())
 return 3**(S*gap.numerator)*L.denominator**gap.denominator > L.numerator**gap.denominator

def find_bound(row,T,C,up,gamma):
 gap=T-wd(row,gamma)[0]
 if gap<=0:return None
 L=C*sum(abs(int(c))*up**j for j,p in enumerate(row) for c in p.values())
 # Exact ceiling search; cap merely rejects unusable candidates.
 def good(S):return 3**(S*gap.numerator)*L.denominator**gap.denominator>L.numerator**gap.denominator
 lo=5;hi=5
 while not good(hi):
  hi*=2
  if hi>20000:return None
 while lo<hi:
  mid=(lo+hi)//2
  if good(mid):hi=mid
  else:lo=mid+1
 return lo

def parse(line,d):
 vs=list(map(int,line.split()));w,pos=vs[:2];shape=[];xs=[];i=2
 for j in range(d):
  n=vs[i];i+=1;shape.append(n);xs.extend(vs[i:i+n]);i+=n
 assert i==len(vs);return (w,pos,tuple(shape)),xs

def norm_key(row):
 return tuple(tuple(sorted((i,int(c)) for i,c in p.items())) for p in row)


import os,subprocess,random
from sympy import nextprime
def canonical(rr,p,r,d,gn,gd):
 # Take the r lowest-weight rows, including any degree shifts if requested
 # externally. Leading monomials distinct -> triangular pivot submatrix.
 rr=rr[:r];shapes=[a for a,_ in rr];ds=[];leads=[]
 for (w,pos,shape),xs in rr:
  z={};i=0
  for j,n in enumerate(shape):
   for h,c in enumerate(xs[i:i+n]):
    if c:z[j,h]=c
   i+=n
  lead=(pos,shape[pos]-1);assert z[lead]==1;leads.append(lead);ds.append(z)
 assert len(set(leads))==r
 for i in range(r):
  for j in range(i):
   c=ds[i].get(leads[j],0)
   if c:
    for key,v in ds[j].items():
     z=(ds[i].get(key,0)-c*v)%p
     if z:ds[i][key]=z
     elif key in ds[i]:del ds[i][key]
 for i in range(r):assert all(ds[i].get(key,0)==(i==j) for j,key in enumerate(leads))
 # Dense support defined by row shapes, independent of prime.
 cols=sorted(set((j,h) for _,_,shape in shapes for j,n in enumerate(shape) for h in range(n))-set(leads),key=lambda ij:(gd*ij[1]+gn*ij[0],ij[0]))
 return tuple(leads),tuple(cols),[[row.get(key,0) for key in cols] for row in ds]

def center(x,M):return x if 2*x<=M else x-M

def candidate_lift(leads,cols,ys,M,plan,beta,gamma,attempt=0,ratios=(1,2),maxextra=48):
 r=len(leads);d=plan[0];T,C,up=tconst(beta,gamma,*plan[1:]);valid=[];seen=set();rng=random.Random(17034+attempt)
 for ratio in ratios:
  t=min(maxextra,len(cols),max(2,ratio*r));n=r+t
  # Select spread of monomial weights and random projection columns.
  if attempt%3==0:ix=sorted(set(int(j*(len(cols)-1)/max(1,t-1)) for j in range(t)))
  elif attempt%3==1:ix=sorted(rng.sample(range(len(cols)),t))
  else:ix=sorted(rng.sample(range(len(cols)//3,len(cols)),min(t,len(cols)-len(cols)//3)))
  t=len(ix);n=r+t
  B=[[0]*n for _ in range(n)]
  for j in range(t):B[j][j]=M
  for i in range(r):
   for j,k in enumerate(ix):B[t+i][j]=center(ys[i][k],M)
   B[t+i][t+i]=1
  raw=(str(n)+'\n'+'\n'.join(' '.join(map(str,row)) for row in B)+'\n').encode()
  try:o=subprocess.check_output([os.path.join(os.path.dirname(__file__),'repunit_lll106'),str(max(512,M.bit_length()+128))],input=raw,timeout=30)
  except (subprocess.CalledProcessError,subprocess.TimeoutExpired):continue
  tr=[list(map(int,l.split())) for l in o.splitlines()];assert len(tr)==n and all(len(row)==n for row in tr)
  for row in tr:
   piv=row[t:]
   if not any(piv) or max(abs(c) for c in piv)*2>=M:continue
   # Reconstruct a candidate in the full monomial support.
   z=[{} for _ in range(d)]
   for (j,h),v in zip(leads,piv):
    if v:z[j][h]=v
   coeff=[center(sum(x*y for x,y in zip(piv,yy))%M,M) for yy in zip(*ys)]
   for (j,h),v in zip(cols,coeff):
    if v:z[j][h]=v
   g=gcd(*(v for q in z for v in q.values()))
   if not g:continue
   a=[R.from_dict({(h,):QQ(v//g) for h,v in q.items()}) for q in z]
   key=norm_key(a)
   if key in seen:continue
   seen.add(key)
   if not member(a,plan):continue
   a=strip_A(a);S=find_bound(a,T,C,up,gamma)
   if S is None:continue
   valid.append((S,a));print('LIFTROW',r,t,'modbits',M.bit_length(),'S',S,'gap',str(T-wd(a,gamma)[0]),'bits',max(abs(int(c)).bit_length() for p in a for c in p.values()),flush=True)
  if valid:break
 return valid

def generate(beta,gamma,plan,rmax=16,maxprimes=160,goal=300,try_every=8,archive=None):
 T,C,up=tconst(beta,gamma,*plan[1:]);d=plan[0];st=time.monotonic();cmd=[os.path.join(os.path.dirname(__file__),'q17_modular34'),*map(str,plan),str(gamma.numerator),str(gamma.denominator),str(T.numerator),str(T.denominator)]
 p=subprocess.Popen(cmd,stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1);M=1;leads=cols=ys=None;prime=1000000000;n=0;bad=0;valid=[];seen=set();best=None;data=None
 try:
  for it in range(maxprimes):
   prime=int(nextprime(prime));p.stdin.write(str(prime)+'\n');p.stdin.flush();head=p.stdout.readline()
   if not head:raise RuntimeError('generator exited')
   pp,count=map(int,head.split());assert pp==prime
   if count<0:bad+=1;continue
   rr=[parse(p.stdout.readline(),d) for _ in range(count)];r=min(count,rmax)
   if r<2:return None,None
   ll,cc,zz=canonical(rr,prime,r,d,gamma.numerator,gamma.denominator)
   if leads is None:leads,cols,ys=ll,cc,zz;M=prime;n=1
   elif ll!=leads or cc!=cols:bad+=1;continue
   else:
    iv=pow(M,-1,prime)
    for i in range(r):ys[i]=[a+M*(((b-a)%prime)*iv%prime) for a,b in zip(ys[i],zz[i])]
    M*=prime;n+=1
   if n<try_every or n%try_every:continue
   print('LIFTTRY',plan,'r',r,'n',n,'cols',len(cols),'bad',bad,'elapsed',round(time.monotonic()-st,2),flush=True)
   # Use lowest-weight subspaces of various dimensions. The canonical rows
   # of a prefix are unchanged by eliminating its own earlier pivots; later
   # pivot coordinates are zero in all earlier rows.
   for r0 in sorted(set([r,min(r,8),min(r,12)]),reverse=True):
    if r0<2:continue
    for a0 in range(2):
     got=candidate_lift(leads[:r0],cols,ys[:r0],M,plan,beta,gamma,n//try_every+a0)
     for S,a in got:
      key=norm_key(a)
      if key not in seen:seen.add(key);valid.append((S,a))
     if got:break
   valid.sort(key=lambda sp:sp[0]);rows=[]
   if archive and valid:
    ar={'beta':str(beta),'gamma':str(gamma),'plan':plan,'rows':[[[int(q.get((j,),0)) for j in range(q.degree()+1)] if q else [] for q in a] for _,a in valid]};json.dump(ar,open(archive+'.tmp','w'),separators=(',',':'));os.replace(archive+'.tmp',archive)
   for S,a in valid:
    rows.append(a);q=mod_witness(rows)
    if q is not None:
     cand=(max(S,q),plan,q,len(rows))
     if best is None or cand<best:
      best=cand;data={'beta':str(beta),'gamma':str(gamma),'plan':plan,'S':cand[0],'rows':[[[int(p.get((j,),0)) for j in range(p.degree()+1)] if p else [] for p in a] for a in rows]};print('LIFTCAND',best,'n',n,'elapsed',round(time.monotonic()-st,2),flush=True)
     break
   if best and (best[0]<=goal or n>=try_every*3):break
 finally:p.stdin.close();p.terminate();p.wait()
 return best,data


def row_from_json(row):return [R.from_dict({(i,):QQ(c) for i,c in enumerate(p) if c}) for p in row]

def group_terms(row,T,C,up,gamma):
 den=lcm(T.denominator,gamma.denominator);U=up.denominator**(len(row)-1);terms={}
 for j,p in enumerate(row):
  f=up.numerator**j*(U//up.denominator**j)
  for (i,),v in p.items():
   t=(T-i-gamma*j)*den;assert t.denominator==1
   if t<=0:return None
   t=int(t);terms[t]=terms.get(t,0)+abs(int(v))*f
 return den,sorted(terms.items()),C.numerator,C.denominator*U

def grouped_bound(t,S):
 den,terms,cn,cd=t;ex=[(S*i//den,c) for i,c in terms];mx=ex[-1][0]
 total=sum(c*3**(mx-i) for i,c in ex)
 return cn*total<cd*3**mx

def cutoff(row,T,C,up,gamma):
 terms=group_terms(row,T,C,up,gamma)
 if not terms:return None
 lo=5;hi=5
 while not grouped_bound(terms,hi):
  hi*=2
  if hi>10000:return None
 while lo<hi:
  mid=(lo+hi)//2
  if grouped_bound(terms,mid):hi=mid
  else:lo=mid+1
 return lo


def verify_data(dat,parts=1):
 b,g=F(dat['beta']),F(dat['gamma']);plan=tuple(dat['plan']);d,h,m,u,v=plan
 assert F(1,2)<=b<g<=F(11,3) and 1<=d<=100 and min(h,m,u,v)>=0
 rows=[row_from_json(r) for r in dat['rows']]
 assert rows and all(len(r)==d and any(r) and member(r,plan) for r in rows)
 out=[]
 for j in range(parts):
  b0=b+(g-b)*F(j,parts);g0=b+(g-b)*F(j+1,parts);T,C,up=tconst(b0,g0,h,m,u,v)
  scores=sorted((S,k) for k,row in enumerate(rows) if (S:=cutoff(row,T,C,up,g0)) is not None)
  good=[];ix=[]
  for S,k in scores:
   good.append(rows[k]);ix.append(k);w=mod_witness(good)
   if w is not None:
    S=max(S,w);assert all(grouped_bound(group_terms(rows[k],T,C,up,g0),S) for k in ix)
    out.append((str(b0),str(g0),S,ix,w));break
  else:raise ValueError(('no exact certificate',str(b0),str(g0)))
 return out

def verify_cover(paths,parts=8):
 ds=sorted((json.load(open(p)) for p in paths),key=lambda d:F(d['beta']));last=F(1,2);mx=0;ct=0
 for dat in ds:
  assert F(dat['beta'])==last;last=F(dat['gamma']);out=verify_data(dat,parts)
  mx=max(mx,max(r[2] for r in out));ct+=len(out);print('VERIFIED',dat['beta'],dat['gamma'],max(r[2] for r in out),len(dat['rows']),flush=True)
 assert last==F(11,3);print('FULL SYMBOLIC COVER PASS',ct,'cutoff',mx,flush=True)
 return mx

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();sub=ap.add_subparsers(dest='cmd',required=True)
 g=sub.add_parser('generate');g.add_argument('beta');g.add_argument('gamma');g.add_argument('plan',nargs=5,type=int);g.add_argument('--rmax',type=int,default=24);g.add_argument('--maxprimes',type=int,default=48);g.add_argument('--goal',type=int,default=300);g.add_argument('--output',required=True)
 v=sub.add_parser('verify');v.add_argument('files',nargs='+');v.add_argument('--parts',type=int,default=8)
 v=sub.add_parser('one');v.add_argument('file');v.add_argument('--parts',type=int,default=8)
 a=ap.parse_args()
 if a.cmd=='generate':
  b,dat=generate(F(a.beta),F(a.gamma),tuple(a.plan),a.rmax,a.maxprimes,a.goal);assert b and dat
  out=verify_data(dat,8);print('EXACT GENERATED',max(r[2] for r in out),flush=True);json.dump(dat,open(a.output,'w'),separators=(',',':'))
 elif a.cmd=='one':print('ONE PASS',verify_data(json.load(open(a.file)),a.parts),flush=True)
 else:verify_cover(a.files,a.parts)
