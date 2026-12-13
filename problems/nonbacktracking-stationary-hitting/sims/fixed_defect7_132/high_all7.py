"""Finite high-exception lattice screen, valid in the bounded-offset branch."""
from offset_extra import *
from residue_all7 import residue_masks

def high_screen(w,H,beta,supp):
 r=len(w);assert r==7 and beta==F(3,4) and all(6 not in e for e in H)
 ok,_,base_rows,base_rhs=system(w,H,beta,supp);M,Mb,Q,Qb,D=derivatives(w,H,beta);aa,K,LM,LQ=constants(w,H,beta);hw=[sum(w[b if a==i else a]for a,b in H if i in(a,b))for i in range(r)]
 def pcoeff(X):
  u=sum(w[i]for i in range(r)if X[i])/r;alpha=beta*u
  c=[u*M[i]*w[i]**2/Mb-beta/r*X[i]*w[i]**2 for i in range(r)];scoef=alpha-sum(a/x for a,x in zip(c,w));const=-u*LM/Mb+beta/r*sum(w[i]*(hw[i]+w[i])for i in range(r)if X[i])-sum(X)-(beta+2)*u+beta
  return c+[scoef],const
 def row_int(c,const,modulus=1):
  den=lcm(*(x.denominator for x in c),const.denominator);return [int(x*den)for x in c],-int(const*den),modulus*den
 def compatible(rows,rhs):
  A=sp.Matrix(rows);B=sp.Matrix(rhs);HH=hermite_normal_form(A);assert HH.rows==HH.cols==len(rows);y=HH.inv()*B
  return all(z.q==1 for z in y)
 nr=len(supp);surv=[];nbase=0;nextra=0
 for b1 in range(3):
  for b2 in range((36-16*b1)//2+1):
   b4=36-16*b1-2*b2
   for Bc in range(0,b4+1,4):
    rows=base_rows+[[1,1,1,1,1,2,3,-3]+[0]*nr,[0,0,0,0,0,0,7,-1]+[0]*nr];rhs=base_rhs+[5-2*b1-b2+b4,10+7*Bc//4]
    if not compatible(rows,rhs):continue
    nbase+=1
    if Bc==0:surv.append((b1,b2,b4,Bc,None));continue
    for a in range(5):
     X=tuple(int(i in(a,6))for i in range(r));c,const=pcoeff(X);c[-1]-=1;const+=1
     cc,rr,mm=row_int(c,const,7);R=[x+[0]for x in rows]+[cc+[0]*nr+[-mm]];B=rhs+[rr];nextra+=1
     if compatible(R,B):surv.append((b1,b2,b4,Bc,a))
 return nbase,nextra,surv

