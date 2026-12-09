# Exact palette polynomials, with named special labels and anonymous blocks.
from math import prod
from collections import Counter

def coeff(n,E,W,s):
 c=Counter();x=[0]*n;adj=[[] for _ in range(n)]
 for i,j in E:adj[j].append((i,W.get((i,j),tuple(range(s)))))
 def rec(v,r):
  if v==n:c[r]+=1;return
  blocked={p[x[i]] if x[i]<s else x[i] for i,p in adj[v]}
  for t in range(s+r+1):
   if t not in blocked:x[v]=t;rec(v+1,r+(t==s+r))
 rec(0,0);return [c[r] for r in range(n+1)]
def expand(c):
 f=[1];a=[0]*len(c)
 for r,k in enumerate(c):
  for i,b in enumerate(f):a[i]+=k*b
  f=[-r*f[0]]+[f[i-1]-r*f[i] for i in range(1,len(f))]+[f[-1]]
 return a

def check8():
 E=[tuple(map(int,e)) for e in '01 03 06 12 14 23 27 35 37 45 46 47 57 67'.split()]
 W={e:(1,0,3,2) for e in [(2,3),(2,7),(4,6),(6,7)]}
 for e,want in [(None,[-40,-156,-180,-88,-16,0,0,0,0]),((3,5),[-176,-368,-300,-112,-16,0,0,0,0])]:
  es=[f for f in E if f!=e];c=coeff(8,es,{},4);d=coeff(8,es,W,4);diff=expand([b-a for a,b in zip(c,d)]);assert diff==want
  print('G8 deleted edge',e,'ordinary falling coefficients',c,'twist',d,'monomial diff',diff)

def check9():
 E=[tuple(map(int,e)) for e in '04 08 01 03 14 12 16 26 27 36 37 38 45 58 56 67'.split()]
 c=coeff(9,E,{},0);assert c==[0,0,0,0,63,281,319,129,20,1]
 E2=set();u,v=4,5
 for i,j in E:
  if (i,j)==(u,v):continue
  i=u if i==v else i;j=u if j==v else j
  i-=i>v;j-=j>v;E2.add(tuple(sorted((i,j))))
 d=coeff(8,sorted(E2),{},0);assert d==[0,0,0,1,18,59,49,13,1]
 print('G9 ordinary',c,'contract45',d)
 for q in range(4,14):
  p=sum(k*prod(q-i for i in range(r)) for r,k in enumerate(c));pe=sum(k*prod(q-i for i in range(r)) for r,k in enumerate(d));z=q-4
  assert (q-1)*pe-p==-q*(q-1)*(z+2)*(2*z**4+11*z**3+25*z**2+24*z+6)
 print('PASS polynomial identity (degree<=9, 10 points)')
if __name__=='__main__':check8();check9()
