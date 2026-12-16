#!/usr/bin/env python3
"""Necessary cross-direction Fourier constraints, q=32 shear positive saturation.
Pass the --all output of modelii_profiles2_30.py as a file argument.
For k=64, the four surviving profiles are printed, with quotient Walsh inputs.
"""
import collections,ast,functools,sys
q=32;m=16
# GF(32) = GF(2)[X]/(X^5+X^2+1)
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&q:a^=37
 return c
def powf(x,n):
 r=1
 while n:
  if n&1:r=mul(r,x)
  x=mul(x,x);n>>=1
 return r
def tr(x):
 y=x
 for _ in range(4):x=mul(x,x);y^=x
 assert y in (0,1)
 return y
A=list(range(2,q))
inv={a:powf(a,30) for a in range(1,q)}
cat={a:(tr(a),tr(inv[a])) for a in A}
CAT=collections.Counter(cat.values())
def sums(n):return range(-n,n+1,4)
@functools.lru_cache(None)
def generic(p):
 W,G,r,u,v=p
 return {r*x+(r+1)*y for x in sums(u) for y in sums(v)} & {r*x+(r+1)*y for x in sums(m-u) for y in sums(m-v)}
@functools.lru_cache(None)
def tan(p):
 W,G,r,n=p
 return {r*x for x in sums(n)} & {r*x for x in sums(q-n)}
def fit(t1,t2,ls):
 C=tuple(CAT);caps=tuple(CAT[c] for c in C)
 @functools.lru_cache(None)
 def rec(i,left):
  if i==len(ls):return not any(left)
  n,p=ls[i];s=generic(p)
  allowed=[j for j,(b,c) in enumerate(C) if (not b or s&tan(t1)) and (not c or s&tan(t2))]
  def r(j,n,left):
   if j==len(allowed):return not n and rec(i+1,tuple(left))
   a=allowed[j]
   for k in range(min(n,left[a])+1):
    z=list(left);z[a]-=k
    if r(j+1,n-k,z):return True
   return False
  return r(0,n,list(left))
 return rec(0,caps)
def parse(line):
 t=line.split('tang ')[1];s,p=t.split(' special ');s1,s2=s.split(') (')
 t1=ast.literal_eval(s1+')');t2=ast.literal_eval('('+s2)
 p1,p=p.split(' profiles ');sp=ast.literal_eval(p1)
 ls=ast.literal_eval(p.split(' hist ')[0])
 return t1,t2,sp,ls
if __name__=='__main__':
 print('categories',CAT)
 for i,l in enumerate(x for x in open(sys.argv[1]) if x.startswith('survivor')):
  k=int(l.split()[2]);t1,t2,sp,ls=parse(l)
  if sp[2]%2:continue # this version addresses positive saturation only
  if not fit(t1,t2,ls):continue
  C=collections.Counter({k:1});C[sp[0]-sp[1]-m]+=1
  for n,p in ls:C[p[0]-p[1]-m]+=n
  if C[-k]:continue
  L=C[k]
  assert all(v%L==0 for v in C.values())
  spec=[k]+[x for x,v in sorted(C.items()) if x!=k for j in range(v//L)]
  print('survivor',i,t1,t2,sp,ls)
  print('walsh',len(spec),2,min(q-t1[3],q-t2[3]),*spec)
