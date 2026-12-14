"""Pure mass-one good-cross obstruction, Agent1.
Exact rational duals and all exceptional fields, standard library only.
The binary profiles, Walsh/Krawtchouk columns and exact dual solver
are adapted without mathematical changes from Agent94.
See pure-one-pool-proof-agent1.md for the prime-uniform bridge.
"""
from pathlib import Path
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

E=(4,5,8,12)

def build(major,c,g,s,p=0):
    # Pair scalar majority=1, minority=q; singleton scalar is vals/2.
    num,den=(2*c+3,2*c+4) if major==0 else (2*c-2,2*c-1)
    if p:
        if den%p==0:
            assert num%p!=0
            return None
        q=num*pow(den,-1,p)%p
        if q in (0,1):return None
        single=(q-1,1,q,1) if major==0 else (1-q,q,1,q)
        single=tuple(v%p for v in single)
    else:
        q=F(num,den)
        if q in (0,1):return None
        single=(q-1,F(1),q,F(1)) if major==0 else (1-q,q,F(1),q)
    assert single[E.index(g)]==(1 if not p else 1%p)
    types=(0,4,g)+tuple(h for h in E if h not in (4,g))
    sizes=(c,3,2*s+1)+(1,)*2
    vals=(2*q,single[0],1)+tuple(single[E.index(h)] for h in E if h not in (4,g))
    C=c+s+1
    total=sum(n*v for n,v in zip(sizes,vals))
    assert (total-2*C)%p==0 if p else total==2*C,(major,c,g,total)
    known=[]
    for k in it.product(*(range(n+1) for n in sizes)):
        z=sum(a*b for a,b in zip(k,vals))
        if p:z%=p
        if any(z==(2*h%p if p else 2*h) for h in range(1,C)):continue
        if k>tuple(n-a for n,a in zip(sizes,k)):continue
        known.append(k)
    return types,sizes,vals,known,num,den

def certificate(major,c,g,s=1,p=0):
    d=build(major,c,g,s,p)
    if d is None:return 'void',set()
    types,sizes,vals,known,num,den=d
    if p:
        assert 2<=p-c-s-1<p and max(sizes)<p
    for _,Q,degs in colopts(E,types,sizes):
        mat=[rowvec(sizes,degs,k) for k in known]
        ws=solve(mat,p,True)
        if not ws:continue
        exc=set()
        if not p:
            ds=math.lcm(*(a.denominator for a in ws.values()))
            ws={k:int(a*ds) for k,a in ws.items()}
            gd=math.gcd(*ws.values());ws={k:a//gd for k,a in ws.items()}
            exc=prime_factors(den)|prime_factors(ws[0])
            for idx in ws:
                for h in range(1,c+s+1):
                    a=sum(x*y for x,y in zip(known[idx],vals))-2*h
                    assert a
                    exc|=prime_factors(a.numerator)|prime_factors(a.denominator)
        assert all((sum(ws[i]*mat[i][j] for i in ws)%p if p else sum(ws[i]*mat[i][j] for i in ws))==0 for j in range(len(degs)))
        assert ws[0]%p if p else ws[0]
        return {'major':major,'c':c,'g':g,'s':s,'p':p,'Q':Q,'degs':degs,'sizes':sizes,'vals':list(map(str,vals)),'weights':[(known[i],w) for i,w in sorted(ws.items())],'exceptions':sorted(exc)},exc
    return None,set()


def run():
    import json
    ex={7,11,13}; certs=[]
    for major in (0,1):
      g=12 if major==0 else 8
      for c in range(2,5):
        z,e=certificate(major,c,g)
        assert isinstance(z,dict)
        certs.append(z);ex|=e
    print('EXCEPTIONS',sorted(ex),flush=True)
    failures=[]
    for p in sorted(q for q in ex if q>=7):
      for major in (0,1):
        g=12 if major==0 else 8
        for c in range(2,((p-1)//2 if p in (7,11,13) else 4)+1):
          z,e=certificate(major,c,g,p=p)
          if not z:failures.append((p,major,c,g))
          elif isinstance(z,dict):certs.append(z)
      print('FIELD',p,'failures',failures,flush=True)
    Path(__file__).with_name('good_cross_mass_one_four_agent1_certificates.json').write_text(json.dumps(certs,indent=2)+'\n')
    print('COMPLETE',len(certs),'certificates; failures',failures,flush=True)
    return failures
if __name__=='__main__':
    assert not run()
