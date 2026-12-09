#!/usr/bin/env python3
"""Independent exact symbolic verification of rising-binomial cases m=2,3."""
import sympy as S
from collections import defaultdict
from math import comb
n,s,z,u,a,r,x,y,t=S.symbols('n s z u a r x y t')
def coeffs(p,*vs):return S.Poly(p,*vs).coeffs()
def fraction(f,vs):
 p,q=map(S.expand,S.fraction(S.cancel(f)))
 if q.subs(dict.fromkeys(vs,0))<0:p,q=-p,-q
 assert q.subs(dict.fromkeys(vs,0))>0 and all(c>0 for c in coeffs(q,*vs))
 return p,q
def pos(f,vs):
 p,q=fraction(f,vs)
 assert p.subs(dict.fromkeys(vs,0))>0 and all(c>0 for c in coeffs(p,*vs)),f
 return len(coeffs(p,*vs)),len(coeffs(q,*vs))
def to_u(p):
 p=S.Poly(p,z);assert all(i%2==0 for (i,),c in p.terms())
 return S.Poly.from_dict({(i//2,):c for (i,),c in p.terms()},u).as_expr()
def moments(j):
 i=S.symbols('i',integer=True);f=S.expand(S.summation(S.expand((2*i-r)**j),(i,0,r)))
 assert S.expand(f-f.subs(r,r-2)-2*r**j)==0
 assert f.subs(r,0)==0 and f.subs(r,1)==2
 return f
def groups(f):
 p,q=fraction(f,(x,y));assert p.subs({x:0,y:0})>0
 gg=defaultdict(lambda:0)
 for (i,j),c in S.Poly(p,x,y).terms():gg[2*i+j]+=c*t**i
 bad=[]
 for d,f in sorted(gg.items()):
  f=S.Poly(f,t)
  if all(c>0 for c in f.coeffs()):continue
  v=min(i for (i,),c in f.terms());g=S.Poly(S.cancel(f.as_expr()/t**v),t)
  assert g.eval(0)>0
  # Positive coefficients in a rational interval homogenization.
  h=g.degree();cs=[g.nth(i) for i in range(h+1)]
  cuts=list(map(S.Rational,['0','1/16','1/8','1/4','1/2','1']))
  for lo,hi in zip(cuts,cuts[1:]):
   pol=S.Poly(sum(cs[j]*(lo+hi*t)**j*(1+t)**(h-j) for j in range(h+1)),t)
   assert all(pol.nth(j)>0 for j in range(h+1)),(d,lo,hi)
  pol=S.Poly(g.as_expr().subs(t,t+1),t)
  assert all(pol.nth(j)>0 for j in range(h+1)),d
  bad.append((d,v,g.as_expr(),h))
 return len(coeffs(p,x,y)),len(coeffs(q,x,y)),bad
def derive(m):
 k=(s+z)/2;l=(s-z)/2;b=(l*(n+k))**m;d=(k*(n+l))**m
 L=lambda f:S.expand(b*(f.subs(z,z+2)-f)+d*(f.subs(z,z-2)-f))
 H=to_u(-L(z**2)/4);G=to_u(-L(z**4)/8)-2*H
 assert S.expand(H-to_u(z*(d-b)-d-b))==0
 assert S.expand(G-to_u(z*(d-b)*(z**2+2)-3*z**2*(d+b)))==0
 P=to_u(n**m*(((n+k)*(n+k+1))**m+((n+l)*(n+l+1))**m)-2*(n+1)**m*((n+k)*(n+l))**m)
 c=S.cancel(P.subs(u,0)/H.subs(u,0));Q=S.Poly(S.cancel(P-c*H),u);assert Q.nth(0)==0
 low={s:1+x,n:2+x+y}
 if m==2:
  lowtests=[Q.nth(j) for j in (1,2)];midtests=lowtests
 else:
  A,B,C=[Q.nth(j) for j in (1,2,3)];lowtests=[A,-C,A+(B+C*s*s)*(3*s-2)];midtests=[A,-C,A+B*n*n+C*n**4]
 print('low',m,[pos(f.subs(low,simultaneous=True),(x,y)) for f in lowtests])
 print('mid',m,[pos(f.subs(s,n).subs(n,1+x),(x,)) for f in midtests])
 normal=n**(2*m)*(n+1)**m
 print('mid endpoint surplus',m,pos((Q.as_expr().subs({s:n,u:n*n})-normal).subs(n,1+x),(x,)))
 e=S.cancel(Q.nth(1)/S.Poly(G,u).nth(1));shift={n:2+x+y,s:3+2*x+y,r:1+y,a:1+x}
 print('G1 negative',m,pos((-S.Poly(G,u).nth(1)).subs(shift,simultaneous=True),(x,y)))
 T=S.Poly(S.cancel(Q.as_expr()-e*G),u);assert T.nth(0)==T.nth(1)==0
 if m==2: signs=[T.nth(2),T.nth(3)]
 else: signs=[T.nth(2),T.nth(2)+T.nth(3)*r*r/2,T.nth(2)+T.nth(3)*r*r+T.nth(4)*r**4]
 print('residual signs',m,[pos(f.subs(shift,simultaneous=True),(x,y)) for f in signs])
 incoming=(n*(2*n+1)*(2*n+2)*a*(2*n)/((n+1)*(n+a-1)))**m;outgoing=(n*(n+a)*(n+a+1))**m
 boundary=incoming-outgoing-(c+e*r*(r+2))*(2*n*a)**m*(r+1)
 E=boundary+sum(T.nth(j)*moments(2*j) for j in range(2,T.degree()+1))/2
 pc,qc,bad=groups(E.subs(shift,simultaneous=True));print('boundary',m,pc,qc,'bad groups',len(bad))
 for row in bad:print(row)
 return P,H,G,normal
def direct(m,P,H,G,normal):
 for nn in range(1,11):
  for ss in range(1,2*nn+1):
   def R(i,k):return comb(i+k,k)**m if 0<=k<=i else 0
   actual=sum(R(nn-1,k)*R(nn+1,ss-k)-R(nn,k)*R(nn,ss-k) for k in range(ss+1));assert actual>0
   aa=max(0,ss-nn);rr=ss-2*aa;bb=min(nn,ss)
   def w(k):return comb(nn-1+k,k)**m*comb(nn-1+ss-k,ss-k)**m
   def J(k):return (nn*(nn+ss-k)*(nn+ss-k+1))**m
   def sum_poly(F):return sum(w(k)*F.subs({n:nn,s:ss,u:(2*k-ss)**2}) for k in range(aa,bb+1))
   corrected=sum_poly(P)
   if ss>=nn:corrected-=2*w(nn)*J(nn)
   if ss>nn:corrected+=2*w(aa-1)*J(aa-1)
   assert corrected==2*normal.subs(n,nn)*actual
   flux=w(bb)*(2*nn*aa)**m
   assert sum_poly(H)==-2*flux*(rr+1)
   assert sum_poly(G)==-2*flux*rr*(rr+1)*(rr+2)
 print('exact direct checks 110',m)
if __name__=='__main__':
 for m in (2,3):direct(m,*derive(m))
