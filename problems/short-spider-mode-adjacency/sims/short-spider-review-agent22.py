#!/usr/bin/env python3
# Independent exact finite checks for Agent 31's short-spider theorem.
from math import comb
from collections import Counter

def mul(f,g):
 h=[0]*(len(f)+len(g)-1)
 for i,u in enumerate(f):
  for j,v in enumerate(g):h[i+j]+=u*v
 return h

def coeff(f,k):return f[k] if 0<=k<len(f) else 0

def add(*fs):
 out=[0]*max(map(len,fs))
 for f in fs:
  for i,v in enumerate(f):out[i]+=v
 while len(out)>1 and out[-1]==0:out.pop()
 return out

def shift(f,k):return [0]*k+list(f)

def delta(f,i):return coeff(f,i)**2-coeff(f,i-1)*coeff(f,i+1)

def lr_adj(f,g):
 # Ordered interval supports with possible zero padding.
 F=[i for i,v in enumerate(f) if v];G=[i for i,v in enumerate(g) if v]
 assert all(v>=0 for v in f+g)
 assert F and G and len(F)==F[-1]-F[0]+1 and len(G)==G[-1]-G[0]+1
 assert F[0]<=G[0] and F[-1]<=G[-1],(f,g)
 return all(coeff(f,i)*coeff(g,i+1)>=coeff(f,i+1)*coeff(g,i) for i in range(max(len(f),len(g))))

def largest(f):return len(f)-1-f[::-1].index(max(f))

def finite_diff(vals):
 while vals:
  yield vals[0]
  vals=[v-u for u,v in zip(vals,vals[1:])]

# Rather than use the author's multinomial pairing formula, recover each
# binomial-basis coefficient by exact forward differences at m=0,...,i+1.
def check_small(a,b,c,counts):
 v=shift(b,1)
 for i in range(2*c+3):
  p=list(a);d1=[];d2=[]
  for m in range(i+2):
   U=add(p,v);W=add(mul([1,1],p),v);Z=mul([1,2],U)
   d1.append(coeff(W,i)*coeff(U,i)-coeff(W,i+1)*coeff(U,i-1))
   d2.append(coeff(W,i)*coeff(Z,i+1)-coeff(W,i+1)*coeff(Z,i))
   p=mul(p,[1,1])
  if c<=7:
   assert min(finite_diff(d1))>=0,(c,i,'D1');counts['D1']+=i+2
  if 1<=c<=11:
   assert min(finite_diff(d2))>=0,(c,i,'D2');counts['D2']+=i+2

# Efficiently build successive powers via convolution with quadratic.
def coeff_checks(start,end):
 a=b=[1];counts=Counter()
 for c in range(end+1):
  if c>=start:
   if c<=11:check_small(a,b,c,counts)
   if c<=1023:
    P=add(a,shift(b,1));F=add(mul([1,1],a),shift(b,1));Z=mul([1,2],P)
    for i in range(2*c+1):
     assert 4*(coeff(F,i)*coeff(P,i)-coeff(F,i+1)*coeff(P,i-1))>=delta(a,i),(c,i,'slack1')
     assert 4*(coeff(F,i)*coeff(Z,i+1)-coeff(F,i+1)*coeff(Z,i))>=delta(a,i),(c,i,'slack2')
     assert 4*delta(P,i)>=delta(a,i),(c,i,'slackLC')
     assert coeff(P,i)<=3*a[i],(c,i,'size')
     counts['slack']+=1
   if 8<=c<=575:
    for i in range(2,2*c+1):
     A0,A1,A2,A3=[coeff(a,j) for j in range(i-2,i+2)]
     B0,B1,B2=[coeff(b,j) for j in range(i-2,i+1)]
     d=B0*A1-B1*A0
     for h in (1,2):
      if not ((h==1 and c<=255) or (h==2 and c>=12)):continue
      assert d>=0
      assert h*B0<=A1,(c,i,h,'p')
      assert (A2*A2-A1*A3)*A1>=h*d*(A3+A2),(c,i,h,'gap')
      M=A1*(A2+(h+1)*B1)-h*(A2+A1)*B0
      assert M>=0 and M+A0*(h*B1-B2-A3)>=0,(c,i,h,'ends')
      counts[f'conditions{h}']+=1
  a=mul(a,[1,3,2]);b=mul(b,[1,3,1])
 print(start,end,dict(counts),flush=True)

# Graph polynomial via independent complement-state enumeration per leg.
def R(a,b,c):
 X=[1];Y=[1];Z=[1]
 for l in [1]*a+[2]*b+[3]*c:
  # complement bit 1 = omitted vertex; closed neighborhood cannot be all 1.
  x=[0]*(l+1);y=x.copy();z=x.copy()
  for q in range(1<<l):
   s=[(q>>i)&1 for i in range(l)]
   k=sum(s)
   def ok(hub):
    bits=[hub]+s
    return all(not all(bits[max(0,j-1):min(l+1,j+2)]) for j in range(1,l+1))
   if ok(0):x[k]+=1
   if ok(1):
    y[k]+=1
    if s[0]:z[k]+=1
  X=mul(X,x);Y=mul(Y,y);Z=mul(Z,z)
 return add(X,shift(Y,1),shift([-v for v in Z],1))

def boundary():
 count=0
 for d in range(48):
  for c in range(d+1):
   b=d-c
   S=R(0,b,c)
   for T,F in [(S,R(1,b,c))]+([(R(1,b-1,c),S)] if b else [])+([(R(0,b+1,c-1),S)] if c else []):
    assert lr_adj(T,F) and lr_adj(F,shift(T,1)),(b,c,T,F)
    count+=1
 for a,n in [(2,5),(3,8)]:
  for d in range(n):
   T=R(a+1,d,0);S=R(a,d+1,0)
   assert largest(T)<=largest(S)<=largest(T)+1
 print('boundary',count,'exceptions',13,flush=True)

if __name__=='__main__':
 import sys
 if sys.argv[1]=='boundary':boundary()
 else:coeff_checks(int(sys.argv[1]),int(sys.argv[2]))
