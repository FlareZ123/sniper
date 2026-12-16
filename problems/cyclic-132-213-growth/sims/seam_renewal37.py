"""Exact seam factorization of balanced reverse-layered cyclic permutations."""
from collections import Counter
from itertools import accumulate
from fractions import Fraction
from central_fibers37 import grow, balanced, cyclic, comps

# 0 means no singleton at the endpoint; 1=alpha,2=beta.
def pair(p):
 m=sum(p)//2; k=next(i+1 for i,s in enumerate(accumulate(p)) if s==m)
 return p[:k],p[k:][::-1]
def ep(a,b,left=True):
 i=0 if left else -1
 if sum(a)==1:return 3
 assert not (a[i]==b[i]==1)
 return 1 if a[i]==1 else 2 if b[i]==1 else 0

def seams(a,b):
 ac=set(accumulate(a));bc=set(accumulate(b));
 sa={s-1 for s,l in zip(accumulate(a),a) if l==2};sb={s-1 for s,l in zip(accumulate(b),b) if l==2}
 return sorted([(j,1) for j in bc&sa]+[(j,2) for j in ac&sb])

def cut(c,positions):
 out=[]; block=[]; s=0; positions=set(positions)
 for l in c:
  # Only singleton bridges or existing block boundaries may be cut.
  if s+1 in positions and l==2:
   block.append(1);out.append(tuple(block));block=[1];s+=2
  else:
   assert not any(i in positions for i in range(s+1,s+l))
   block.append(l);s+=l
  if s in positions:
   out.append(tuple(block));block=[]
 assert block
 out.append(tuple(block));return out

def split(a,b):
 sj=seams(a,b); pos=[j for j,c in sj];aa=cut(a,pos);bb=cut(b,pos)
 return list(zip(aa,bb)),[c for j,c in sj]

def merge(pieces,colors):
 a,b=map(list,pieces[0]);
 for (u,v),c in zip(pieces[1:],colors):
  u,v=list(u),list(v)
  if c==1:
   assert a[-1]==u[0]==1;a[-1]=2;u=u[1:]
  else:
   assert b[-1]==v[0]==1;b[-1]=2;v=v[1:]
  a.extend(u);b.extend(v)
 return tuple(a),tuple(b)

def convolution(a,b,n):return sum(a[i]*b[n-i] for i in range(1,n))

def enumerate_pairs(M):
 N=2*M
 S=[set() for _ in range(N+1)];S[1].add((1,));S[2].add((1,1))
 for n in range(1,N+1):
  for p in S[n]:
   for q in grow(p):
    k=sum(q)
    if k<=N:S[k].add(q)
 for n in range(2,N+1,2):
  # both orientations, with fixed point (1,1) counted only once
  yield {pair(p) for p in S[n]|{p[::-1] for p in S[n]} if balanced(p)}

def check(M=16):
 I=[0]*(M+1);L=I.copy();H=I.copy();B=I.copy();E=I.copy()
 types=Counter();piece_count=0;I[1]=L[1]=H[1]=1
 for m,P in enumerate(enumerate_pairs(M),1):
  B[m]=len(P);E[m]=sum(b[0]==1 for a,b in P)
  if m<=7:
   assert P=={(a,b) for a in comps(m) for b in comps(m) if cyclic(a+b[::-1])}
  for a,b in P:
   pieces,colors=split(a,b);assert merge(pieces,colors)==(a,b)
   assert all(not seams(u,v) and cyclic(u+v[::-1]) for u,v in pieces)
   assert all(sum(u)==sum(v) for u,v in pieces)
   piece_count+=len(pieces)
   if len(pieces)==1 and m>1:
    x,y=ep(a,b),ep(a,b,False);types[m,x,y]+=1
    I[m]+=1;L[m]+=x==2;H[m]+=x==2 and y in (1,2)
  assert all(types[m,x,y]==types[m,y,x] for x in range(3) for y in range(3))
  swap={0:0,1:2,2:1}
  assert all(types[m,x,y]==types[m,swap[x],swap[y]] for x in range(3) for y in range(3))
  assert E[m]==L[m]+convolution(H,E,m)
  assert B[m]==I[m]+2*convolution(L,E,m)
  print(m,B[m],E[m],I[m],L[m],H[m],flush=True)
 print('PASS pairs',sum(B),'pieces',piece_count)
 print('H:',H)
 for r in [Fraction(5,3),Fraction(17,10),Fraction(7,4),Fraction(25,14)]:
  print('R',r,'H(1/R) finite',float(sum(H[i]/r**i for i in range(1,M+1))))
 return I,L,H,B,E
if __name__=='__main__':
 import sys
 check(int(sys.argv[1]) if len(sys.argv)>1 else 16)
