#!/usr/bin/env python3
"""Exact modular rank certificate for the qutrit degree-four evaluation kernel."""
import itertools,random
P=109
Z=next(a for a in range(2,P) if pow(a,9,P)==1 and pow(a,3,P)!=1)
W=pow(Z,3,P)
V=list(itertools.product(range(3),repeat=2));idx={x:i for i,x in enumerate(V)}
D=9
add=lambda x,y:tuple((a+b)%3 for a,b in zip(x,y))
sub=lambda x,y:tuple((a-b)%3 for a,b in zip(x,y))
zero=(0,0)
exps=[(-2*v+3*((2*u*u*v)%3))%9 for u,v in V]
start=[pow(Z,e,P) for e in exps];startbar=[pow(Z,-e%9,P) for e in exps]
R=random.Random(310947)
def transform(a,b):
 for _ in range(6):
  q,r,s,t,h=[R.randrange(3) for i in range(5)]
  phase=[(q*u*u+r*u*v+s*v*v+t*u+h*v)%3 for u,v in V]
  a=[x*pow(W,e,P)%P for x,e in zip(a,phase)];b=[x*pow(W,-e%3,P)%P for x,e in zip(b,phase)]
  for ax in range(2):
   if R.randrange(2):
    def F(vec,sign):
     out=[]
     for x in V:
      val=0
      for j in range(3):
       y=list(x);y[ax]=j
       val+=vec[idx[tuple(y)]]*pow(W,sign*x[ax]*j%3,P)
      out.append(val%P)
     return out
    a,b=F(a,1),F(b,-1)
  while True:
   i,j,k,l=[R.randrange(3) for x in range(4)]
   if (i*l-j*k)%3:break
  m,n=R.randrange(3),R.randrange(3)
  perm=[idx[((i*u+j*v+m)%3,(k*u+l*v+n)%3)] for u,v in V]
  a=[a[x] for x in perm];b=[b[x] for x in perm]
 return a,b
def weight(ms):return tuple(sum(V[j][i] for j in ms)%3 for i in range(2))
M40=[m for m in itertools.combinations_with_replacement(range(D),4) if weight(m)==zero]
M31=[(m,i) for m in itertools.combinations_with_replacement(range(D),3) for i in range(D) if weight(m)==V[i]]
reps=[(0,0),(1,0),(0,1),(1,1),(1,2)]
plus=[[idx[add(c,d)] for d in reps] for c in V];minus=[[idx[sub(c,d)] for d in reps] for c in V]
def mul(v,m):
 out=1
 for i in m:out=out*v[i]%P
 return out
def evaluations(a,b):
 A=[[a[plus[c][i]]*a[minus[c][i]]%P for i in range(5)] for c in range(D)]
 B=[[b[plus[c][i]]*b[minus[c][i]]%P for i in range(5)] for c in range(D)]
 zero=[sum(A[c][i]*B[c][j] for c in range(D))%P for i in range(5) for j in range(5)]
 one=[sum(A[c][i]*B[c][j]*pow(W,V[c][0],P) for c in range(D))%P for i in range(5) for j in range(5)]
 m40=[mul(a,m) for m in M40];m31=[mul(a,m)*b[i]%P for m,i in M31]
 return zero,one,m40,m31
class Basis:
 def __init__(self,n):self.n=n;self.rows={}
 def add(self,v):
  for j in sorted(self.rows):
   f=v[j]
   if f:
    r=self.rows[j]
    v=[(a-f*b)%P for a,b in zip(v,r)]
  j=next((i for i,x in enumerate(v) if x),None)
  if j is not None:
   z=pow(v[j],-1,P);self.rows[j]=[z*x%P for x in v]
 def rank(self):return len(self.rows)
if __name__=='__main__':
 sizes=[25,25,len(M40),len(M31)];assert sizes==[25,25,55,165]
 bases=[Basis(n) for n in sizes]
 print('modulus,root',P,Z,'dimensions',sizes,flush=True)
 for i in range(350):
  a,b=transform(start,startbar)
  for bas,v in zip(bases,evaluations(a,b)):
   if bas.rank()<bas.n:bas.add(v)
  if i%25==24:print(i+1,[b.rank() for b in bases],flush=True)
  if all(b.rank()==b.n for b in bases):
   print('PASS at',i+1,flush=True);break
 else:raise AssertionError([b.rank() for b in bases])
