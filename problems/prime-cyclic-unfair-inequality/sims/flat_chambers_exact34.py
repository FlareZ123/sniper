#!/usr/bin/env python3
import sympy as sp,sys,collections
T=sp.symbols('t')
f=collections.Counter();b=collections.Counter();surv=collections.Counter();res={}
for line in sys.stdin:
 a=line.split()
 if a[0]=='RESULT':
  q=int(a[1]);res[q]=(int(a[3]),int(a[5]));continue
 assert a[0]=='CANDIDATE';q,mask=map(int,a[1:]);m=(q-1)//2;surv[q]+=1
 S=[j for j in range(q) if mask>>(min(j,q-j))&1]
 F=sp.Poly(T**q-1,T,domain=sp.QQ);X=sp.Poly.from_dict({(j,):1 for j in S},T,domain=sp.QQ)
 Z=sp.Poly.from_dict({(j,):1 for j in range(1,q)},T,domain=sp.QQ)
 V=(sp.invert(X,F)*Z).rem(F);Y=[V.nth(i) for i in range(q)]
 if min(Y)<0:continue
 assert all(Y[j]==0 for j in S)
 assert all(sum(Y[(j-l)%q] for l in S)==int(j!=0) for j in range(q))
 f[q]+=1
 if len(set(Y)-{0})==1:b[q]+=1
 else:print('FLAT/NONFLAT',q,mask,flush=True)
for q,(n,p) in res.items():
 assert p==surv[q] and b[q]%2==0
 print('EXACT',q,'chambers',n,'possible flat',p,'flat',f[q],'flat-flat ordered',b[q],'both-nonflat unordered',n//2-f[q]+b[q]//2,flush=True)
