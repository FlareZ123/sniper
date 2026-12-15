"""Exact witnesses for the straddling-root terminal-mask theorem.
Enumerate nonstar Farey paths, four terminal sign types and all endpoint masks.
Only arithmetic checks of explicit first-jet certificates; the theorem is analytic.
"""
from itertools import product
import sys

def add(p,q): return tuple(x+y for x,y in zip(p,q))
def mul(s,p): return tuple(s*x for x in p)
def dot(p,q): return sum(x*y for x,y in zip(p,q))
def sub(p,q): return add(p,mul(-1,q))
def path(word):
 p,q=(1,0),(0,1);out=[]
 for kind in word:
  out.append((p,q,kind))
  if kind=='a':p=add(p,q)
  else:q=add(p,q)
 return out,p,q

def jet(word,a,b,kind,i,j):
 assert a[0]==b[1]==0
 states,p,q=path(word);v=(0,0)
 for P,Q,k in states:
  R=add(P,Q);d=dot(P,a)+dot(Q,b)
  if k=='a':v=add(v,mul(dot(R,a)**3-d**3,Q))
  else:v=add(v,mul(d**3-dot(R,b)**3,P))
 d=dot(p,a)+dot(q,b);r=add(p,q)
 z=dot(r,a if kind in ('a','++') else b)
 if kind=='a':w=mul(-i*d**3+j*z**3,q)
 elif kind=='b':w=mul(i*d**3-j*z**3,p)
 elif kind=='++':w=sub(mul(i*d**3,p),mul(z**3,add(p,mul(1-j,q))))
 else:w=add(mul(-i*d**3,q),mul(z**3,add(q,mul(1-j,p))))
 return add(v,w)

def check(word):
 states,p,q=path(word)
 if not(p[1] and q[0]):return 0
 n=0
 for kind,i in product(('a','b','++','--'),(0,1)):
  a,b=((0,1),(0,0)) if kind=='++' and i==1 else ((0,0),(1,0))
  assert jet(word,a,b,kind,i,1)!=(0,0),(word,kind,i,'zero residual')
  n+=1
 for kind in ('a','b','++','--'):
  a,b=((0,0),(1,0)) if kind in ('a','++') else ((0,1),(0,0))
  assert jet(word,a,b,kind,0,0)!=(0,0),(word,kind,'singleton')
  n+=1
 a,b=(0,q[0]),(-p[1],0)
 assert p[1]*q[0]>0 and dot(p,a)+dot(q,b)==0
 for kind in ('a','b','++','--'):
  J=jet(word,a,b,kind,1,1)
  if kind in ('a','b'):assert dot(J,a)>0
  elif kind=='++':assert dot(J,a)<0
  else:assert dot(J,mul(-1,b))<0
  n+=1
 return n

if __name__=='__main__':
 N=int(sys.argv[1]) if len(sys.argv)>1 else 12
 total=words=0
 for k in range(2,N+1):
  count=0
  for word in product('ab',repeat=k):
   if 'a' not in word or 'b' not in word:continue
   count+=check(word);words+=1
  total+=count
  print('updates',k,'checks',count,flush=True)
 print('PASS',words,'nonstar paths',total,'exact terminal jet checks')
