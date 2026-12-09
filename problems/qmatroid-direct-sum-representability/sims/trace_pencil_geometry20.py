#!/usr/bin/env python3
from trace_pencils20 import Field
from itertools import product,combinations
from collections import defaultdict,Counter

def rank(F,m,n):return len(F.rref(m,n)[0])

def audit(q,modcode,A,B):
 F=Field(q);mod=F.digits(modcode,10);A=[F.digits(x,9) for x in A];B=[F.digits(x,9) for x in B]
 one=(1,)+(0,)*8
 def mul(a,b):return F.extmul(a,b,mod)
 def pw(a,n):
  b=one
  while n:
   if n&1:b=mul(a,b)
   a=mul(a,a);n//=2
  return b
 e=next(pw(F.digits(i,9),(q**9-1)//(q**3-1)) for i in range(2,q**9) if pw(F.digits(i,9),(q**9-1)//(q**3-1)) not in [F.scale(one,j) for j in range(q)])
 E=[one,e,mul(e,e)]
 def erank(S):return rank(F,[mul(a,b) for a,b in product(S,E)],9)//3
 M=[[mul(a,b) for b in B] for a in A]
 def prod(a,b):return F.lincomb(a,[F.lincomb(b,row) for row in M])
 I=[tuple(int(i==j) for j in range(4)) for i in range(4)]
 P=list(F.points(4));lines=sorted({F.rref((a,b),4)[0] for a,b in combinations(P,2)})
 roots=defaultdict(list)
 for U in lines:
  H0=F.null([prod(a,b) for a in U for b in I],9);assert len(H0)==1
  h=F.norm(H0[0]);T=[[F.dot(h,m) for m in row] for row in M];V=F.null(T,4)
  if len(V)!=2:continue
  for a,b in product(F.span(U),F.span(V)):roots[(F.norm(a),F.norm(b))].append((h,U,V))
 hist=Counter()
 for (a,b),l in roots.items():
  if len(l)!=q+1:continue
  S=F.rref([u for _,U,_ in l for u in U],4)[0];T=F.rref([v for _,_,V in l for v in V],4)[0];assert len(S)==len(T)==3
  ar=erank([F.lincomb(x,A) for x in S]);br=erank([F.lincomb(x,B) for x in T]);d=rank(F,[prod(x,y) for x,y in product(S,T)],9)
  hist[(ar,br,d)]+=1
 print('q=',q,'pencil triple geometry',hist,flush=True)
if __name__=='__main__':
 audit(3,3**9+2*3**3+3**2+1,[1,15231,3897,675],[1,5160,2952,9801])
 audit(4,513983,[1,4,16,64],[102,259,1059,4110])
