#!/usr/bin/env python3
"""Check both directions of the projective Segre-complement bijection."""
from two_tangent_check import Field,prime_factors
import sys
for q in map(int,sys.argv[1:]):
 p=prime_factors(q)[0];assert p!=2;e=0;n=q
 while n%p==0:n//=p;e+=1
 K=Field(p,e);a=K.add;m=K.mul;s=K.sub;d=K.div;neg=K.neg;inv=K.inv
 two=a(1,1); four=m(two,two); eight=m(four,two)
 images=set();zeros=0
 for v0 in K.proj[1:]:
  E0,D0,C0,B0,A0,_=K.minpoly(v0); k0=d(neg(A0),two)
  J0=K.sum(neg(C0),neg(m(k0,B0)),K.pow(k0,3));N0=neg(E0)
  if not J0:zeros+=1;continue
  lam=d(K.pow(J0,3),K.pow(N0,2));v=m(lam,v0)
  E,D,C,B,A,_=K.minpoly(v);k=d(neg(A),two)
  J=K.sum(neg(C),neg(m(k,B)),K.pow(k,3));N=neg(E)
  c=neg(d(N,J));assert K.pow(c,2)==J and K.pow(c,3)==E
  ell=a(two,d(s(B,m(k,k)),c));b=K.sum(d(D,m(c,c)),neg(k),ell,neg(1))
  w=s(d(s(m(v,v),m(k,v)),c),1)
  assert b and w not in K.Fset
  Ef,Df,Cf,Bf,Af,_=K.minpoly(w)
  assert Ef==m(b,b) and Af==a(m(two,ell),1)
  u=inv(b);P=a(Af,1);R=K.sum(Bf,neg(b),neg(d(Df,b)),Af)
  assert m(P,P)==m(four,R)
  root=a(ell,1);assert m(two,root)==P
  z=K.sum(w,ell,d(b,w));assert m(v,z)==c
  k2=K.sum(d(Df,b),neg(m(two,ell)),neg(b));assert k2==k
  c2=s(m(a(w,1),m(z,z)),neg(m(k,z)));assert c2==c
  assert (w,b) not in images;images.add((w,b))
 # Direct enumeration with normalization b²/E=1, checking the reverse.
 direct=set()
 for w in range(1,K.Q):
  if w in K.Fset:continue
  E,D,C,B,A,_=K.minpoly(w)
  for b in K.F[1:]:
   if m(b,b)!=E:continue
   R=K.sum(B,neg(b),neg(d(D,b)),A)
   if m(a(A,1),a(A,1))==m(four,R):direct.add((w,b))
 assert images==direct,(q,len(images),len(direct))
 assert zeros==(q+1)*(q*q+1)-(p==5)
 assert len(images)==q**4-1+(p==5)
 print(q,'projective nonscalar Segre zeros',zeros,'double count',len(images),'bijection PASS',flush=True)
