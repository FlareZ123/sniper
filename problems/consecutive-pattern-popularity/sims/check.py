#!/usr/bin/env python3
import itertools,math
from fractions import Fraction
import numpy as np
from spectral import Op,CLASSES,P,estimate,brute
def rankpat(x):
 return ''.join(str(1+sum(y<z for y in x)) for z in x)
def avg_weight(i,j,k,w):
 a=(i,j,k);ans=[]
 for p in itertools.permutations(range(3)):
  if all(a[p[t]]<=a[p[t+1]] for t in (0,1)):
   ranks=[0]*3
   for t,e in enumerate(p):ranks[e]=t+1
   ans.append(w[P.index(''.join(map(str,ranks)))])
 return sum(ans)/len(ans)
def check_op():
 rng=np.random.default_rng(128);count=0
 for N in range(2,7):
  for trial in range(8):
   f=rng.normal(size=(N,N));g=rng.normal(size=(N,N));w=tuple(rng.uniform(0,2,size=6))
   a=np.array([[sum(avg_weight(i,j,k,w)*f[j,k] for k in range(N))/N for j in range(N)]for i in range(N)])
   op=Op(N);b=op.apply(f,w);assert np.max(np.abs(a-b))<1e-12
   assert abs(np.sum(g*b)-np.sum(f*op.adjoint(g,w)))<1e-11
   count+=1
 print('Galerkin operator/adjoint checks:',count)
def cycle_counts(m,cls):
 a=set(CLASSES[cls].split());c=0
 for p in itertools.permutations(range(m)):
  if all(rankpat((p[i-2],p[i-1],p[i])) in a for i in range(m)):c+=1
 return c
def coefficient_checks():
 for cls in (12,13,14,15,19,20):
  traces={j:Fraction(cycle_counts(2*j,cls),math.factorial(2*j)) for j in range(2,5)}
  d=[Fraction(1),Fraction(0)]
  for j in range(2,5):d.append(-sum(traces[k]*d[j-k] for k in range(2,j+1))/j)
  print('class',cls,'traces',traces,'det2 coefficients',d)
def check_exact():
 for N in (64,128,256):
  l,p,_,_=estimate(N,12);err=max(abs(l-2/math.pi),abs(p[-1]-4/math.pi**2))
  assert err<1/N
  l,p,_,_=estimate(N,19);assert abs(l-3*math.sqrt(3)/(2*math.pi))<1/N;assert abs(p[-1]-(math.sqrt(3)/math.pi-1/3))<1/N
 print('closed-form checks: 6 finite sections')
 print('Class10 n=4..9 exact:')
 for n in range(4,10):print(n,brute(n,10))
if __name__=='__main__':
 check_op();coefficient_checks();check_exact()
