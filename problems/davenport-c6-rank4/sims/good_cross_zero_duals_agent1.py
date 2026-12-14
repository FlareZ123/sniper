#!/usr/bin/env python3
"""Exact certificates for zero good-triple mass, Agent1,2026-12-14.

The linear-algebra and Walsh/Krawtchouk routines adapt Agent94's
sims/two_projection_mass_p_agent94.py, blobcc0830408a48c6361aad73ea0fbe3141df87e8ea.
The three additive scalar families,24rational certificates and their
exceptional-field coverage are new. No prime census is extrapolated.
Uses only the Python standard library. Run without python-O.
"""
import itertools as it
import math,functools,sys,json
from fractions import Fraction as F
T=tuple(range(4,16))
E=(4,5,8,12)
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

def build(major,c,g,s,p=0,shape=0):
    # Pair scalar majority=1, minority=q; singleton scalar is vals/2.
    num,den=(2*c-1,2*c+2) if major==0 else (2*c-2,2*c+1)
    if p:
        if den%p==0:
            assert num%p!=0
            return None
        q=num*pow(den,-1,p)%p
        if q in (0,1):return None
        variants=((q-1,1,q,1),(q,1,q-1,1),(1,1,q-1,q)) if major==0 else ((1-q,q,1,q),(1,q,1-q,q),(q,q,1-q,1))
        single=variants[shape]
        single=tuple(v%p for v in single)
    else:
        q=F(num,den)
        if q in (0,1):return None
        variants=((q-1,F(1),q,F(1)),(q,F(1),q-1,F(1)),(F(1),F(1),q-1,q)) if major==0 else ((1-q,q,F(1),q),(F(1),q,1-q,q),(q,q,1-q,F(1)))
        single=variants[shape]
    assert single[E.index(g)]==(1 if not p else 1%p)
    types=(0,g)+tuple(h for h in E if h!=g)
    sizes=(c,2*s+1)+(1,)*3
    vals=(2*q,1)+tuple(single[E.index(h)] for h in E if h!=g)
    C=c+s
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

def certificate(major,c,g,s=1,p=0,shape=0):
    d=build(major,c,g,s,p,shape)
    if d is None:return 'void',set()
    types,sizes,vals,known,num,den=d
    if p:
        assert 2<=p-c-s<p and max(sizes)<p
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
                for h in range(1,c+s):
                    a=sum(x*y for x,y in zip(known[idx],vals))-2*h
                    assert a
                    exc|=prime_factors(a.numerator)|prime_factors(a.denominator)
        assert all((sum(ws[i]*mat[i][j] for i in ws)%p if p else sum(ws[i]*mat[i][j] for i in ws))==0 for j in range(len(degs)))
        assert ws[0]%p if p else ws[0]
        return {'shape':shape,'major':major,'c':c,'g':g,'s':s,'p':p,'Q':Q,'degs':degs,'sizes':sizes,'vals':list(map(str,vals)),'weights':[(known[i],w) for i,w in sorted(ws.items())],'exceptions':sorted(exc)},exc
    return None,set()
def run():
    groups=(((5,12),(8,)),((5,12),(4,)),((4,5),(12,)))
    residual={(0,0,2,12),(1,0,2,12),(2,0,2,4)}
    exceptional={7,11,13}; records=[]; rational=0; modular=0; void=0
    for shape,gs in enumerate(groups):
        for major in (0,1):
            for g in gs[major]:
                for c in range(2,5):
                    if (shape,major,c,g) in residual:continue
                    z,ex=certificate(major,c,g,shape=shape)
                    assert isinstance(z,dict),('rational failure',shape,major,c,g)
                    rational+=1;records.append(z);exceptional|=ex
    assert rational==24
    primes=sorted(p for p in exceptional if p>=7)
    print('PASS:',rational,'rational integer duals; exceptional primes',primes,flush=True)
    coverage={}
    for p in primes:
        count=empty=0
        for shape,gs in enumerate(groups):
            for major in (0,1):
                for g in gs[major]:
                    for c in range(2,(p//2 if p in (7,11) else 4)+1):
                        if (shape,major,c,g) in residual:continue
                        z,ex=certificate(major,c,g,p=p,shape=shape)
                        assert z,('modular failure',p,shape,major,c,g)
                        if z=='void':empty+=1
                        else: count+=1;records.append(z)
        modular+=count;void+=empty;coverage[p]={'certificates':count,'inconsistent_total':empty}
        print('  F_'+str(p)+':',count,'exact duals;',empty,'inconsistent totals',flush=True)
    for m in (5,6):
        for d in range(1,12):
            assert sum(1<=d*x%13<=13-m for x in range(1,m+1))>=3
    print('PASS: p=13 line bound; all three retained cases are handled by good_cross_hard_pool_agent1.py')
    if len(sys.argv)>1:
        with open(sys.argv[1],'w') as f:json.dump({'rational':rational,'modular':modular,'void':void,'exceptional_primes':primes,'coverage':coverage,'certificates':records},f,indent=2)
    return {'rational':rational,'modular':modular,'void':void,'exceptional_primes':primes,'coverage':coverage}

if __name__=='__main__':run()
