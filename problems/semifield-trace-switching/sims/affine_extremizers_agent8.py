#!/usr/bin/env python3
"""Exact binary Kloosterman spectrum and affine-product minima; compare n=5..8 certificates."""
import collections, re, sys
PARAMS={5:0x25,6:0x43,7:0x83,8:0x11d,9:0x211}
class Field:
 def __init__(self,n):
  self.n=n;self.Q=1<<n;self.poly=PARAMS[n]
  self.M=[[self.mul(a,b) for b in range(self.Q)]for a in range(self.Q)]
  self.T=[self.trace(a) for a in range(self.Q)]
  self.P=[[self.pow(a,1<<d) for a in range(self.Q)]for d in range(n)]
  self.I=[0]+[self.pow(x,self.Q-2) for x in range(1,self.Q)]
  assert all(self.M[a][self.I[a]]==1 for a in range(1,self.Q))
 def mul(self,a,b):
  z=0
  while b:
   if b&1:z^=a
   b>>=1;a<<=1
   if a&self.Q:a^=self.poly
  return z
 def pow(self,a,b):
  z=1
  while b:
   if b&1:z=self.M[z][a]
   a=self.M[a][a];b>>=1
  return z
 def trace(self,a):
  z=0
  for _ in range(self.n):z^=a;a=self.M[a][a]
  assert z in (0,1)
  return z
 def f(self,c,u,v,alpha):
  # beta=c/alpha, product (Tr(alpha*x)+u)(Tr(beta/x)+v).
  beta=self.M[c][self.I[alpha]];a=[self.T[c]^(u&v)]+[self.M[beta][self.P[d][alpha]]for d in range(1,self.n)]
  if v:a[1]^=alpha
  if u:a[-1]^=self.P[self.n-1][beta]
  return tuple(a)
 def scale(self,a,s):
  return (a[0],*(self.M[a[d]][self.M[self.P[d][s]][self.I[s]]]for d in range(1,self.n)))
 def frob(self,a):return (a[0],*(self.M[x][x]for x in a[1:]))
 def inv(self,a):return (a[0],*(self.P[d][a[self.n-d]]for d in range(1,self.n)))
 def orbit(self,a):
  z=set();b=a
  for _ in range(self.n):
   for s in range(1,self.Q):
    z.add(self.scale(b,s));z.add(self.scale(self.inv(b),s))
   b=self.frob(b)
  return z
 def wt(self,a):
  w=0
  for x in range(1,self.Q):
   z=0
   for d in range(1,self.n):z^=self.M[a[d]][self.M[self.P[d][x]][self.I[x]]]
   w+=a[0]^self.T[z]
  return w
 def rank(self,a):
  cols=[]
  for i in range(self.n):
   z=0
   for d in range(1,self.n):z^=self.M[a[d]][self.P[d][1<<i]]
   cols.append(z)
  ans=self.n
  for gamma in range(self.Q):
   p=[0]*self.n;r=0
   for i,z in enumerate(cols):
    z^=self.M[gamma][1<<i]
    while z:
     h=z.bit_length()-1
     if p[h]:z^=p[h]
     else:p[h]=z;r+=1;break
   ans=min(ans,r)
  return ans
 def spectrum(self):
  return {c:sum(1-2*(self.T[x]^self.T[self.M[c][self.I[x]]])for x in range(1,self.Q))for c in range(1,self.Q)}
def main(root):
 for n in range(5,10):
  F=Field(n);Q=F.Q;K=F.spectrum();lo=min(K.values());hi=max(K.values());m=min((Q-3+lo)//4,(Q-1-hi)//4)
  af=set()
  for c,k in K.items():
   for u,v in [(0,0),(0,1),(1,0),(1,1)]:
    a,b=1^u,1^v;w=(Q-1-(-1)**a-(-1)**b+(-1)**(a+b)*k)//4
    if w==m:
     assert F.wt(F.f(c,u,v,1))==m
     af.update(F.f(c,u,v,x) for x in range(1,Q))
  print('n',n,'Kmin',lo,'count',sum(k==lo for k in K.values()),'Kmax',hi,'count',sum(k==hi for k in K.values()),'affine minimum',m,'words',len(af),flush=True)
  if n==9:
   print('n9 affine witness',min(af),flush=True);continue
  # Reconstruct complete exact census minimizers from normalized records.
  if n<=7:
   lines=open(root+f'/fiber{n}.txt').read().splitlines();pat=r'witness (\d+) rank \d+ orbit_weight \d+ c=(\d+) coeff=(.*),$'
  else:
   lines=open(root+'/fiber8-exact.log').read().splitlines();pat=r'WITNESS (\d+) info=[0-9a-f]+ coeff=[0-9a-f]+ c=(\d+) a=(.*),$'
  allw=set();reps=[]
  for line in lines:
   r=re.match(pat,line)
   if r:
    assert int(r[1])==m;a=tuple([int(r[2]),*map(int,r[3].split(','))])
    if a not in allw:
     orb=F.orbit(a);assert not allw.intersection(orb);allw|=orb;reps.append((min(orb),len(orb),F.rank(a)))
  assert len(allw)=={5:217,6:1008,7:889,8:4590}[n] and af<=allw
  extra=allw-af; print('all minima',len(allw),'affine',len(af),'non-affine',len(extra),'orbits',len(reps),flush=True)
  while extra:
   a=min(extra);o=F.orbit(a);assert o<=extra;extra-=o;assert F.wt(a)==m
   print('extra orbit',a,'size',len(o),'rho',F.rank(a),flush=True)
if __name__=='__main__':main(sys.argv[1])
