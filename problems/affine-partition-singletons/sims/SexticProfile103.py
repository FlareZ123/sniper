#!/usr/bin/env python3
"""Verify the unique nonsplit maxdistinct>=3 sextic and the <=2-root conic.
Pass the four census log files as arguments to check aggregate counts too.
Standard library only, exact F17 arithmetic.
"""
from itertools import product
import sys,re
p=17;N=6;deg=11;free=17-(deg+1)
inv=lambda x:pow(int(x)%17,-1,17)
def powers(e):
 s=[6]+[0]*deg
 for j in range(1,deg+1):
  s[j]=(sum((-1)**(i-1)*e[i]*s[j-i] for i in range(1,min(6,j-1)+1))+((-1)**(j-1)*j*e[j] if j<=6 else 0))%17
 return s
D=list(range(free,17))
A=[[pow(t,j,p) for t in D]+[int(j==k) for k in range(deg+1)] for j in range(deg+1)]
for j in range(deg+1):
 k=next(k for k in range(j,deg+1) if A[k][j]);A[j],A[k]=A[k],A[j];A[j]=[x*inv(A[j][j])%17 for x in A[j]]
 for k in range(deg+1):
  if k!=j:
   a=A[k][j];A[k]=[(x-a*y)%17 for x,y in zip(A[k],A[j])]
A=[row[deg+1:] for row in A]
C=[[(-sum(row[j]*pow(t,j,p) for j in range(deg+1)))%p for t in range(free)] for row in A]
def profiles(e,cap=7):
 rhs=powers(e);b=[sum(x*y for x,y in zip(row,rhs))%17 for row in A]
 for u in product(range(cap+1),repeat=free):
  if sum(u)>23:continue
  rem=tuple((a+sum(x*y for x,y in zip(row,u)))%17 for a,row in zip(b,C))
  if max(rem)>cap or sum(u)+sum(rem)!=23:continue
  yield u+rem
exception=[11,0,4,0,0,0,0,9,0,5,0,4,0,0,0,0,0,0,13,1,1,6,1,8,0]
if len(sys.argv)>1:
 counts=[0]*8;bad=[];covered=[]
 for path in sys.argv[1:]:
  s=open(path).read()
  lines=re.findall(r'through (\d+) counts ([\d ]+) bad (\d+)',s)
  assert lines
  covered.extend(int(i) for i,_,_ in lines)
  c=list(map(int,lines[-1][1].split()))
  counts=[a+b for a,b in zip(counts,c)]
  bad.extend(list(map(int,t.split())) for t in re.findall(r'NONSPLIT dirs \d+ coeff ([\d ]+)',s))
 assert sorted(covered)==list(range(282))
 assert counts==[1472322,36697917,41091227,2876594,2876466,1618738,1618738,293339]
 assert bad==[exception]
 print('PASS exact census counts and exceptional tensor',counts)
a=[];s=0
for j in range(2,7):a.append(exception[s:s+j+1]);s+=j+1
e=[1,0]+[sum(v)%17 for v in a]
assert e==[1,0,15,0,1,0,13]
assert not list(profiles(e))
print('PASS exceptional nonsplit direction m=1, no mass23 profile')
# Every binary quadratic square-valued on all 18 rational directions is a square.
sq={x*x%17 for x in range(17)}
squares={(x*x%17,2*x*y%17,y*y%17) for x in range(17) for y in range(17)}
ok={(a,b,c) for a,b,c in product(range(17),repeat=3)
    if c in sq and all((a+b*t+c*t*t)%17 in sq for t in range(17))}
assert ok==squares and len(ok)==145
assert 3 not in sq
# P=(s^2-3)^3: every nonsquare is equivalent to 3 by square scaling.
assert not list(profiles([1,0,8,0,10,0,7]))
print('PASS 4913 quadratic coefficients; nonsplit repeated conic no mass23 profile')
