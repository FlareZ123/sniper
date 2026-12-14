#!/usr/bin/env python3
"""Exact certificate for the mass-p two-projection obstruction (Agent94).
Run with Python 3.10+ and assertions enabled; no external dependencies.
The integer duals are regenerated and checked, including all exceptional fields.
The rational argument covers every prime p>=7 outside the explicitly tested set.
See the accompanying mathematical note for the reduction and bounds.
"""
import itertools as it
import math, functools, sys
from fractions import Fraction as F

T=tuple(range(4,16))
ES=[(4,5,6,8),(4,5,8,10),(4,5,8,12),(4,5,8,14)]

def parity(x):return x.bit_count()%2

def profiles(E):
 U=tuple(g for g in T if g not in E)
 for r in range(5):
  for Q in it.combinations(U,r):
   G=tuple(sum((1-2*(g in Q))*parity(g&w) for g in U) for w in range(16))
   if min(G)>=0:yield Q,G

def comb(n,k):return math.comb(n,k) if 0<=k<=n else 0

def K(n,j,k):return sum((-1)**h*comb(k,h)*comb(n-k,j-h) for h in range(j+1))

def solve(mat,p=0,dual=False):
 # row reduction; rhs 1 for first (zero row) and 0 else
 n=len(mat);d=len(mat[0]);piv={}
 for i,row in enumerate(mat):
  row=list(row)+[int(i==0)]
  if p:row=[x%p for x in row]
  else:row=list(map(F,row))
  v={i:1 if p else F(1)} if dual else None
  for j in range(d):
   a=row[j]
   if not a:continue
   if j not in piv:
    inv=pow(a,-1,p) if p else 1/a
    row=[x*inv%p if p else x*inv for x in row]
    if dual:v={k:(x*inv%p if p else x*inv) for k,x in v.items() if x}
    piv[j]=(row,v);break
   b,u=piv[j]
   row=[(x-a*y)%p if p else x-a*y for x,y in zip(row,b)]
   if dual:
    for k,y in u.items():
     x=v.get(k,0)-a*y; x=x%p if p else x
     if x:v[k]=x
     elif k in v:del v[k]
  else:
   if row[-1]:
    if dual:
     assert all((sum(v.get(i,0)*mat[i][j] for i in v)%p if p else sum(v.get(i,0)*mat[i][j] for i in v))==0 for j in range(d))
     assert v.get(0,0)
     return v
    return True
 return None if dual else False

def prime_factors(n):
 n=abs(int(n));out=set();d=2
 while d*d<=n:
  if n%d==0:
   out.add(d)
   while n%d==0:n//=d
  d+=1
 if n>1:out.add(n)
 return out

def data(E,B,g,c,s,p=0):
 R=len(B);S=4-R
 den=2*c+S;num=2*c-R
 # Nonzero distinct scalar q, total count forces num/den
 if p:
  if den%p==0 or num%p==0 or (num-den)%p==0:return None
  q=num*pow(den,-1,p)%p
 else:
  if den==0 or num==0 or num==den:return None
  q=F(num,den)
 if g in B:
  types=(0,g)+tuple(h for h in E if h!=g)
  sizes=(c,2*s+1)+(1,)*3
  vals=(2*q,1)+tuple(1 if h in B else q for h in E if h!=g)
 else:
  types=(0,g)+E
  sizes=(c,2*s)+(1,)*4
  vals=(2*q,1)+tuple(1 if h in B else q for h in E)
 C=c+s
 assert (sum(n*v for n,v in zip(sizes,vals))-2*C)%p==0 if p else sum(n*v for n,v in zip(sizes,vals))==2*C
 counts=list(it.product(*(range(n+1) for n in sizes)))
 known=[];missing=[]
 for x in counts:
  y=sum(k*v for k,v in zip(x,vals))
  if p:y%=p
  if any(y==(2*h%p if p else 2*h) for h in range(1,C)):
   missing.append(x);continue
  # even complement; take one rep
  y=tuple(n-k for n,k in zip(sizes,x))
  if x>y:continue
  known.append(x)
 return types,sizes,known,missing,vals

@functools.lru_cache(maxsize=None)
def colopts(E,types,sizes):
 opts=[];seen=set()
 for Q,G in profiles(E):
  if len(Q)!=2:continue
  degs=[]
  for j in it.product(*(range(n+1) for n in sizes)):
   if sum(j)%2:continue
   if any(G[w]+sum(n-v if parity(w&t) else v for n,v,t in zip(sizes,j,types))<=2 for w in range(16)):degs.append(j)
  key=tuple(degs)
  if key in seen:continue
  seen.add(key);opts.append((len(degs),Q,key))
 return sorted(opts)

@functools.lru_cache(maxsize=None)
def rowvec(sizes,degs,x):
 return tuple(math.prod(K(n,j,k) for n,j,k in zip(sizes,j,x)) for j in degs)

def check(E,B,g,c,s,p=0,dual=False):
 M=data(E,B,g,c,s,p)
 if M is None:return 'void'
 types,sizes,known,missing,vals=M
 for _,Q,degs in colopts(E,types,sizes):
  mat=[rowvec(sizes,degs,x) for x in known]
  v=solve(mat,p,dual)
  if v:return (Q,degs,known,mat,vals,sizes,v)
 return None

def cases(E,cs):
 for r in range(5):
  for B in it.combinations(E,r):
   for g in E:
    for c in cs:yield B,g,c

def cert(E,B,g,c,p=0):
 s=2 if c==0 or (c==1 and len(B)==4) else 1
 if p:
  assert 2<=p-c-s<p and max(c,2*s+1)<p
 v=check(E,B,g,c,s,p,True)
 if v is None or v=='void':return v,None
 Q,D,Ks,A,V,N,weights=v
 if p:ws=weights;exc=set()
 else:
  den=math.lcm(*(x.denominator for x in weights.values()))
  ws={k:int(x*den) for k,x in weights.items()};d=math.gcd(*ws.values());ws={k:x//d for k,x in ws.items()}
  exc=prime_factors(ws[0]);exc |= prime_factors(2*c+4-len(B))
  for i in ws:
   row=Ks[i]
   for h in range(1,c+s):
    a=sum(k*v for k,v in zip(row,V))-2*h
    assert a
    exc|=prime_factors(a.numerator)|prime_factors(a.denominator)
 assert Ks[0] == (0,)*len(N)
 assert all((sum(ws.get(i,0)*A[i][j] for i in ws)%p if p else sum(ws.get(i,0)*A[i][j] for i in ws))==0 for j in range(len(D)))
 assert ws[0]%p if p else ws[0]
 return dict(E=E,B=B,g=g,c=c,s=s,Q=Q,columns=len(D),rows=len(Ks),weights=[[list(Ks[i]),w] for i,w in sorted(ws.items())],exception=sorted(exc)),exc

def finite_line_check():
    p=13
    for m in (5,6):
        for d in range(1,p-1):
            assert sum(1 <= d*x%p <= p-m for x in range(1,m+1)) >= 3

def run(i):
    E=ES[i]; passed=void=0; excs=set()
    for B,g,c in cases(E,range(5)):
        v,ex=cert(E,B,g,c)
        if v=='void':
            void+=1; continue
        assert v, ('rational failure',E,B,g,c)
        passed+=1; excs|=ex
    assert (passed,void)==(284,36)
    print(E,'rational certificates',passed,'void',void,'exceptional primes',sorted(excs),flush=True)
    for p in sorted(excs|{7,11,13}):
        if p<7: continue
        ok=void=0
        for B,g,c in cases(E,range(5) if p>=13 else range(p//2+1)):
            v,_=cert(E,B,g,c,p)
            if v=='void':
                void+=1; continue
            assert v, ('modular failure',p,E,B,g,c)
            ok+=1
        assert (ok,void)==({7:(188,68),11:(316,68)}.get(p,(284,36)))
        print('  p=',p,'certificates',ok,'void',void,flush=True)

if __name__=='__main__':
    finite_line_check()
    for i in ([int(x) for x in sys.argv[1:]] or range(4)):
        run(i)
    print('All selected cases passed.')
