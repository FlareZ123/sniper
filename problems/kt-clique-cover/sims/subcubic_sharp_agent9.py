from fractions import Fraction as F
from math import comb
A=F(141421356,10**8); C=F(3,2)/A; beta=F(39,40); eta=F(9999,10000)
assert A*A<2<(A+F(1,10**8))**2
assert C*C<A
B=[]
B.append(('trianglefree cubic',1/A+1/A**4))
B.append(('trianglefree path-cycle',None))
assert F(5)**3/(A**15)<beta**5
assert F(5)<(A*eta)**5
assert 1/A<beta and 1/A<eta
B.append(('one edge triangle adjacent triangle',2/A**3+1/A**4))
B.append(('one edge triangle adjacent nontriangle',2/A**3+C/A**4))
assert F(27,32)<beta and F(27,32)<eta**10
for p in range(3):
 B.append((f'two edge triangle {p}', C**p/A**3+(p*C**(p-1)+(2-p)*C**(p+2))/A**4))
for p in range(4):
 B.append((f'three edge triangle {p}', (p*C**(p-1)+(3-p)*C**(p+2))/A**4+1/A**6))
B.append(('diamond zero',3/A**4))
B.append(('diamond one',2*C/A**4+C**2/A**5+1/A**5))
B.append(('diamond same',2/A**4+C**2/A**5))
B.append(('diamond distinct p<=1',2*C/A**4+C**4/A**6+2*C**2/A**6))
B.append(('diamond distinct p=2',2*C**2/A**4+3/A**6))
for tag,b in B:
 if b is not None:assert b<beta,(tag,float(b));print(tag,float(b))
assert beta<eta**228
# clean sampler
alpha=F(16,17);a=F(129,100);q=F(1,24);e=q
assert 2*((1-q)*(1-e))**2>a*a
assert 2*q*q>0 and q*q>2*F(1,34)**2
assert 2*e/(3*(1-e))>F(1,35)
assert F(4,3)*(F(7,8)**4)<alpha**4 and F(3,4)<alpha**4
C4=max(35**4*F(4,3)/a,34**4*F(3,4)*a)
assert C4/a**57<alpha**4
# m>=20000; check in blocks of 57: if j=floor(m/57), m+1<=57(j+1)
j=20000//57
assert 3*(57*(j+1))**2*alpha**j<1
assert alpha*F(j+2,j+1)**2<1
# high ratio exact certificate
assert 5**22>6*22*4**22 and 9**5>10*5*4**5
# for t>=22 (5/4)^t / t increasing, for a>=9 a^t/(a+1) increasing
assert F(5,4)>F(23,22) and F(9,4)>F(6,5)
def P(n,t):a,b=divmod(n,t);return a**(t-b)*(a+1)**b
bad=[];total=0
for t in range(5,22):
 for n in range(5*t,9*t):
  total+=1;Q=P(n,t);I=comb(n,t)
  ok=False
  for x,y in [(4,5),(9,10),(7,8),(3,4),(2,3)]:
   N=Q*x//y;z=F(N,4**t);term=F(1);ss=term
   for j in range(1,33):
    term*=z/j;ss+=term
    if (Q-N)*ss>I:ok=True;break
   if ok:break
  if not ok:bad.append((n,t))
print('high ratio tests',total,'pass',total-len(bad),'residual',bad)
assert bad==[(25,5),(26,5),(27,5),(28,5),(30,6),(31,6),(32,6),(33,6),(35,7),(36,7),(37,7),(40,8),(41,8),(45,9),(46,9),(50,10)]
print('All exact tests passed.')
