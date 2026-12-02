from fractions import Fraction as F
from math import comb
from itertools import product

# Exact Bernstein certificate on 27 subcubes; degree 3 in each variable.
tau=F(559,1000)
a=F(1,4);h1=F(3,80);h2=F(9,320)
assert (2*a*h1+h2+2*a*a+2*h1*h1)/(a*a+a)==tau
coef={(0,0,0):F(1),(1,0,0):-tau,(0,1,0):-tau,(0,0,1):-tau,
      (2,2,0):tau**2,(2,0,2):tau**2,(0,2,2):tau**2,(3,3,3):-tau**3}
N=3
B={(j,k,i):sum(F(comb(k,h)*j**(k-h)*comb(i,h),N**k*comb(3,h))
                for h in range(min(k,i)+1))
   for j in range(N) for k in range(4) for i in range(4)}
low=F(100);count=0
for box in product(range(N),repeat=3):
    for idx in product(range(4),repeat=3):
        v=sum(c*B[box[0],k[0],idx[0]]*B[box[1],k[1],idx[1]]*B[box[2],k[2],idx[2]]
              for k,c in coef.items())
        low=min(low,v);count+=1
assert count==1728 and low==F(189855863,22781250000)>0
print('Bernstein PASS',count,'minimum',low)
# Full-law and terminal inequalities; exact rational majorants.
C=F(1307,8000);j=F(625,1732)
assert 433**2<3*250**2
def tail(w):
    assert 0<=j*w<20
    return j**4*w**3/(144*(1-j*w/20))
for k,x,y in [(1,F(15,4),F(29,10)),(2,F(239,50),F(91,25)),
              (3,F(21,4),F(397,100)),(4,F(551,100),F(417,100)),
              (10,F(599,100),F(229,50))]:
    z=C*(1+x)/(3*(1+x+x*x/3))-tail(x*x/(1+x)+x*x/(k*(k+x)))
    w=C*(1-F(5,12)*y*y/(1+y+y*y/3))/3-tail(y*(1+F(1,k)))
    assert z>0 and w>0
    print('k',k,'full',x,'terminal',y,'margins',z,w)
# Four-factor lower-envelope failure (not a physical counterexample).
x=F(7,10)
assert sum((-tau)**i*comb(4,i)*x**(i*i) for i in range(5))<0
