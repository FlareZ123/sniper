"""Pure Fraction certificate for min internal degree seven, all original degrees."""
from fractions import Fraction as F
from itertools import product
rho=F(16651,73260);lam=F(19147,73260)
P=7;R=F(5,7);K=F(121,120);L=F(2,7)
weights=[F(2,k*(k+1))/(3*R) for k in range(2,7)]
# Rows for cumulative fundamental-cut counts N2..N6.
rows=[(F(34,5),0,0,0,0),(0,6,0,0,0),(F(14,11),F(14,11),F(32,11),0,0),(0,0,0,F(11,4),0),(0,0,0,0,F(13,6))]
y4=weights[2]/rows[2][2];ys=[(weights[0]-rows[2][0]*y4)/rows[0][0],(weights[1]-rows[2][1]*y4)/rows[1][1],y4,weights[3]/rows[3][3],weights[4]/rows[4][4]]
assert all(y>=0 for y in ys)
assert [sum(y*r[k] for y,r in zip(ys,rows)) for k in range(5)]==weights
Y=sum(ys)

def coeff(U):return max(F(0),(2+U+L)*K/3-1)/P+F(2,7)/(3*R)-rho

def intercept(U):return F(1,P)-(U+L)/3-F(2,7)/(3*R)+1+lam

a=coeff(F(1))+Y;b=intercept(F(1))-8*Y
assert a<0
Q=max(8,int((-b)//a)+1)
while a*Q+b>=0:Q+=1
assert a*Q+b<0
print('all q >=',Q,'slope',a,'intercept',b,'at threshold',a*Q+b)

def count_max(q):
 if q<=2*P+1:return F(0),(0,)*5
 caps=[max(0,(q-8-F(6,5))//rows[0][0]),max(0,(q-8-2)//6),max(0,(q-8)//rows[2][2]),max(0,(q-1-F(3*P,2))//rows[3][3]),max(0,(q-1-F(3*P,2))//rows[4][4])]
 caps=[min(c,max(0,q-2*P-1)) for c in caps]
 best=(F(0),(0,)*5)
 for x in product(*(range(c+1) for c in caps)):
  if tuple(sorted(x))!=x:continue
  # Each bound with RHS q-8 holds also when its N_r=0.
  if any(sum(a*b for a,b in zip(row,x))>q-8 for row in rows):continue
  val=sum(a*b for a,b in zip(weights,x))
  best=max(best,(val,x))
 return best

def small_bound(q):
 # Direct common-neighbor and edge-count chord, q=8,9.
 U=F(2)/(2+R*(2*P-q));xl=1/(1+F(q-2)*F(P-1,P-2));ell=2*xl/(1+xl)
 W=(U+ell)*(q-1)-U*ell*((P*q+1)//2)
 J=(W+2*F(q-1,P)/R)/3
 target=rho*(q-1)+1-(1-F(1,q)-rho+lam)
 return J-target

for q in range(8,Q):
 if q<=9:gap=small_bound(q);x=None
 else:
  U=min(F(1),F(q-1)/(q-1+R));cn=max(0,2*P-q)
  if cn:U=min(U,F(2)/(2+R*cn))
  val,x=count_max(q)
  gap=coeff(U)*q+intercept(U)+val-F(1,q)
 print('q',q,'upper gap',gap,'approx',float(gap),'cut counts',x)
 assert gap<0
print('PASS all orders and unbounded original degrees')
