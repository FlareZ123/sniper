#!/usr/bin/env python3
"""All-stem exact symbolic equality certificate for bounded branching tails."""
from fractions import Fraction
from math import factorial,comb,isqrt
from collections import defaultdict,Counter
from functools import lru_cache as C
import sympy as sp
import argparse,time
S=sp.Symbol('s')

@C(None)
def size(t):return 1+sum(map(size,t))
@C(None)
def forests(n,lo=1):
 if n==0:return ((),)
 return tuple((t,)+f for k in range(lo,n+1) for t in trees(k) for f in forests(n-k,k) if not f or k<size(f[0]) or t<=f[0])
@C(None)
def trees(n):return forests(n-1)
def name(t):return 'x' if not t else '('+','.join(map(name,t))+')'
def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 while len(c)>1 and c[-1]==0:c.pop()
 return tuple(c)
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 while len(c)>1 and c[-1]==0:c.pop()
 return tuple(c)
def scale(a,x):return tuple(v*x for v in a)
def xm(a,b):
 c=[(0,)]*(len(a)+len(b)-1)
 for i,p in enumerate(a):
  for j,q in enumerate(b):c[i+j]=add(c[i+j],mul(p,q))
 return tuple(c)

@C(None)
def hook(t):return size(t)*prod(hook(u) for u in t)
def prod(a):
 p=1
 for x in a:p*=x
 return p

def polyprod(fs):
 p=(1,)
 for f in fs:p=mul(p,f)
 return p

@C(None)
def Q_integer_tree(t):
 n=size(t);f=Q_integer(t);out=[(0,)]*(len(f)+1)
 for j,a in enumerate(f):
  b=tuple((n*c)//(j+1) for c in a)
  assert all(n*c==(j+1)*v for c,v in zip(a,b))
  out[0]=add(out[0],(0,)+b)
  out[j+1]=add(scale(a,n),(0,)+scale(b,-1))
 return tuple(out)

@C(None)
def Q_integer(H):
 p=((1,),);n=0
 for t in H:
  m=size(t);p=xm(p,Q_integer_tree(t));p=tuple(scale(a,comb(n+m,m)) for a in p);n+=m
 return p

@C(None)
def basis(m,j):return polyprod((i,1) for i in range(m+1) if i!=j)

def prepare(H):
 m=sum(map(size,H));q=Q_integer(H)
 out=[(0,)]*(m+1)
 for j,a in enumerate(q):
  p=basis(m,j)
  for k,c in enumerate(a):out[k]=add(out[k],scale(p,c))
 leading=out[-1];assert len(leading)==1 and leading[0]>0
 den=leading[0];L=factorial(m)//prod(hook(t) for t in H)
 assert den==factorial(m)*L
 assert all(len(p)<=m-k+1 for k,p in enumerate(out)),(H,out)
 return L,tuple(out),den

def shift(p,d):
 a=[0]*len(p)
 for i,v in enumerate(p):
  for j in range(i+1):a[j]+=v*comb(i,j)*d**(i-j)
 return tuple(a)

def t_mul(A,B):
 out=[(0,)]*(len(A)+len(B)-1)
 for i,p in enumerate(A):
  for j,q in enumerate(B):out[i+j]=add(out[i+j],mul(p,q))
 return tuple(out)

@C(None)
def shifted_rising(A,d):
 B=tuple(shift(p,d) for p in A)
 for j in range(d):B=t_mul(B,((j,1),(1,)))
 return B

def sub_scaled(p,q,den1,den2):return add(scale(p,den2),scale(q,-den1))
def evalp(p,s):
 v=0
 for c in p[::-1]:v=v*s+c
 return v

def int_roots(p):
 if len(p)==1:return []
 if len(p)==2:
  a,b=p
  return [-a//b] if (-a)%b==0 and -a//b>=1 else []
 if len(p)==3:
  c,b,a=p;D=b*b-4*a*c
  if D<0:return []
  d=isqrt(D)
  if d*d!=D:return []
  return list(set(k//(2*a) for k in (-b+d,-b-d) if k%(2*a)==0 and k//(2*a)>=1))
 return [int(r) for r in sp.Poly.from_list(p[::-1],S,domain='ZZ').ground_roots() if r.is_Integer and r>=1]

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--max-tail',type=int,default=13);args=ap.parse_args()
 groups=defaultdict(list);count=0
 for m in range(2,args.max_tail+1):
  for H in forests(m):
   if len(H)<2:continue
   L,A,D=prepare(H);groups[L].append((m,H,A,D));count+=1
  print('built tails through',m,'total',count,'label-count groups',len(groups),flush=True)
 stats=Counter();N=0;identical=0;possible=0
 start=time.monotonic()
 for L,group in groups.items():
  group.sort(key=lambda z:z[0],reverse=True)
  for i,(m,H,A,D) in enumerate(group):
   for m2,H2,A2,D2 in group[i+1:]:
    d=m-m2;B=shifted_rising(A2,d);N+=1
    assert len(B)==len(A)
    for k in range(m-1,-1,-1):
     p=sub_scaled(A[k],B[k],D,D2)
     if any(p):break
    else:
     identical+=1;print('IDENTICAL POLYNOMIAL FAMILY',m,H,m2,H2,flush=True);continue
    stats[m-k]+=1
    roots=int_roots(p)
    if roots:
     possible+=len(roots)
     for s in roots:
      if all(evalp(a,s)*D2==evalp(b,s)*D for a,b in zip(A,B)):
       print('COLLISION',s,[name(t) for t in H],s+d,[name(t) for t in H2],L,flush=True);raise SystemExit(1)
 print('PASS',count,'tail types;',N,'same-leading-coefficient pairs;',possible,'positive integral candidates;',identical,'identical families; first differing coefficient depths',sorted(stats.items()),'seconds',round(time.monotonic()-start,1),flush=True)
 assert not identical
if __name__=='__main__':main()
