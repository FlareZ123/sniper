"""Exact verification of finite rank/mask certificates for uniform two-bit transfer."""
def field(s,poly):
 q=1<<s
 def mul(a,b):
  c=0
  while b:
   if b&1:c^=a
   b>>=1;a<<=1
   if a&q:a^=poly
  return c
 P=[1]; x=2
 while x!=1 and len(P)<q:
  assert x!=0
  P.append(x);x=mul(x,2)
 assert len(P)==q-1 and len(set(P))==q-1 and x==1
 L=[-1]*q
 for i,x in enumerate(P):L[x]=i
 def m(a,b):return P[(L[a]+L[b])%(q-1)] if a and b else 0
 def g(i):return P[i%(q-1)]
 def inv(a):assert a;return P[-L[a]%(q-1)]
 return q,m,g,inv
def rank(V):
 B={}
 for x in V:
  while x:
   k=x.bit_length()-1
   if k in B:x^=B[k]
   else:B[k]=x;break
 return len(B)
def eq(m,g,lam,z):
 assert lam and all(m(x,x^1)==m(lam,g(i)) for x,i in zip(z,(-4,-2,-1)))
for s,p,l,z0,z1,z3 in [(11,2053,33,1405,1771,889),(13,8219,43,6653,1679,5455),(15,32771,35,25973,17449,27889)]:
 q,m,g,inv=field(s,p)
 eq(m,g,l,(z0,z1,z3))
 N=[1,g(-1),g(-2),z0,m(g(-1),z1),m(g(-2),z1^z3)]
 E=[g(4),g(3),g(2),g(1),m(g(4),z0^z1),m(g(3),z1^z3),m(g(2),z0^z1),m(g(1),z1^z3),m(l,1^g(1)),m(l,g(-2)^g(-1))]
 assert rank(N)==6 and rank(E)==10
 print(s,'rank conditions passed')
def bit(mask,x):return (mask&x).bit_count()%2
def complement(D,a,b):return len({(bit(a,x),bit(b,x)) for x in D})==4
def span(a,b):assert a and b and a!=b;return (0,a,b,a^b)
for s,p,c,z,M,F in [(5,37,1,(29,21,7),(3,8),(7,25,1)),(7,131,8,(23,19,65),(1,26),(6,9,3)),(9,529,1,(239,107,355),(3,13),(15,21,6))]:
 q,m,g,inv=field(s,p)
 z0,z1,z3=z
 eq(m,g,m(c,c),z)
 t=[m(c,g(i)) for i in range(3)];u=[m(c,g(i)) for i in (-4,-3)]
 D=[span(inv(t[i]),m(inv(t[i]),w)) for i,w in enumerate((z0,z1,z1^z3))]
 assert all(complement(a,*M) for a in D)
 E=[span(inv(u[i]),m(inv(u[i]),w)) for i,w in enumerate((z0^z1,z1^z3))]
 E2=[tuple(m(x,g(-2)) for x in a) for a in E]
 l,f0,f1=F;d=t[0]^t[1];d2=m(d,g(-2))
 assert not bit(l,d) and not bit(l,d2) and bit(f0,d) and bit(f1,d2)
 assert all(complement(a,l,f0) for a in E) and all(complement(a,l,f1) for a in E2)
 print(s,'mask conditions passed')
