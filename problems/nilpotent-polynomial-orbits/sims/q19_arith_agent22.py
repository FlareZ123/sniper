#!/usr/bin/env python3
import json, math, itertools, sys
from functools import lru_cache
NMAX=562518

def prime_sieve(n):
 s=bytearray(b'\1')*(n+1);s[:2]=b'\0\0'
 for p in range(2,math.isqrt(n)+1):
  if s[p]:s[p*p::p]=b'\0'*((n-p*p)//p+1)
 return [p for p in range(2,n+1) if s[p]]
PS=prime_sieve(NMAX);SMALL=[p for p in PS if p<=3163]
def verify_witnesses(lines):
 marks={1:bytearray(NMAX+1),-1:bytearray(NMAX+1)}
 for l in lines:
  p,d,pp,np=map(int,l.split());assert 5<=p<=10_000_000 and all(p%q for q in SMALL if q*q<=p)
  assert pow(73,(p-1)//2,p)==p-1
  assert 0<d<=p-1 and pp in (0,1) and np in (0,1) and (pp or np)
  if pp:
   assert d<=NMAX and pow(3,d,p)==1
   marks[1][d::d]=b'\1'*((NMAX-d)//d+1)
  if np:
   assert d%2==0 and d//2<=NMAX and pow(3,d//2,p)==p-1
   marks[-1][d//2::d]=b'\1'*((NMAX-d//2)//d+1)
 assert sum(marks[1])==462814 and sum(marks[-1])==426054
 return marks

def dvs(F):
 z=[1]
 for p,e in F:z=[a*p**i for a in z for i in range(e+1)]
 return z
def sqrtmod(n,p):
 if n%p==0:return 0
 if pow(n,(p-1)//2,p)!=1:return None
 q=p-1;s=0
 while q%2==0:q//=2;s+=1
 z=2
 while pow(z,(p-1)//2,p)!=p-1:z+=1
 m=s;c=pow(z,q,p);t=pow(n,q,p);r=pow(n,(q+1)//2,p)
 while t!=1:
  i=1;tt=t*t%p
  while tt!=1:i+=1;tt=tt*tt%p
  assert i<m
  b=pow(c,1<<(m-i-1),p);m=i;c=b*b%p;t=t*c%p;r=r*b%p
 assert r*r%p==n%p
 return r
def crt_roots(Q):
 M=1;roots=[0]
 for p,e in Q.items():
  if p==2:continue
  pe=p**e
  if p==73:rs=[37] if e==1 else []
  else:
   z=sqrtmod(73,p)
   if z is None:return 1,[]
   assert z!=0
   rs=[]
   for r in (z,(-z)%p):
    m=p
    for _ in range(1,e):
     assert (r*r-73)%m==0
     r+=m*((-(r*r-73)//m)*pow(2*r,-1,p)%p);m*=p
    rs.append((r+1)*pow(2,-1,pe)%pe)
  if not rs:return 1,[]
  assert all((r*r-r-18)%pe==0 for r in rs)
  roots=[r+M*((t-r)*pow(M,-1,pe)%pe) for r in roots for t in rs];M*=pe
 return M,roots
def icbrt(n):
 a,b=0,1<<((n.bit_length()+2)//3)
 while b-a>1:
  c=(a+b)//2
  if c**3<=n:a=c
  else:b=c
 return b if b**3<=n else a
def census(s,sg,M,Q):
 a=sg*3**s;q=a-1;n=abs((a**18-1)//q);m=abs((a**19-1)//q)
 assert math.prod(p**e for p,e in M.items())==n and math.prod(p**e for p,e in Q.items())==abs(q)
 Y=icbrt(n//((abs(a)-1)*(abs(a)*abs(q)**2-3*abs(q)-1)));q0,rs=crt_roots(Q)
 if not rs:return (0,0,0,0)
 fs=list(M.items());f1=[];f2=[];d1=d2=1
 for p,e in sorted(fs,key=lambda x:x[1],reverse=True):
  if d1<=d2:f1.append((p,e));d1*=e+1
  else:f2.append((p,e));d2*=e+1
 A=dvs(f1);B=dvs(f2);tab={}
 for b in B:tab.setdefault(b%q0,[]).append(b)
 ct=adj=both=full=0
 for u in A:
  assert math.gcd(u,q0)==1
  iu=pow(u,-1,q0) if q0>1 else 0
  for eps in (1,-1):
   for r in rs:
    for v in tab.get(eps*r*iu%q0,[]):
     y=u*v
     if y>Y:continue
     k=eps*y
     if (k*k-k-18)%q:continue
     ct+=1;C=a*k-1
     if n%(k*C):continue
     adj+=1;B0=1+a*q*k
     if m%B0:continue
     both+=1;L=((a**18-1)//q)//(k*C);cn=L-1-q*(k-1)
     if cn%(q*B0)==0:full+=1
 return ct,adj,both,full

OLD={(1,1):({2:2,13:1,7:1,757:1,19:1,37:1},{1597:1,363889:1}),
     (1,-1):({2:1,13:1,7:1,757:1,19:1,37:1},{2851:1,101917:1}),
     (2,1):({13:1,2:1,5:1,7:1,757:1,73:1,19:1,37:1,530713:1},{1597:1,363889:1,2851:1,101917:1}),
     (4,-1):({2:4,13:1,5:1,7:1,757:1,73:1,19:1,37:1,6481:1,530713:1,282429005041:1},{761:1,31769:1,3302353:1,278733912072436804273:1})}
def triples(a,M,N,ell=None):
 two=M[2];mf=[(p,e) for p,e in M.items() if p!=ell];ws=dvs([(p,e) for p,e in N.items() if p!=ell]);signs=[-1] if a>0 and a%4==3 else ([1,-1] if a>0 else [1])
 assert a%19 not in (0,1)
 for opts in itertools.product(*[[(1,1)]+[(p**j,1) for j in range(1,e+1)]+[(1,p**j) for j in range(1,e+1)] for p,e in mf]):
  u=math.prod(x[0] for x in opts);v=math.prod(x[1] for x in opts)
  if (u*v)%(2**two) or (a%4==3 and u%(2**two)):continue
  for eps in signs:
   if (u%19==0)!=(eps==1):continue
   K=eps*u;D=(1 if a>0 else -1)*eps*v;pairs=[(K,D)]
   if ell and ell in M:pairs.extend([(0,D),(K,0)])
   Es=[eps*w for w in ws]
   if ell and ell in N:Es.append(0)
   for K,D in pairs:
    x=a*K-1-D
    for E in Es:yield x,1+a*(a-1)*K-E
def allowed(r,sg,M,N):
 a=sg*3**r
 assert math.prod(p**e for p,e in M.items())==abs((a**18-1)//(a-1));assert math.prod(p**e for p,e in N.items())==(a**19-1)//(a-1)
 G=set();ct=0
 for x,y in triples(a,M,N):
  g=math.gcd(x,y);assert g!=0;ct+=1
  if g>1:G.add(g)
 primes=[p for p in PS if p not in (2,3,19) and p<=NMAX//r]
 if r==1:
  Gs=math.lcm(*G)
  poss=set(p for p in primes if Gs%p==0)
  for p in poss|{2,3,19}:
   while Gs%p==0:Gs//=p
  assert Gs==1
 else:
  P=math.prod(primes);rad=math.lcm(*(math.gcd(P,g) for g in G));poss={p for p in primes if rad%p==0}
 for ell in set(M)|set(N):
  if ell in poss or ell in (2,3,19) or (r!=1 and ell>NMAX//r):continue
  if any(x%ell==y%ell==0 for x,y in triples(a,M,N,ell)):poss.add(ell)
 print('descent',r,sg,ct,'ordinary distinct gcd',len(G),'allowed prime count',len(poss),file=sys.stderr)
 return poss
def main():
 D=json.load(open(sys.argv[1]));cert={int(p):v for p,v in D['primes'].items()}
 @lru_cache(None)
 def prime(p):
  w=cert[p];assert p>=2
  if not w:assert p<=1_000_000 and all(p%d for d in range(2,math.isqrt(p)+1))
  else:
   assert len({q for q,e,z in w})==len(w)
   F=math.prod(q**e for q,e,z in w);assert (p-1)%F==0 and F*F>p
   for q,e,z in w:
    assert 2<=q<p and e>=1;prime(q)
    assert pow(z,p-1,p)==1 and math.gcd(pow(z,(p-1)//q,p)-1,p)==1
  return True
 for p in cert:prime(p)
 marks=verify_witnesses(sys.stdin)
 print('verified primes',len(cert),'discriminant excluded',sum(marks[1]),sum(marks[-1]),file=sys.stderr)
 for (r,sg),(M,N) in OLD.items():
  assert all(prime(p) for p in set(M)|set(N));ps=allowed(r,sg,M,N)
  if (r,sg)==(1,1):assert ps=={5,11,13,17,29,31,43,59,71,137,787,4231,14627}
  if (r,sg)==(1,-1):assert ps=={7,11,13,17,23,37,223,757}
  n=0
  for p in PS:
   if p>NMAX//r:break
   if p in ps or p in (2,3,19):continue
   z=p
   while r*z<=NMAX:
    if not marks[sg][r*z]:marks[sg][r*z]=1;n+=1
    z*=p
  print('new exponent exclusions',r,sg,n,file=sys.stderr)
 assert 13 not in {4*d%19 for d in dvs([(7,1),(13,1),(37,1),(757,1)])}
 z=19
 while z<=NMAX:marks[1][z]=1;z*=19
 for key,(M,Q,C) in D['cases'].items():
  s,sg=map(int,key.split(','));M={int(p):e for p,e in M.items()};Q={int(p):e for p,e in Q.items()}
  assert all(prime(p) for p in set(M)|set(Q))
  assert census(s,sg,M,Q)==tuple(C) and C[-1]==0
  marks[sg][s]=1
 assert all(marks[sg][s] for sg in (-1,1) for s in range(1,14))
 assert (NMAX-sum(marks[1]),NMAX-sum(marks[-1]))==(39972,82646)
 print('finite signed survivors',NMAX-sum(marks[1]),NMAX-sum(marks[-1]),file=sys.stderr)
 print('all arithmetic certificate checks PASS',file=sys.stderr)
if __name__=='__main__':main()
