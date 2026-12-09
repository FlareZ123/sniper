#!/usr/bin/env python3
"""Exact arithmetic for uniform quotient and thin-colour theorems (r=11).
Run with Python 3 and g++ from the sims directory."""
from exact_eleven_reduction_agent18 import *
from pathlib import Path
import subprocess, tempfile
def divisors(t):return [d for d in range(2,t+1) if t%d==0]
def uniformize(m,t):
 return m%t==0 and all(any(d%l==0 and comb(m//d-1,R//d)%l for l in primes if l<=d) for d in divisors(t))
def first(m,p,d):
 return next((k for k in range(1,p) if sum((-1)**l*comb(m//d,l)*pow(R-l*d,k-1,p) for l in range(R//d+1))%p==0),p)
def ordinary(m,p):
 c,j=divmod(m,p);N=comb(m,R)
 return p>R and 1<=j<R and 1<=c<p and N%p==0 and N%(p*p)!=0 and scalar_nr_through(m,p,p-2)
def rigid(m,p):
 c,j=divmod(m,p);return ordinary(m,p) and c+j<p and (j==1 or 2*j*m<p*(p-j))
def check(m,p,t,method):
 N=comb(m,R);c,j=divmod(m,p)
 assert N%p==0 and N%(p*p)!=0 and N%t==0 and m%t==0 and p>R and 1<=c<p and 1<=j<R
 assert all(first(m,p,d)==p for d in divisors(t)),(m,p,t)
 if method=='sparse':
  K=m//t+j-1;assert K<p-1 and scalar_nr_through(m,p,K)
 else:
  assert method=='weighted' and ordinary(m,p) and c+j<p
  assert j==1 or 2*j*m<t*p*(p-j)
  assert t*(p-j)*(c*pow(t,-1,p)%p)>m
def main2():
 large,res=main();rem=set(large)-{a for a,_,_ in res}
 with tempfile.TemporaryDirectory() as td:
  exe=str(Path(td)/'marginal')
  subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('exact_eleven_marginal_agent18.cpp')),'-o',exe],check=True)
  subprocess.run([exe,'7','154'],check=True)
  subprocess.run([exe,'5','330'],check=True)
 rows=[(25,23,5,'sparse'),(28,19,4,'sparse'),(40,31,5,'sparse'),(50,43,5,'sparse'),(100,97,5,'sparse'),(112,103,7,'sparse'),(128,41,4,'sparse'),(154,37,7,'sparse'),(175,43,7,'sparse'),(200,197,5,'sparse'),(210,19,2,'weighted'),(256,23,4,'weighted'),(280,137,7,'sparse'),(308,61,2,'weighted'),(324,19,2,'weighted'),(330,109,5,'sparse'),(392,389,7,'sparse')]
 for m,p,t,method in rows:
  assert m in rem;rem.remove(m)
  if (m,t) in [(154,7),(330,5)]:pass # exact marginal companion above
  elif t==2:assert roots2(m)==[m//2]
  else:assert uniformize(m,t),(m,t)
  check(m,p,t,method)
 print('17 further mixed exclusions',rows)
 for m,p,t in [(126,59,63),(144,47,16),(288,281,32),(352,349,32)]:
  assert m in rem;rem.remove(m)
  assert comb(m,R)%t==0 and uniformize(m,t) and rigid(m,p)
  assert m//t<p and min(first(m,p,d) for d in divisors(t))>=2*m//t
  assert (m//p)%t
  print('thin full quotient',m,p,t)
 m=176;t=16;assert m in rem;rem.remove(m)
 assert comb(m,R)%t==0 and uniformize(m,t)
 assert rigid(m,167) and m//t<167 and min(first(m,167,d) for d in (2,4))>=2*m//t and (m//167)%t
 assert rigid(m,29) and m//t<29 and min(first(m,29,d) for d in (4,8,16))>=2*m//t and (m//29)%4
 assert rem=={22}
 assert comb(22,11)==705432==8*3*7*13*17*19 and roots2(22)==[1,3,5,7,9,11]
 print('all noncentral r=11 sizes excluded; m=22 remains')
if __name__=='__main__':main2()
