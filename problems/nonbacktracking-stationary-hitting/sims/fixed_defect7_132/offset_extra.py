from offset_lattice import *

def system_extra(w,H,beta,support,L=None,twins=None,Bc=None):
 r=len(w);aa,K,LM,LQ=constants(w,H,beta);M,Mb,Q,Qb,D=derivatives(w,H,beta);hw=[sum(w[b if a==i else a]for a,b in H if i in(a,b))for i in range(r)];h=[sum(i in e for e in H)for i in range(r)]
 rows=[];rhs=[];coeffL=[];n=r+1+len(support)
 def add(coeff,b,l=F(0)):
  den=lcm(*(x.denominator for x in coeff),b.denominator,l.denominator);rows.append([int(x*den)for x in coeff]);rhs.append(int(b*den));coeffL.append(int(l*den))
 if twins is None:lm=lk=F(0)
 else:
  a,b=twins;assert w[a]==w[b] and h[a]==h[b] and hw[a]==hw[b] and (min(a,b),max(a,b)) not in H
  W=w[a];lm=2*h[a]*W**3;lk=2*W**3*(Q[a]-Qb/Mb*h[a])
 # A x = b + c L
 add(aa+[-sum(a/x for a,x in zip(aa,w))]+[F(0)]*len(support),K,lk)
 for j,X in enumerate(support):
  c=[M[i]*w[i]**2/Mb-beta/r*X[i]*w[i]**2 for i in range(r)];scoef=beta-sum(a/x for a,x in zip(c,w));const=-LM/Mb+beta/r*sum(w[i]*(hw[i]+w[i])for i in range(r)if X[i])-sum(X)-2
  lc=-lm/Mb
  if twins is not None:
   a,b=twins;assert X[a]==X[b];lc+=beta/r*(X[a]+X[b])*w[a]**3
  add(c+[scoef]+[F(-int(k==j))for k in range(len(support))],-const,-lc)
 if Bc is not None:
  i=next(i for i,x in enumerate(w)if x==r);assert h[i]==0 and beta==F(3,4)
  coeff=[F(int(i==j))for j in range(r)]+[-1/w[i]]+[F(0)]*len(support)
  add(coeff,F(2)-F(3)/(beta*r)+F(Bc,4))
 A=sp.Matrix(rows);B=sp.Matrix(rhs);C=sp.Matrix(coeffL);HH=hermite_normal_form(A);assert HH.rows==HH.cols==len(rows)
 y=HH.inv()*B;z=HH.inv()*C
 if twins is None:return all(a.q==1 for a in y),y,z
 return y,z

def possibles(y,z,upper):
 nz=[i for i,a in enumerate(z)if a];
 if not nz:return 'all' if all(a.q==1 for a in y)else []
 if any(not a and b.q!=1 for a,b in zip(z,y)):return []
 j=min(nz,key=lambda i:abs(z[i]));a=F(z[j]);b=F(y[j]);lo=min(b,b+a*upper);hi=max(b,b+a*upper);out=[]
 for m in range(-((-lo.numerator)//lo.denominator),hi.numerator//hi.denominator+1):
  x=(F(m)-b)/a
  if all((F(u)+F(v)*x).denominator==1 for u,v in zip(y,z)):out.append(x)
 return out

