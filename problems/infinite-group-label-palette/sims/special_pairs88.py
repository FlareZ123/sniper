#!/usr/bin/env python3
"""Special eliminated even hub: regenerate exact seeds, close, test retained types.
Run in scratch directory with sims on PYTHONPATH. Argument low D5 certificate.
Use an optional second argument 12 or 15 (even t=2 or 8).
Failures are sufficient-mask obstructions, not graph counterexamples.
"""
from retained_hubs88 import *
from marked_ports88 import minimize
import subprocess
M=low.Model(5);cert=low.load(sys.argv[1]);low.verify(M,cert)
s=export(M,cert,'special_model88.txt');t0=int(sys.argv[2]) if len(sys.argv)>2 else 12
assert t0 in (12,15)
H,_=run(M,cert,s[t0],t0);R=defaultdict(list)
for X in H.values():
 for h,L in X.items():
  for f in L:minimize(R,h,f,lambda a,b:not(a&~b))
r=sorted((h,f) for h,L in R.items() for f in L);N=[]
for (h,f),(k,g) in product(r,r):N.append((h,k,tuple(g if f>>i&1 else 0 for i in range(len(M.S[h])))))
with open('special_seed88.cert','w') as f:
 print(len(r),file=f)
 for h,b in r:print(h,format(b,'x'),file=f)
 print(len(N),file=f)
 for h,k,a in N:print(h,k,*[format(x,'x') for x in a],file=f)
 print(0,file=f);print(0,file=f)
src=Path(__file__).resolve().parent
subprocess.run(['g++','-std=c++17','-O3',str(src/'special88.cpp'),'-o','special88'],check=True)
subprocess.run(['./special88','special_model88.txt','special_seed88.cert','special88.cert'],check=True)
R,B,N,P=cert;R0=[(h,f) for (h,ss),L in R.items() for f in L];A0=[M.D]+[(h,k,a) for X in (N,P) for (h,k),L in X.items() for a in L]
with open('special88.cert') as f:
 SR=[(int(h),int(b,16)) for h,b in (f.readline().split() for _ in range(int(f.readline())))]
 SA=[]
 for X in range(2):
  for i in range(int(f.readline())):
   h,k,*a=f.readline().split();SA.append((int(h),int(k),tuple(int(x,16) for x in a)))
for t in (t0+1,1,4,7,10,2,5,8,11):
 H,n=run(M,cert,s[t],t);rows=[(h,b) for X in H.values() for h,L in X.items() for b in L];n=0;bad=[]
 for x,z in product(rows,SR):
  if x[0]+z[0]>5:continue
  n+=1
  if not M.accept(M.combine(x,z)):bad.append((x,z))
 print('SPECIAL CLOSE',t,n,'bad',len(bad),bad[:1],flush=True)
 if bad:
  assert t!=t0+1
  continue
 U={'N':defaultdict(list),'P':defaultdict(list)}
 def add(typ,h,f):
  L=U[typ][h]
  if any(not(g&~f) for g in L):return False
  L[:]=[g for g in L if f&~g]+[f];return True
 def transfer(x,F,A):
  h,b=x;k,l,a=A
  if h+F[0]+k>5:return None
  J=M.junction(F,h,k);v=0
  for i in low.bits(b):v|=J[i]
  w=0
  for i in low.bits(v):w|=a[i]
  return l,w
 cnt=0
 for XX,YY in ((SR,A0),(R0,SA)):
  for x,F,A in product(rows,XX,YY):
   v=transfer(x,F,A)
   if v is not None:add('N',*v);cnt+=1
 print('SPECIAL SEEDS',t,cnt,[sum(map(len,X.values())) for X in U.values()],flush=True)
 for it in range(100):
  rr=[(typ,h,f) for typ,X in U.items() for h,L in X.items() for f in L];changed=False;bad=[]
  for typ,h,f in rr:
   for F in R0:
    if h+F[0]<=5 and not M.accept(M.combine((h,f),F)):bad.append((typ,h,f,F))
   for F,A in product(R0,A0):
    v=transfer((h,f),F,A)
    if v is not None:changed|=add('N',*v)
   for typ2,X in H.items():
    if typ=='P' and typ2!='N':continue
    for k,L in X.items():
     if h+k>5:continue
     for g in L:
      d,b=M.combine((h,f),(k,g));changed|=add('N' if typ==typ2=='N' else 'P',d,b)
  if bad:
   print('SPECIAL FAIL',t,it,len(bad),bad[:1],flush=True)
   assert t!=t0+1
   break
  if not changed:
   print('SPECIAL CLOSED',t,it,len(rr),flush=True)
   break
 else:raise RuntimeError('round limit')
