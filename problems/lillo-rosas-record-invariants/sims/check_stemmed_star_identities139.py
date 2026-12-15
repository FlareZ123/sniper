#!/usr/bin/env python3
"""Integer polynomial checks for the stemmed-star reconstruction identities."""
from math import comb

def mul(p,q):
 c=[0]*(len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):c[i+j]+=a*b
 return c

def H(s,r):return [comb(s+j-1,j) for j in range(r+1)]
def power1minus(s):return [(-1)**j*comb(s,j) for j in range(s+1)]
def Q(s,r):
 out=[0]*s
 for i in range(s):
  for j in range(i+1):out[j]+=comb(r+i,i)*(-1)**j*comb(i,j)
 return out

def check(s,r):
 h=H(s,r);q=Q(s,r);lhs=mul(power1minus(s),h)
 assert lhs==[1]+[0]*r+[-a for a in q],(s,r)
 mob=[0]*(r+1)
 for j in range(r+1):
  for i,c in enumerate(power1minus(r-j)):mob[i]+=comb(s+r,j)*c*(-1)**(r-j)
 assert mob==h[::-1]
 numer=mul(h[::-1],[(-1)**s*c for c in power1minus(s)])
 expected=[0]*(s+r+1);expected[-1]=1
 for j in range(s):
  for i,c in enumerate(power1minus(j)):expected[i]-=comb(s+r,j)*c*(-1)**j
 assert numer==expected
 assert q[-1]==(-1)**(s-1)*comb(r+s-1,s-1)
 assert sum(h)==comb(s+r,r)

def main():
 count=0
 for s in range(2,31):
  for r in range(2,61):check(s,r);count+=1
 print('PASS',count,'exact Mobius, tail and root-boundary identities',flush=True)
if __name__=='__main__':main()
