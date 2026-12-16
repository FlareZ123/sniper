"""Exact small-prime sanity tests of two analytic PSL2 constructions."""
def check(p):
 def can(A):
  a,b,c,d=A;return tuple((-x)%p for x in A) if a>p//2 or (a==0 and b>p//2) else tuple(A)
 def mul(A,B):
  a,b,c,d=A;e,f,g,h=B;return can(((a*e+b*g)%p,(a*f+b*h)%p,(c*e+d*g)%p,(c*f+d*h)%p))
 def inv(A):
  a,b,c,d=A;return can((d,(-b)%p,(-c)%p,a))
 def U(i):return (1,i%p,0,1)
 J=can((0,p-1,1,0));I=(1,0,0,1)
 g=next(t for t in range(2,p) if len({pow(t,i,p) for i in range(p-1)})==p-1)
 m0=(p-1)//2;m1=(p+1)//2
 def T(i):return can((pow(g,i,p),0,0,pow(g,-i,p)))
 H={T(i) for i in range(m0)};K={U(i) for i in range(p)}
 def prod(X,Y):return {mul(x,y) for x in X for y in Y}
 def cert(H,X,Y):
  assert len(prod(H,X))==len(H)*len(X)
  assert len(prod(Y,K))==len(Y)*len(K)
  assert len(prod(prod(H,X),prod(Y,K)))==p*(p*p-1)//2
 for d in range(1,p+2):
  if (p+1)%d:continue
  e=(p+1)//d
  X={U(i*e) for i in range(d-1)}|{J} if d>1 else {I}
  Y={mul(U(j),J) for j in range(e)} if d>1 else {mul(U(j),J) for j in range(p)}|{I}
  cert(H,X,Y)
 D=next(a for a in range(2,p) if pow(a,m0,p)==p-1)
 a,b=next((a,b) for a in range(p) for b in range(1,p) if pow((a*a-D*b*b)%p,m0,p)==p-1)
 P=can((1,a*pow(b,-1,p)%p,0,1));Pi=inv(P)
 S={mul(mul(Pi,can((a,D*b%p,b,a))),P) for a in range(p) for b in range(p) if (a*a-D*b*b)%p==1}
 assert len(S)==m1
 for d in range(1,p):
  if (p-1)%d:continue
  if m0%d==0:
   X={T(i) for i in range(d)};Y={mul(T(j*d),R) for j in range(m0//d) for R in [I,J]}
  else:
   h=d//2;assert m0%h==0
   X={mul(R,T(i)) for R in [I,J] for i in range(h)};Y={T(j*h) for j in range(m0//h)}
  cert(S,X,Y)
 print('all torus splits pass',p,flush=True)
if __name__=='__main__':
 for p in (5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,73,83):check(p)
