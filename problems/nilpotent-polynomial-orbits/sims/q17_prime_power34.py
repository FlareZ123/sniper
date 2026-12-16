#!/usr/bin/env python3
"""Exact scalar certificates for the quotient-17 prime-power exponent theorem.
Only Python standard library. The analytic descent and sign lemmas are in
q17-prime-power-agent34.md; Lean checks the main polynomial/gcd identities.
"""
import base64,gzip,json,math
from pathlib import Path

def prime(p):return p>=2 and all(p%d for d in range(2,math.isqrt(p)+1))
def divisors(f):
 out=[1]
 for p,e in f.items():out=[u*p**j for u in out for j in range(e+1)]
 return out

def jacobi(a,n):
 assert n>0 and n%2==1;a%=n;s=1
 while a:
  while a%2==0:
   a//=2
   if n%8 in (3,5):s=-s
  a,n=n,a
  if a%4==n%4==3:s=-s
  a%=n
 return s if n==1 else 0

M={1:{2:5,5:1,17:1,41:1,193:1},-1:{2:4,5:1,17:1,41:1,193:1}}
N={1:{1871:1,34511:1},-1:{103:1,307:1,1021:1}}
L={1:114594480,-1:428229997637383332190800}
LP={1:{2:4,3:3,5:1,7:1,11:1,13:1,53:1},-1:{2:4,3:3,5:2,7:1,11:1,13:1,17:1,19:1,29:1,31:1,37:1,41:1,53:1,59:1,149:1,193:1}}

def old_pairs(sg,ell=0):
 f=M[sg].copy();exception=f.pop(ell,0)
 pairs=[(1,1)]
 for p,e in f.items():
  choices=[(p**e,1),(1,p**e)] if p==2 else [(1,1)]+[(p**j,1) for j in range(1,e+1)]+[(1,p**j) for j in range(1,e+1)]
  pairs=[(u*x,v*y) for u,v in pairs for x,y in choices]
 for u,v in pairs:
  for eps in (-1,1):
   if sg==1 and u%2:continue
   if sg==-1 and eps==-1:continue
   if (u%17==0)!=(eps==1):continue
   K,D=eps*u,sg*eps*v
   yield K,D,eps
   if exception:
    yield 0,D,eps
    yield K,0,eps

def uniform(sg):
 a=3*sg;ct=0;total=1
 for K,D,eps in old_pairs(sg):
  for w in divisors(N[sg]):
   g=math.gcd(a*K-1-D,1+a*(a-1)*K-eps*w);assert g and L[sg]%g==0
   total=math.lcm(total,g);ct+=1
 assert total==L[sg] and ct==({1:324,-1:432}[sg])
 for ell in sorted((set(M[sg])|set(N[sg]))-set(LP[sg])-{2,17}):
  f=N[sg].copy();exception=f.pop(ell,0);ws={w%ell for w in divisors(f)}
  if exception:ws.add(0)
  assert all((a*K-1-D)%ell or eps*(1+a*(a-1)*K)%ell not in ws for K,D,eps in old_pairs(sg,ell)),(sg,ell)
 print('UNIFORM',sg,ct,L[sg])

def p_witness(sg,s,p):
 assert prime(p) and (sg*pow(3,s,p)-1)%p==0 and pow(65,(p-1)//2,p)==p-1

def j_witness(sg,s,d):
 assert d>1 and d%2==1 and math.gcd(d,65)==1 and (sg*3**s-1)%d==0 and jacobi(65,d)==-1

def verify_B(data):
 ps=data['primes'];assert ps['2']=={'factors':{},'witness':1};verified={2}
 for key in sorted(ps,key=int):
  p=int(key)
  if p==2:continue
  r=ps[key];f={int(q):e for q,e in r['factors'].items()};w=r['witness']
  assert p>2 and p%2==1 and 1<w<p and all(q in verified and e>0 for q,e in f.items()) and math.prod(q**e for q,e in f.items())==p-1
  assert pow(w,p-1,p)==1 and all(math.gcd(pow(w,(p-1)//q,p)-1,p)==1 for q in f)
  verified.add(p)
 cases={(1,-1),(1,1),(2,-1),(2,1),(3,-1),(3,1),(4,1),(5,-1),(13,-1),(13,1)}
 assert set(data['branches'])=={f'{s},{sg}' for s,sg in cases}
 for s,sg in sorted(cases):
  a=sg*3**s;q=a-1;R=sum(a**i for i in range(16));N0=1+a*R;f={int(p):e for p,e in data['branches'][f'{s},{sg}'].items()}
  assert all(p in verified and e>0 for p,e in f.items()) and math.prod(p**e for p,e in f.items())==N0
  ct=0
  for d in divisors(f):
   for b in (-d,d):
    if (b-1)%(a*q):continue
    k=(b-1)//(a*q)
    if not k or (k*k-k-16)%q:continue
    ct+=1;adj=k*(a*k-1)
    if R%adj:continue
    cnum=R//adj-1-q*(k-1)
    if cnum%(q*b):continue
    c=cnum//(q*b)
    assert a**17!=1+q*b+(k-1)*b*(b-1)+c*b*(b-1)*(b-a),(s,sg,k,c)
  print('SMALL',s,sg,'B divisors',2*len(divisors(f)),'quadratic survivors',ct)
 print('LUCAS PASS',len(verified),'primes')

def main():
 for sg in (-1,1):
  a=sg*3
  for f,n in [(M[sg],abs(sum(a**i for i in range(16)))),(N[sg],sum(a**i for i in range(17))),(LP[sg],L[sg])]:assert all(prime(p) and e>0 for p,e in f.items()) and math.prod(p**e for p,e in f.items())==n
  uniform(sg)
 for sg,s,p in [(1,9,757),(1,5,11),(1,7,1093),(1,11,23),(1,53,107),(-1,9,19),(-1,25,151),(-1,7,547),(-1,11,661),(-1,169,4057),(-1,19,101917),(-1,29,523),(-1,37,107671),(-1,193,679747),(-1,17,103),(1,8,41)]:p_witness(sg,s,p)
 j_witness(-1,31,154418349070987);j_witness(-1,59,3532596522934683626191202767)
 assert all((k*k-k-16)%17 for k in range(17))
 small=divisors({5:1,41:1,193:1})
 assert all(v%17!=16 and (32*v)%17!=6 for v in small)
 assert pow(2,(13-1)//2,13)==12 and pow(5,(13-1)//2,13)==12
 data=json.loads(gzip.decompress(base64.b64decode(Path(__file__).with_name('q17_small_B_cert.b64').read_text())))
 verify_B(data);print('PRIME-POWER CERTIFICATE PASS')
if __name__=='__main__':main()
