from itertools import combinations
from collections import Counter
# 0=a,1=b,2=c,3=t,4=z,5=p,6=q; 7=d,8=u,9=w,10=r,11=s
F={frozenset((1,2,3)),frozenset((0,7,8))}
S=((0,1,2),(2,3,4),(1,5,6));T=((0,1,7),(7,8,9),(0,10,11))
def canon(S,T):return tuple(sorted(tuple(sorted(r)) for r in S)+sorted(tuple(sorted(r)) for r in T))
def neighbors(X):
 for i,j in combinations(range(6),2):
  A=set(X[i]);B=set(X[j]);
  for a in A-B:
   for b in B-A:
    C=A-{a}|{b};D=B-{b}|{a}
    if frozenset(C) in F or frozenset(D) in F:continue
    Y=list(X);Y[i]=C;Y[j]=D
    yield canon(Y[:3],Y[3:])
def parts(xs):
 if not xs:yield ();return
 for i in range(1,len(xs)):
  if xs[i]==xs[0]:continue
  pair=tuple(sorted((xs[0],xs[i])))
  for sub in parts(xs[1:i]+xs[i+1:]):yield (pair,)+sub
X=canon(S,T)
Gs={canon([p+(1,) for p in P],[q+(0,) for q in Q]) for P in parts([2,2,3,4,5,6]) for Q in parts([7,7,8,9,10,11]) if all(frozenset(p+(1,)) not in F for p in P) and all(frozenset(q+(0,)) not in F for q in Q)}
print('goals',len(Gs), flush=True)
def expand(A,prev):
 N={y for x in A for y in neighbors(x)}-prev
 return N
F0={X};seen=F0.copy();F1=expand(F0,seen);seen|=F1;F2=expand(F1,seen);seen|=F2
print('forward layers',len(F0),len(F1),len(F2),flush=True)
B0=Gs;back=B0.copy();print('<=2',len(seen&back));B1=expand(B0,back);back|=B1;print('back1',len(B1),'<=3',len(seen&back),flush=True)
B2=expand(B1,back);back|=B2;print('back2',len(B2),'<=4',len(seen&back),flush=True)
# shortest path 5 via third forward layer, stop at first intersection
for x in F2:
 for y in neighbors(x):
  if y in back:
   print('witness depth5',x,y,flush=True);raise SystemExit
print('no 5')
