#!/usr/bin/env python3
"""Finite exact wrap-clique certificate for E < proposed minimum.
Floating-point LP supplies candidate Farkas supports only; every accepted
contradiction is reconstructed and checked using rational arithmetic.
Non-Farkas leaves are exported to Lean for exact integer arithmetic.
"""
from itertools import product
from fractions import Fraction
from math import gcd
import numpy as np
from scipy.optimize import linprog
import sys

# Quotient norm <=49: component bounds imply |a|<=4, |b|<=1,
# and |80c|<=49+5*4+112=181, hence |c|<=2.
zero=(0,0,0)
def norm(p):
 a,b,c=p;T=(10*a,32*b,5*a+112*b+80*c)
 return max(sum(max(x,0) for x in T),sum(max(-x,0) for x in T))
S={p for p in product(range(-4,5),range(-1,2),range(-2,3)) if norm(p)<=49}
assert len(S)==15
nonU=lambda p:p[1:]!=zero[1:]
nonV=lambda p:(p[0],2*p[0]+2*p[1]+p[2])!=(0,0)
def diff(x,y):return tuple(a-b for a,b in zip(x,y))
cliques=[(zero,x,y) for x,y in product(sorted(S-{zero}),repeat=2) if x<y and diff(x,y) in S and (nonU(x) or nonU(y))]
assert len(cliques)==12
# Every non-U clique through zero extends to one listed triangle, and none
# of these triangles can be extended to four points.
for x in S-{zero}:
 if nonU(x):assert any(x in t for t in cliques)
for t in cliques:
 assert not any(all(diff(x,y) in S for y in t) for x in S-set(t))
patterns=sorted({(zero,)+p for c in cliques for p in product(c,repeat=5) if any(map(nonU,p)) and any(map(nonV,p))})
assert len(patterns)==2346

names=['J','D','E','A','B','C','a3','a4','a5','a6','b1','b2','b5','b6'];n=len(names)
class Aff:
 def __init__(self,v=None,k=0):self.v=tuple(v) if v is not None else (0,)*n;self.k=k
 def __add__(self,x):x=lift(x);return Aff((a+b for a,b in zip(self.v,x.v)),self.k+x.k)
 __radd__=__add__
 def __neg__(self):return Aff((-a for a in self.v),-self.k)
 def __sub__(self,x):return self+-lift(x)
 def __rsub__(self,x):return lift(x)+-self
 def __mul__(self,c):assert isinstance(c,int);return Aff((c*a for a in self.v),c*self.k)
 __rmul__=__mul__
def lift(x):return x if isinstance(x,Aff) else Aff(k=x)
J,D,E,A,B,C,a3,a4,a5,a6,b1,b2,b5,b6=[Aff((int(i==j) for i in range(n))) for j in range(n)]
alpha=[A,lift(0),a3,a4,a5,a6];beta=[b1,b2,B,lift(0),b5,b6]
m=80*J+7;d=2*m
# x<=0 canonicalized to integer coefficient row v*x<=b.
def le(x):
 x=lift(x);g=gcd(*x.v)
 if g==0:return ((0,)*n,-1 if x.k>0 else 0)
 return (tuple(a//g for a in x.v),(-x.k)//g)
def eq(x):return [le(x),le(-x)]
base=[le(125-J),le(4*J+8-29*D),le(29*D-4*J-36),le(E-45*J-29*D-11)]

def constraints(p):
 rows=list(base);W=[]
 for l,((x,y,z),a,b) in enumerate(zip(p,alpha,beta)):
  w=[32*(A-a)-1+x*d,2*a-1,10*(B-b)-1+(y-p[2][1])*d,2*b-1,C+a+7*b+z*m]
  w+=[E-1-sum(w)];W.append(w)
  for h,v in enumerate(w):
   if h==l:rows+=eq(v+1)
   else:rows.append(le(-v))
 return rows,W

def repair(W,ls,src,carry,c):
 # Exactly five choices of large source slack. A large carry hit forces
 # its own mixed count zero and low carry residue zero, so a shared hit
 # (positive carry slack) cannot also have large source slack.
 pats=[(),(ls[0],),(ls[1],),(ls[2],),(ls[1],ls[2])]
 for p in pats:
  rows=[le(c-W[l][src]) if l in p else le(W[l][src]-c+1) for l in ls]
  if len(p)==2:rows+=eq(carry[p[0]]-carry[p[1]])
  yield rows

# Exact rational support reconstruction. No acceptance on an LP verdict.
def cert_support(A,b,s):
 k=len(s)
 if not k:return False
 M=[[Fraction(row[i]) for i in s]+[Fraction(0)] for row in zip(*A)]
 M.append([Fraction(1)]*k+[Fraction(1)])
 p=0;cols=[]
 for c in range(k):
  r=next((r for r in range(p,len(M)) if M[r][c]),None)
  if r is None:continue
  M[p],M[r]=M[r],M[p];z=M[p][c];M[p]=[x/z for x in M[p]]
  for r in range(len(M)):
   if r==p or not M[r][c]:continue
   z=M[r][c];M[r]=[a-z*q for a,q in zip(M[r],M[p])]
  cols.append(c);p+=1
 if any(not any(row[:-1]) and row[-1] for row in M) or p!=k:return False
 y=[Fraction(0)]*k
 for r,c in enumerate(cols):y[c]=M[r][-1]
 return (all(z>=0 for z in y) and sum(y)==1 and all(sum(y[t]*A[i][c] for t,i in enumerate(s))==0 for c in range(n)) and sum(y[t]*b[i] for t,i in enumerate(s))<0)

calls=0;accepted=0

def contradiction(rows):
 global calls,accepted
 calls+=1
 if any(not any(a) and b<0 for a,b in rows):accepted+=1;return True
 rows=sorted(set((a,b) for a,b in rows if any(a)))
 A=[a for a,b in rows];b=[b for a,b in rows]
 mat=np.vstack([np.asarray(A,dtype=float).T,np.ones(len(A))])
 res=linprog(np.asarray(b,dtype=float),A_eq=mat,b_eq=np.r_[np.zeros(n),1.],bounds=(0,None),method='highs')
 if not res.success or res.fun>=-1e-8:return False
 s=[i for i,y in enumerate(res.x) if y>1e-9]
 if not cert_support(A,b,s):return False
 accepted+=1;return True

def leanrow(row):
 a,b=row;terms=[f'({c} : Int) * {v}' for c,v in zip(a,names) if c]
 return (' + '.join(terms) or '(0 : Int)')+f' <= ({b} : Int)'

def main():
 start=int(sys.argv[1]) if len(sys.argv)>1 else 0;stop=int(sys.argv[2]) if len(sys.argv)>2 else len(patterns)
 outname=f'WrapCliqueIndependent_{start}_{stop}.lean';resid=0;surv_base=0;surv_U=0
 with open(outname,'w') as out:
  out.write('import Std.Tactic\nset_option maxHeartbeats 0\nset_option maxRecDepth 10000\nset_option linter.unusedVariables false\n')
  for pi in range(start,min(stop,len(patterns))):
   p=patterns[pi];rows,W=constraints(p)
   if contradiction(rows):continue
   surv_base+=1
   for ui,U in enumerate(repair(W,(1,4,5),0,alpha,32)):
    if contradiction(rows+U):continue
    surv_U+=1
    for vi,V in enumerate(repair(W,(3,4,5),2,beta,10)):
     final=rows+U+V
     if contradiction(final):continue
     resid+=1
     out.write(f'\n-- pattern {pi}: {p}; repair cases {ui},{vi}\n')
     out.write(f'theorem check_{pi}_{ui}_{vi} ({" ".join(names)} : Int) ')
     for k,row in enumerate(sorted(set(final))):out.write(f'(h{k} : {leanrow(row)}) ')
     out.write(': False := by\n  have ha : 29*a6 <= 576*J+50 := by omega\n  have hb : a6+D <= 20*J+2 := by omega\n  omega\n')
  print(start,stop,'calls',calls,'exact contradictions',accepted,'base survivors',surv_base,'U survivors',surv_U,'Lean leaves',resid,flush=True)
if __name__=='__main__':main()
