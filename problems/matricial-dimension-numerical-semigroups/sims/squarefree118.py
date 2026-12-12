"""Exact primality and resultant factorization certificate, no third-party imports.

Usage: python3 squarefree118.py [pair118-norm.txt]
The proof uses trial division, Pocklington, and Hasse's theorem.  The search
algorithm, CM theory, probable-prime tests, and numerical Hilbert class
polynomials play NO role in verification.
"""
import json,math,hashlib,sys,gzip
from pathlib import Path
HERE=Path(__file__).resolve().parent
cert=json.loads(gzip.decompress((HERE/'primecert118.json.gz').read_bytes()))
N=171639364985380071718335412164807261962536146398789996614919174956958214546273091021312980048506914010415501483946652277613477388219379747046865764925216499989545386474607804981607339677008463594472235199401407995988811797281982123541645350508374530420901849
factors=(41113,4646118447151,18795234122991601675617311,N)
seen=set();active=set();stats={'trial':0,'pock':0,'ec':0}

def on(P,a,b,n):
 return P is None or (0<=P[0]<n and 0<=P[1]<n and (P[1]*P[1]-P[0]**3-a*P[0]-b)%n==0)

def plus(P,Q,a,b,n):
 assert on(P,a,b,n) and on(Q,a,b,n)
 if P is None:return Q
 if Q is None:return P
 x,y=P;u,v=Q
 if x==u and (y+v)%n==0:return None
 if x==u:
  assert y==v
  den=2*y;num=3*x*x+a
 else:den=u-x;num=v-y
 assert math.gcd(den,n)==1
 lam=num*pow(den,-1,n)%n
 x3=(lam*lam-x-u)%n;y3=(lam*(x-x3)-y)%n
 R=x3,y3;assert on(R,a,b,n);return R

def times(k,P,a,b,n):
 # Left-to-right double-and-add, independently different from search.
 R=None
 for bit in bin(k)[2:]:
  R=plus(R,R,a,b,n)
  if bit=='1':R=plus(R,P,a,b,n)
 return R

def prime(n):
 assert isinstance(n,int) and n>=2
 if n in seen:return
 assert n not in active;active.add(n)
 if n<=10_000_000:
  assert all(n%d for d in range(2,math.isqrt(n)+1));stats['trial']+=1
 else:
  row=cert[str(n)];mode=row['type'];stats[mode]+=1
  if mode=='pock':
   F=1;distinct=set()
   for q,e,a in row['factors']:
    assert 2<=q<n and e>=1 and q not in distinct and 1<a<n
    distinct.add(q);prime(q);F*=q**e
    assert pow(a,n-1,n)==1 and math.gcd(pow(a,(n-1)//q,n)-1,n)==1
   assert (n-1)%F==0 and F*F>n
  else:
   assert mode=='ec';q,a,b,x,y=(row[t] for t in ('q','a','b','x','y'))
   assert 2<=q<n;prime(q)
   # q>(n^(1/4)+1)^2, with a conservative integer upper bound.
   R=math.isqrt(math.isqrt(n))+2
   assert q>R*R and math.gcd(n,6*(4*a**3+27*b*b))==1
   assert 0<=a<n and 0<=b<n
   assert on((x,y),a,b,n)
   assert times(q,(x,y),a,b,n) is None
 active.remove(n);seen.add(n)

for p in factors:prime(p)
assert len(set(factors))==4
assert all(p in seen for p in factors)
assert {int(x) for x in cert}<=seen
M=math.prod(factors);C=M//41113
norm=2**498*5**405*41**12*M**12
sha=hashlib.sha256(str(norm).encode()).hexdigest()
assert sha=='969355aa618caec8585331bb195ba5ffb6842d9eb6a69d5a277554eb1c5d078b'
if len(sys.argv)>1:assert int(Path(sys.argv[1]).read_text())==norm
print('PRIME FACTORIZATION VERIFIED:',stats,'total distinct primes',len(seen))
print('C bits:',C.bit_length(),'M bits:',M.bit_length())
print('squarefree M =',factors)
print('exact resultant SHA256:',sha)
