#!/usr/bin/env python3
"""Exact abstract rank-seven triple quotient and extension-direction counts."""
from trace_pencils20 import Field
from itertools import product
from collections import Counter
F=Field(5);q=5;mod=(1,0,1,1);one=(1,0,0)
I=[tuple(int(i==j) for j in range(3)) for i in range(3)]
Z=(0,)*9
mul=lambda a,b:F.extmul(a,b,mod)
def pw(a,n):
 b=one
 while n:
  if n&1:b=mul(a,b)
  a=mul(a,a);n//=2
 return b
def tr(a):
 t=F.plus(F.plus(a,pw(a,5)),pw(a,25));assert t[1:]==(0,0);return t[0]
def ten(a,b):return tuple(x*y%5 for x in a for y in b)
def add(a,b):return tuple((x+y)%5 for x,y in zip(a,b))
def rr(rows,n=9):return F.rref(rows,n)
def reduce(v,R):
 for row,p in zip(*R):v=tuple((x-v[p]*y)%5 for x,y in zip(v,row))
 return v
def norm(v):return F.norm(v)
def quotient_points(R,n=9):
 P=[i for i in range(n) if i not in R[1]]
 for x in F.points(len(P)):
  v=[0]*n
  for i,t in zip(P,x):v[i]=t
  yield tuple(v)
def rank(rows):return len(rr(rows)[0])
# dual basis for the trace pairing, without assumptions on the chosen basis
E=list(product(range(5),repeat=3))
assert all(len({mul(a,b) for b in E})==125 for a in E if any(a))
dual=[next(b for b in E if [tr(mul(a,b)) for a in I]==[int(i==j) for i in range(3)]) for i in range(3)]
D0=F.null([tuple(tr(a) for a in I)],3)
D=[]
for z in D0:
 v=Z
 for e,f in zip(I,dual):v=add(v,ten(mul(z,e),f))
 D.append(v)
assert rank(D)==2

def holes(a,b,swap=False):
 # S⊗b is the 3-dimensional base space. D has been killed in W.
 if swap:
  Dt=[tuple(v[3*j+i] for i in range(3) for j in range(3)) for v in D]
  a,b=b,a
 else:Dt=D
 S=[ten(e,b) for e in I];T=[ten(a,e) for e in I]
 R=rr(Dt+S);assert len(R[0])==5
 bR=rr([b],3)
 hs=[]
 for t in quotient_points(bR,3):
  H=rr(Dt+S+[ten(e,t) for e in I]);assert len(H[0])==8
  hs.append(H)
 H=[v for v in quotient_points(R) if all(any(reduce(v,Rh)) for Rh in hs)]
 assert len(H)==40
 Q=rr(Dt+S+T);assert len(Q[0])==7
 if swap:
  Q0=rr(D+[ten(e,a) for e in I]+[ten(b,e) for e in I])
  h0=[tuple(v[3*j+i] for i in range(3) for j in range(3)) for v in H]
  M=Counter(norm(reduce(v,Q0)) for v in h0)
 else:M=Counter(norm(reduce(v,Q)) for v in H)
 assert sum(M.values())==40
 return M

hist=Counter();details=[]
for b in F.points(3):
 a=one
 h1=holes(a,b);h2=holes(a,b,True)
 typ={4:'split',5:'repeated',6:'nonsplit'}[len(h1)]
 assert len(h2)==len(h1)
 assert sorted(h1.values())==sorted(h2.values())
 assert (typ=='split' and sorted(h1.values())==[10]*4) or (typ=='repeated' and sorted(h1.values())==[8]*5) or (typ=='nonsplit' and sorted(h1.values())==[6,6,7,7,7,7])
 bad=sum(n*h2.get(v,0) for v,n in h1.items());good=1600-bad
 hist[typ,good]+=1;details.append((b,typ,good))
assert hist=={('nonsplit',1334):7,('split',1200):15,('nonsplit',1332):3,('repeated',1280):6}
print('fiber-pair histogram:',dict(hist))
print('total independent templates:',sum(n*k[1] for k,n in hist.items()))
print('detail',details)
