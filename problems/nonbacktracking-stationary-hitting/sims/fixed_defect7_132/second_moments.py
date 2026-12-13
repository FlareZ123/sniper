from tangent import derivatives
from spectral7 import *
from math import gcd,lcm
from functools import reduce

def constants(w,H,b):
 r=len(w);x=[1/z for z in w];h=[sum(a in e for e in H)for a in range(r)];nb=[[j if i==a else i for i,j in H if a in(i,j)]for a in range(r)]
 A=[-1-2/b-r*x[a]/b+sum(w[c]for c in nb[a])for a in range(r)]
 B=[-1-w[a]+(r+1-3*w[a])/b+1/b**2-(1/b+w[a])*A[a]+sum(w[c]*(A[c]+w[a]+w[c])for c in nb[a])for a in range(r)]
 LM=sum(B)+r*r/b+r/b**2
 S2=sum(w[a]*(B[a]+(r+1+w[a])*A[a]+r*r+r*(1+w[a])+(1+w[a])**2)for a in range(r))
 W=sum(w);W2=sum(z*z for z in w);W3=sum(z**3 for z in w)
 R4=W*(r*r-1)+W/b**2+W2*(r+1)-W2/b+W3+2*r/b-r/b**2-r/b**3
 LQ=S2-R4
 M,Mb,Q,Qb,D=derivatives(w,H,b)
 aa=[D[i]*w[i]**2 for i in range(r)];K=b*LQ-Qb/Mb*LM
 return aa,K,LM,LQ

def lattice(aa,K,w):
 coeff=aa+[-sum(a/x for a,x in zip(aa,w))];den=lcm(*(x.denominator for x in coeff));g=reduce(gcd,(abs(int(x*den))for x in coeff));target=K*den
 return target.denominator==1 and (g==0 and target==0 or g!=0 and int(target)%g==0),F(g,den),target

