from fractions import Fraction as Q
from math import comb
# thresholds theta, b,a,lambda_F,lambda_B, rigorous upper base
# all parameters scaled by 10000; threshold direction L/R
rows=[('L',1,4,6550,4350,9700,9680,1750),
      ('L',1,3,6470,4397,9768,9750,1800),
      ('L',2,5,6098,4826,9780,9735,1842),
      ('R',1,2,5086,6198,9638,9585,1849),
      ('R',11,20,4878,6318,9730,9691,1828),
      ('R',3,5,4388,6986,9653,9590,1787),
      ('R',2,3,3746,7871,9537,9421,1707),
      ('R',3,4,3500,8410,9287,9101,1595)]

def check(row):
 side,r,s,bi,ai,lfi,lbi,Ci=row
 b,a,lf,lb=(Q(x,10000) for x in [bi,ai,lfi,lbi]); C=Q(Ci,1000);p=1-b
 assert 0<lb<=lf<=1 and 0<b<1 and 0<a<=1
 assert (a<=b if side=='L' else a>=b)
 assert (C*lf)**s * b**(s-r)*a**r >= 1
 beta=b*lf/lb;M=max(1,a/b); K=20
 assert beta*Q(K+2,K)<=1 and beta*Q(K+2,K+1)<=1
 assert lf*(1+max(comb(K+1,2)*beta**(K+1)*M**2,(K+1)*beta**(K+1)*M))<=1
 worst=Q(0);count=0
 for k in range(1,K+1):
  for c in (0,1):
   for t in (1,2):
    if t>k:continue
    d=k-t+1; v=b/d
    bad=p+v*p/(p+b/(d+1)); good=p
    for _ in range(6):good=p+v-v*v/(p+v+good)
    assert p<bad<=good and good**2<=p*p+2*p*v
    ub=min(1,bad/a);ug=min(1,good/a)**t;lam=lf if c else lb;m=k-c
    for j in range(m+1):
     types=[]
     for z in range(c+1):
      tn=t-z
      if not 0<=tn<=m:continue
      for i in range(tn+1):
       if i<=j and tn-i<=m-j:
        L=comb(j,i)*comb(m-j,tn-i)
        W=b**(k-t)*a**t*(lf/lb)**(j-i)*lf**i
        types.append((L*W,ub if t==2 and z else ug))
     assert types
     opts=[lam,Q(1)]+[lam/u for _,u in types if lam<=lam/u<=1]
     mass=min(sigma+sum(W*max(0,lam-sigma*u) for W,u in types) for sigma in opts)
     assert mass<=1,(row,k,c,t,j,float(mass))
     worst=max(worst,mass);count+=1
 print(side,r,s,'base',float(C),'worst',float(worst),'cases',count,flush=True)
for row in rows:check(row)
