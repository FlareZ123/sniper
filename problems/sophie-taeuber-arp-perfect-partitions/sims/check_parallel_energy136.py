# Verify the integer-cleared local energy inequality on all small positive-area
# clipped rectangles. We check the stronger 256 E >=3 A max(y,y').
from itertools import product
import random

def energy2(v,w):
 x,y,c,p,k=v; X,Y,C,P,K=w
 return (y+Y-c-C)*C*C+(y+Y-p-P)*p*p+(x+X-c-C)*y*y+(x+X-p-P)*Y*Y+(c+C)*(y-c)**2+(p+P)*(Y-P)**2
V=[]
for x,y in product(range(1,6),repeat=2):
 for c,p in product(range(min(x,y)+1),repeat=2):
  k=2*x*y-c*c-p*p
  if k>0:V.append((x,y,c,p,k))
count=0
for v in V:
 for w in V:
  x,y,c,p,k=v;X,Y,C,P,K=w
  assert 128*energy2(v,w)>=3*min(k,K)*max(y,Y),(v,w)
  count+=1
rng=random.Random(136)
for i in range(250000):
 vs=[]
 for j in range(2):
  x,y=rng.randint(1,10**6),rng.randint(1,10**6)
  c,p=rng.randint(0,min(x,y)),rng.randint(0,min(x,y))
  k=2*x*y-c*c-p*p
  if not k: p=0;k=2*x*y-c*c
  vs.append((x,y,c,p,k))
 v,w=vs
 assert 128*energy2(v,w)>=3*min(v[4],w[4])*max(v[1],w[1])
 count+=1
print('PASS local energy inequalities',count)
