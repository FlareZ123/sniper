from fractions import Fraction as F
from itertools import product

def cell(g,Q,Z,U,V):
 zlo=F(Z,g);zhi=F(Z+1,g);ulo=F(U,g);uhi=F(U+1,g);vlo=F(V,g);vhi=F(V+1,g);jlo=1-zhi
 Ahi=1+uhi+vhi
 nlo=1+zlo+ulo+vlo
 Blo=max(1+ulo,zlo+vlo)
 blo=min(1+ulo,zlo+vlo)
 ml=min(U,V);mh=ml+1;kl=min(g-Z-1,V);kh=min(g-Z,V+1)
 fs=[F(1)]*(2*g)
 for h in range(kl):fs[h]*=1+(zlo+F(h,g))/Ahi
 for h in range(kh,g):fs[h]*=1+nlo/F(h+1,g)
 for h in range(ml):fs[h]*=(Blo+F(h,g))/Ahi
 for h in range(ml,mh):fs[h]*=min(F(1),(Blo+F(h,g))/Ahi)
 for h in range(mh,int(blo*g)):fs[h]*=1+Blo/F(h+1,g)
 for h in range(ml):fs[h]*=max(F(1),min(1+F(h,g)-F(1,Q),ulo+vlo-F(h+1,g))/F(h+1,g))
 for h in range(kl):fs[h]*=max(F(1),min(zlo+F(h,g)-F(1,Q),jlo+ulo+vlo-F(h+1,g))/F(h+1,g))
 f=F(1);neg=F(1)
 for x in fs:
  f*=x
  if x<1:neg*=x
 return f,neg

def test(g=20,Q=40):
 assert Q%g==0
 def target(q):return 48*(2*q+1)*(3*q)**5
 L=Q//g
 count=0
 for Z,U,V in product(range(g),repeat=3):
  f,n=cell(g,Q,Z,U,V)
  assert f**L*n>=target(Q+g-1),(Z,U,V,'base')
  assert f*target(Q+g-1)>=target(Q+2*g-1),(Z,U,V,'growth')
  count+=1
 print('PASS',count,'exact rational cells, both inequalities')
if __name__=='__main__':test()
