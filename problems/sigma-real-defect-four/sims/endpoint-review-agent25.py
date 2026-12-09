#!/usr/bin/env python3
"""Independent integer companion-matrix check of the four-cover endpoints."""
from itertools import product
from fractions import Fraction as F
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c
def add(*ps):
 a=[0]*max(map(len,ps))
 for p in ps:
  for i,x in enumerate(p):a[i]+=x
 return a
def scale(a,b):return [b*x for x in a]
def matmul(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def trace_powers(q,n):
 d=len(q)-1;assert q[-1]==1
 C=[[int(i==j+1) if j<d-1 else -q[i] for j in range(d)] for i in range(d)]
 M=[[int(i==j) for j in range(d)] for i in range(d)]
 out=[]
 for _ in range(n+1):
  out.append(sum(M[i][i] for i in range(d)));M=matmul(M,C)
 return out
def psd3(t):
 a,b,c,d,e=t
 return min(a,c,e,a*c-b*b,a*e-c*c,c*e-d*d,a*c*e+2*b*c*d-a*d*d-e*b*b-c*c*c)>=0
def trvec(poly,tr):return [sum(c*tr[i+j] for i,c in enumerate(poly)) for j in range(5)]
def verify_2k2():
 count=corners=0;bad=set()
 for da in (2,3):
  for db in range(1,32):
   for dc in range(db,32):
    a,b,c=[-da,1],[-db,1],[-dc,1]
    A=add(mul(b,c),[0,-1])
    for t in range(1,min(da,db)+1):
     for s in range(1,min(da,dc)+1):
      B=add(mul(a,c),[-s]);C=add(mul(a,b),[-t])
      for w in range(max(0,t+s-da),min(t,s)+1):
       if (t,s,w)==(1,1,1):continue
       count+=1
       q=add(mul(a,A),scale(c,-t),scale(b,-s),[-w]);tr=trace_powers(q,9)
       vectors=[trvec(mul(A,V),tr) for V in [mul([0,1],A),add(B,c),add(C,b),add(B,C,a,b,c,[3])]]
       for i,j,m in product([0,t-w],[0,s-w],[0,w]):
        corners+=1
        h=[sum(k*v[l] for k,v in zip([1,i,j,m],vectors)) for l in range(5)]
        if not psd3(h):bad.add((da,db,dc,t,s,w,i,j,m))
 assert count==7529 and corners==60232,(count,corners)
 assert bad=={(2,1,2,1,1,0,0,1,0),(2,1,2,1,2,1,0,1,0)},bad
 print('2K2:',count,'parameter tuples;',corners,'corners; exactly two expected failures',sorted(bad))
def bound_eval(p,l,h):
 lo=hi=F(0)
 for i,c in enumerate(p):
  a,b=c*l**i,c*h**i;lo+=min(a,b);hi+=max(a,b)
 return lo,hi
def verify_P4():
 rows=[(1,1,2,1),(1,2,2,1),(2,1,1,1),(2,2,1,1),(1,1,3,1),(3,1,1,1),(2,1,2,2)]
 for da,db,dc,t in rows:
  a,b,c=[-da,1],[-db,1],[-dc,1]
  A=add(mul(b,c),[0,-1]);B=add(mul(a,c),[-t]);C=add(mul(a,b),[0,-1]);q=add(mul(b,B),scale(mul([0,1],add(a,c)),-1))
  S1=add(mul([0,1],A),scale(add(C,b),t));S2=add(S1,scale(add(B,a,[1]),t))
  l,h=(F(165,1000),F(166,1000)) if q==[-1,7,-6,1] else (F(238,1000),F(239,1000))
  assert sum(v*l**i for i,v in enumerate(q))<0<sum(v*h**i for i,v in enumerate(q))
  for S in [S1,S2]:
   lo,hi=bound_eval(S,l,h)
   if (da,db,dc,t)==(1,1,2,1) and S==S1:assert hi<0
   else:assert lo>0,(da,db,dc,t,S,lo)
  print('P4:',(da,db,dc,t),'q,S1,S2',q,S1,S2)
 p=[1,-10,20,-9,1];values=[sum(c*r**i for i,c in enumerate(p)) for r in (F(0),F(1,4),F(1),F(3),F(6))]
 assert all((-1)**i*v>0 for i,v in enumerate(values));print('P4 double exception signs:',values)
if __name__=='__main__':verify_P4();verify_2k2()
