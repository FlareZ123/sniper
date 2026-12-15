#!/usr/bin/env python3
"""Exhaustive paired-prefix enumeration using diagonal binary-unit congruence.
A minimum tie fixes a ratio or product modulo T^n. Group exponents by odd
part and enumerate all carries of the signed binary exponent sum. The suffix
DP is only an outward envelope; all emitted exact pairs are tested separately.
"""
from tie_units240 import precision
from highlong240 import *

def paired(vs,y,z,k,l,P,Q,tag,limit=2000000):
 assert k<=7 and l<=7 and tag in ('BC','AD')
 n,u,v,sign,target=precision(vs,P,Q,tag)
 assert n>0
 unit=fdiv(u,v,n)
 if sign==1:unit=fmul(unit,fprod([A,A],n),n)
 bits=set(decode(unit,n));maxe=max(y,z)+A-1
 def opts(w,e):
  if e==w+121:return (1,)
  if w<e<w+A and e!=242:return (0,1)
  return (0,)
 G=[]
 for h in range(1,max(maxe+1,n),2):
  D={((),(),0)};e=h
  while e<=maxe or e<n:
   E=set();t=int(e in bits)
   for sy,sz,carry in D:
    for a in opts(y,e):
     for b in opts(z,e):
      yy=sy+(e,) if a else sy;zz=sz+(e,) if b else sz
      if len(yy)>k or len(zz)>l or sum(yy)>P[1] or sum(zz)>Q[1]:continue
      s=carry+a+sign*b
      if e<n and s%2!=t:continue
      E.add((yy,zz,(s-t)//2 if e<n else 0))
   D=E
   if not D:return
   e*=2
  E={(sy,sz) for sy,sz,_ in D}
  if E!={((),())}:G.append([(len(sy),len(sz),sum(sy),sum(sz),sy,sz) for sy,sz in sorted(E)])
 G.sort(key=lambda E:(len(E),-min(a+b for a,b,*_ in E)))
 H=[None]*(len(G)+1);H[-1]={(0,0,0):(0,0)};states=1
 for i in range(len(G)-1,-1,-1):
  D={}
  for (a,b,t),(lo,hi) in H[i+1].items():
   for c,d,Ly,Lz,_,_ in G[i]:
    aa=a+c;bb=b+d
    if aa>k or bb>l:continue
    tt=t+Ly+sign*Lz;ll=lo+Ly;hh=min(hi+Ly,P[1]);ll=max(ll,tt if sign==-1 else tt-Q[1],0)
    hh=min(hh,tt+Q[1] if sign==-1 else tt)
    if ll>hh:continue
    key=(aa,bb,tt)
    if key in D:D[key]=(min(D[key][0],ll),max(D[key][1],hh))
    else:D[key]=(ll,hh)
  H[i]=D;states+=len(D)
  if states>limit:raise Budget('DP')
 visits=0
 def search(i,ky,kz,Ly,Lz,sy,sz):
  nonlocal visits
  visits+=1
  if visits>limit:raise Budget('search')
  t=target-Ly-sign*Lz
  d=H[i].get((k-ky,l-kz,t))
  if d is None:return
  lo=max(d[0],P[0]-Ly,t+Q[0]-Lz if sign==-1 else t-Q[1]+Lz)
  hi=min(d[1],P[1]-Ly,t+Q[1]-Lz if sign==-1 else t-Q[0]+Lz)
  if lo>hi:return
  if i==len(G):
   assert ky==k and kz==l and Ly+sign*Lz==target and P[0]<=Ly<=P[1] and Q[0]<=Lz<=Q[1]
   yield tuple(sorted(e-y for e in sy)),tuple(sorted(e-z for e in sz));return
  for a,b,c,d,yy,zz in G[i]:
   if ky+a<=k and kz+b<=l:yield from search(i+1,ky+a,kz+b,Ly+c,Lz+d,sy+yy,sz+zz)
 yield from search(0,0,0,0,0,(),())

def close(core,r,limit=10000000):
 _,y,z,k,l,tag,P,Q,side,c=r;F=combine(core);arr=[modnorm(f,y,z) for f in F];vs=[vcoef(f) for f in arr];cs=[icoef(f) for f in arr]
 return close_box(vs,cs,y,z,k,l,tag,P,Q,limit)

def close_box(vs,cs,y,z,k,l,tag,P,Q,limit=10000000):
 ct=Counter();res=[];r=(y,z,k,l,tag,P,Q)
 if tag not in ('BC','AD') or k>7 or l>7:return ct,[r]
 # Partition the exact diagonal mass range into small disjoint strips.
 # This increases congruence precision away from the least favorable end.
 v=[x[0] for x in vs];target=v[6]-v[5] if tag=='BC' else v[7]-v[4]
 for lo in range(P[0],P[1]+1,32):
  hi=min(lo+31,P[1]);PP=(lo,hi)
  QQ=(max(Q[0],lo-target),min(Q[1],hi-target)) if tag=='BC' else (max(Q[0],target-hi),min(Q[1],target-lo))
  if QQ[0]>QQ[1]:continue
  ct['strips']+=1
  if precision(vs,PP,QQ,tag)[0]<=0:
   res.append(('zero_precision',r,PP,QQ));continue
  try:
   for U,T in paired(vs,y,z,k,l,PP,QQ,tag,limit):
    ct['pairs']+=1
    if not has0(hc(cs,arm(y,U),arm(z,T))):ct['real']+=1;continue
    (v0,lb0),(v1,lb1)=fullv(vs,y,z,U,T)
    if v1 is not None and v1-(v0 if v0 is not None else lb0)<XMIN:ct['Xsmall']+=1;continue
    res.append(('pair',y,z,k,l,tag,U,T,v0,v1,lb0,lb1))
  except Budget as e:res.append(('budget',r,PP,QQ,str(e)))
 return ct,res
if __name__=='__main__':
 i=int(sys.argv[1]);_,cores,_=enumerate_cores();cc=((),*list(cores.values())[i]);rs=json.load(open(f'highlong-{i}-2-117.json'));out=[];total=Counter()
 for r in rs:
  if r[0]!='budget':out.append(r);continue
  ct,res=close(cc,r);total.update(ct);out+=res;print(r,dict(ct),'remaining',len(res),flush=True)
 print('CORE',i,'TOTAL',dict(total),'remaining',len(out),flush=True);json.dump(out,open(f'diag-finish-{i}.json','w'));assert not out
