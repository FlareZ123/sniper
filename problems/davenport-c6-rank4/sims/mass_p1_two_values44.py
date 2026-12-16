"""All-prime two-projected-scalar exclusion with arbitrary mixed fibers."""
import itertools as I
import numpy as np
from collections import Counter
from mass_p1_three_exceptions_agent44 import ES,modbad,dual,primes
from mass_p1_multi_value44 import grid,comps,symmetries,exact_min
# r, epsilon, min common pair stock, max (-1 unbounded), B, d
DESC=[]
for r in range(3):
 DESC.append((r,1-r%2,(r+1)//2,-1,r,r))
for m in range(5):
 for r in range(m+1,2*m+2):
  c=2*m+1-r;A=c//2;d=c
  if d<=2:DESC.append((r,c%2,A,A,m,d))
DESC=tuple(sorted(set(DESC)))
def cases(E):
 seen=set()
 for ds in I.product(DESC,repeat=4):
  R=sum(d[0]for d in ds);B=sum(d[4]for d in ds);D=sum(d[5]for d in ds)
  if not 5<=R<=11 or B>4 or D>2 or R==6:continue
  q=sum(d[0]//2 for d in ds)
  if not any(d[3]<0 for d in ds):continue
  for g in range(4):
   gl=(12-q+3)//4
   if ds[g][3]>=0 and ds[g][3]<gl:continue
   base=tuple(max(d[2],gl*(i==g))for i,d in enumerate(ds))
   need=max(0,3-q+ds[g][0]//2-sum(base[i]for i in range(4)if i!=g))
   for extra in comps(need,4):
    if extra[g]:continue
    cap=tuple(a+b for a,b in zip(base,extra))
    if any(d[3]>=0 and cap[i]>d[3]for i,d in enumerate(ds)):continue
    capcases=[]
    if sum(cap[i]for i in range(4)if i!=g):capcases=[(cap,False)]
    else:
     capcases=[(cap,True)]
     for h in range(4):
      if h==g or ds[h][3]>=0:continue
      cc=list(cap);cc[h]=1;capcases.append((tuple(cc),False))
    for cap,sole in capcases:
     key=(ds,g if sole else -1,cap,sole)
     if key in seen:continue
     if key!=min((tuple(ds[pi.index(i)]for i in range(4)),pi[g] if sole else -1,tuple(cap[pi.index(i)]for i in range(4)),sole)for pi in symmetries(E)):continue
     seen.add(key);yield ds,g,cap,sole
def specs(E,ds,g,cap,sole):
 q=sum(d[0]//2 for d in ds)
 for C in range(max(1,q-1),5):
  for s in comps(C+1-q,4):
   if any(x>y for x,y in zip(s,cap)):continue
   ns=tuple(d[1]+2*s[i] for i,d in enumerate(ds))+tuple(d[0]for d in ds);assert sum(ns)==2*C+6
   yield ns,1,None,tuple(2*h for h in range(1,C))
 if sole:
  cc=2*q-2-ds[g][1]
  if cc<1:return
  ns=tuple(0 if i==g else d[1] for i,d in enumerate(ds))+tuple(d[0]for d in ds);assert sum(ns)==cc+6
  yield ns,(1+cc)%2,E[g],tuple(range(1,cc))
def solve(E,ds,g,cap,sole):
 R=sum(d[0]for d in ds);coef=np.array([R]*4+[R-6]*4);ts=E+E
 data=[];exceptional=set()
 ss=list(specs(E,ds,g,cap,sole))
 for ns,par,hit,targets in ss:
  X,As=grid(E,ns,ts,par,hit);L=X@coef
  vals=np.column_stack([L-h*R for h in targets])if targets else np.zeros((len(L),0),dtype=np.int64)
  inds=tuple(np.flatnonzero(np.any(vals==0,axis=1)))
  dc=exact_min(As,inds,11)
  if dc:
   exc={p for v in set(vals.flatten()) if v for p in primes(abs(int(v)))if p>=11};exc.update(dc[2]);exceptional.update(exc)
   data.append((ns,par,hit,targets,dc));break
 if not data:return False,('generic',),()
 for p in sorted(exceptional):
  if R%p==0:continue
  ok=False
  for ns,par,hit,targets in ss:
   X,As=grid(E,ns,ts,par,hit);L=X@coef;inds=tuple(np.flatnonzero(np.any(np.column_stack([(L-h*R)%p==0 for h in targets]),axis=1)))if targets else ()
   if any(modbad(A[:,inds],p) and dual(A[:,inds],p)for _,A in As):ok=True;break
  if not ok:return False,('field',p),data
 return True,data,tuple(sorted(exceptional))
if __name__=='__main__':
 n=0;bad=[];hist=Counter();ex=Counter()
 for E,N in zip(ES,(452,329,1278,658)):
  ca=list(cases(E));assert len(ca)==N
  print('cases',E,len(ca),flush=True)
  for ds,g,cap,sole in ca:
   n+=1;ok,d,p=solve(E,ds,g,cap,sole)
   if ok:hist['closed']+=1;ex.update(p)
   else:bad.append((E,ds,g,cap,sole,d));print('BAD',bad[-1],flush=True)
 print('TOTAL',n,'bad',len(bad),'hist',hist,'ex',ex,flush=True)
 assert n==2717 and not bad
 print('PASS: all two-value profiles',flush=True)
