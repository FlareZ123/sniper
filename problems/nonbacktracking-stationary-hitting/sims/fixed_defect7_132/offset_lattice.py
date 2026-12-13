from second_moments import *
import sympy as sp
from sympy.matrices.normalforms import hermite_normal_form

def system(w,H,beta,support):
 r=len(w);aa,K,LM,LQ=constants(w,H,beta);M,Mb,Q,Qb,D=derivatives(w,H,beta);hw=[sum(w[b if a==i else a]for a,b in H if i in(a,b))for i in range(r)]
 rows=[];rhs=[];n=r+1+len(support)
 def add(coeff,b):
  den=lcm(*(x.denominator for x in coeff),b.denominator);rows.append([int(x*den)for x in coeff]);rhs.append(int(b*den))
 add(aa+[-sum(a/x for a,x in zip(aa,w))]+[F(0)]*len(support),K)
 for h,X in enumerate(support):
  c=[M[i]*w[i]**2/Mb-beta/r*X[i]*w[i]**2 for i in range(r)];scoef=beta-sum(a/x for a,x in zip(c,w));const=-LM/Mb+beta/r*sum(w[i]*(hw[i]+w[i])for i in range(r)if X[i])-sum(X)-2
  add(c+[scoef]+[F(-int(j==h))for j in range(len(support))],-const)
 A=sp.Matrix(rows);B=sp.Matrix(rhs);HH=hermite_normal_form(A);assert HH.rows==HH.cols==len(rows)
 y=HH.inv()*B
 return all(z.q==1 for z in y),[str(z)for z in y],rows,rhs

