from two_tangent_check import Field,prime_factors
from collections import Counter
import sys
for q in map(int,sys.argv[1:]):
 p=prime_factors(q)[0];n=q;e=0
 while n%p==0:n//=p;e+=1
 K=Field(p,e);m=K.mul;a=K.add;s=K.sub;N=K.N;out=Counter()
 for x in K.proj[1:]:
  E,D,C,B,A,_=K.minpoly(x);ix=K.idx(x);x2=m(x,x);U=K.plane(x,x2)
  for t in K.F:
   u=s(A,a(t,t));v=s(C,m(s(A,t),s(B,m(s(A,t),t))))
   if not u:continue
   roots=K.roots([K.neg(E),v,u])
   if len(roots)!=1:continue
   b=roots[0];y=K.sum(x2,m(s(A,t),x),b);iy=K.idx(y);V=K.plane(K.inv(x),a(x2,m(t,x)))
   def kind(i,j):
    return (2*j-i)%N in U,(2*i-j)%N in U,(i-2*j)%N in V,(j-2*i)%N in V
   assert kind(0,ix)==(True,False,False,False)
   pattern=kind(0,iy),kind(ix,iy)
   assert pattern==((False,False,True,False),(False,False,False,False))
   out[pattern]+=1
 print(q,out,flush=True)
