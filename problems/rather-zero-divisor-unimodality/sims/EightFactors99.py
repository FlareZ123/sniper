#!/usr/bin/env python3
"""Exact low-half certificate for the eleven outstanding Omega=8 profiles.
Run from sims with HighHalf99.py alongside; optional integer profile indices.
All certification arithmetic is integer or Fraction, never floating point.
"""
from collections import Counter
from functools import cache
from fractions import Fraction as F
from itertools import product, permutations
from math import comb, prod
import sys
from HighHalf99 import data, prime_sieve

# profile, R, max requirements including optional clique, sum R_q, a, K, t, C,
# finite tuples, residual after early gate, literal cases, literal inequalities
TABLE=[
 ((4,3,1),60,5,20,6,208,6,7,1108,268,13,712),
 ((4,2,2),50,5,230,8,293,8,7,151,54,3,157),
 ((3,3,2),120,6,171,8,304,8,7,111,43,3,155),
 ((5,1,1,1),160,5,2,6,208,6,7,4466,799,12,816),
 ((4,2,1,1),488,7,62,8,307,10,7,7711,1420,15,1889),
 ((3,3,1,1),728,8,41,8,317,10,8,3506,558,7,855),
 ((3,2,2,1),1488,9,1193,10,443,12,7,3425,689,5,778),
 ((2,2,2,2),2000,10,8167,12,606,12,7,111,30,0,0),
 ((4,1,1,1,1),3984,9,2,9,393,12,8,10943,1212,5,750),
 ((3,2,1,1,1),18384,12,337,11,574,16,8,29352,3364,9,2023),
 ((2,2,2,1,1),57568,14,4671,12,687,16,8,6933,844,2,273),
]

def orientation_stats(e):
 E=tuple(e); V=[a for a in product(*(range(v+1) for v in E)) if any(a) and a!=E]
 cp=lambda a:tuple(x-y for x,y in zip(E,a))
 adj=lambda a,b:all(x+y>=z for x,y,z in zip(a,b,E))
 ps=[(a,cp(a)) for a in V if a<cp(a)]
 s=len(ps);up=[];down=[];clash=[];clique=[]
 for i,(a,b) in enumerate(ps):
  up.append(sum(1<<j for j,(c,d) in enumerate(ps) if j!=i and adj(b,c)))
  down.append(sum(1<<j for j,(c,d) in enumerate(ps) if j!=i and adj(a,d)))
  clash.append(sum(1<<j for j,(c,d) in enumerate(ps) if j!=i and adj(b,d)))
  clique.append(adj(b,b))
  assert all(not adj(a,c) for c,d in ps)
  assert up[-1]&((1<<(i+1))-1)==0 and down[-1]>>i==0
 Q=[a for a in V if adj(a,a)]
 qmask=[sum(1<<i for i,(a,b) in enumerate(ps) if adj(q,b)) for q in Q]
 R=0;r=0;rr=[0]*len(Q)
 def go(i,y):
  nonlocal R,r
  if i<0:
   R+=1;r=max(r,sum(bool(y>>j&1) and not (y&down[j]) for j in range(s)))
   for j,m in enumerate(qmask):rr[j]+=not (y&m)
   return
  go(i-1,y)
  if not clique[i] and not (up[i]&~y) and not (clash[i]&y):go(i-1,y|1<<i)
 go(s-1,0)
 return R,r+1,sum(rr)

def enum(e,C):
 P=prime_sieve(C//32+1);w=len(e);suf=[sum(e[i:]) for i in range(w)]
 def go(chosen,j,partial,lim):
  i=len(chosen)
  for idx in range(j,len(P)-(w-i-1)):
   p=P[idx]
   if not i:
    if p**6>=C:break
    limit=C*p*p
   else:limit=lim
   if partial*p**suf[i]>=limit:break
   pp=partial*p**e[i]
   if i+1==w:yield pp,chosen+(p,)
   else:yield from go(chosen+(p,),idx+1,pp,limit)
 yield from go((),0,1,0)

def moments(p,e):
 n=prod(a**b for a,b in zip(p,e));phi=prod(a**(b-1)*(a-1) for a,b in zip(p,e));N=n-phi-1
 # degree of gcd class d = d-1 - 1_{square-zero}
 Q=prod(a**(b//2) for a,b in zip(p,e))
 A1=prod(a**b+b*a**(b-1)*(a-1) for a,b in zip(p,e))
 A2=prod(sum(a**(2*j)*(a**(b-j-1)*(a-1) if j<b else 1) for j in range(b+1)) for a,b in zip(p,e))
 C=prod(sum(a**j*(a**(b-j-1)*(a-1) if j<b else 1) for j in range((b+1)//2,b+1)) for a,b in zip(p,e))
 S1=A1-2*n+1-(Q-1)
 S2=A2-n*n-2*A1+3*n-1-2*(C-n)+3*(Q-1)
 return N,S1,S2

def gate(J,N,S1,S2):
 if J<=1:return True
 if (J-1)*(2*N+4*S1)<=N*N and 2*S1*(J*J-1)<N*(N+1):return True
 if J*(2*N+4*S1)>N*N:return False
 L=N-J-(2*J*S1+N-1)//N
 return L>0 and J*J*S2*L+J**3*S1*S1<L**4

def early(K,N,S1,S2):
 lo=1;hi=K-1
 if gate(hi,N,S1,S2):return hi
 while hi>lo+1:
  mid=(lo+hi)//2
  if gate(mid,N,S1,S2):lo=mid
  else:hi=mid
 return lo

S=1<<48
U=1<<12

def div(n,d):return (n+d-1)//d

def mul(a,b):return div(a*b,S)

# exp(-1/U) <= 1-1/U+1/(2 U^2), by alternating series.
EXP=[div(S*(2*U*U-2*U+1),2*U*U)]
for i in range(1,20):EXP.append(mul(EXP[-1],EXP[-1]))

def ex(n,d):
 # upper bound on S*exp(-n/d), n>=0.
 m=n*U//d
 if m>=64*U:return 1
 out=S;i=0
 while m:
  if m&1:out=mul(out,EXP[i])
  m>>=1;i+=1
 return out

def logup(x):
 # x/S >= 1. reduce to [1,2], then use atanh series.
 if x<=S:return 0
 k=x.bit_length()-S.bit_length()
 if x<S<<k:k-=1
 u=div(x,1<<k)
 y=div(S*(u-S),u+S);y2=mul(y,y)
 t=y;ans=0
 for j in range(12):
  ans+=div(2*t,2*j+1);t=mul(t,y2)
 # remaining terms bounded by geometric series
 ans+=div(2*t*S,25*(S-y2))
 return k*div(693147180559946*S,10**15)+ans

def moment2(a):return mul(a,a)+2*a+2*S

def prodj(A,B):
 x,y,z=A;u,v,w=B
 return mul(x,u),div(x*v+y*u,S),div(x*w+2*y*v+z*u,S)

def gate_interval(n,fac,D,pairs,c,lo,hi,t):
 # h>=k, lo>=6, t>2. normalized L*h/D < 9/20.
 assert 6<=lo<=hi and 2*hi<=D
 r=sum(not q for d,e,a,b,q in pairs)+bool(c or any(q for d,e,a,b,q in pairs))
 sig=bool(c)
 # lower bound f_j >= baseL/S for j>=lo-1, use weaker bound everywhere
 baseL=S+(c-1)*(lo-1)*S//D if c else S
 # near deficit cap A; far cap F; near count entropy B; direct count derivatives P
 A=F=B=S;P=(S,0,0)
 AC=FC=BC=S;P0=S;P1=0
 if c:
  # no-clique deficit sigma ignored, safely. self-clique has zero own deficit.
  u=min(S,div(S*t*(hi+1),(t-1)*D));v=min(S,div(S*(hi+1),D))
  AC+=c*u;FC+=c*div(11*v,4);BC+=c*div(9*u,2);P0+=c*u;P1+=c*u
 for _,_,a,b,q in pairs:
  if q:
   delta=a-1+sig
   u=min(S,div(S*t*(hi+1),(t-1)*D));v=min(S,div(S*(hi+1),D))
  else:
   delta=a-b
   u=min(S,div(S*t*(hi+1)*b,(t-1)*D));v=min(S,div(S*(hi+1)*b,D))
  aa=mul(u,ex(lo*delta,20*D))
  ff=mul(div(11*v,4),ex((lo-1)*delta,20*D))
  dd=mul(u,ex((lo+1)*delta,D))
  bb=div(9*dd,2)
  if q:
   AC+=b*aa;FC+=b*ff;BC+=b*bb;P0+=b*dd;P1+=b*dd
  else:
   A=mul(A,S+aa);F=mul(F,S+ff);B=mul(B,S+bb);P=prodj(P,(S+dd,dd,0))
 A=div(mul(A,AC)*S,baseL);F=div(mul(F,FC)*S,baseL);B=div(mul(B,BC)*S,baseL)
 P=prodj(P,(P0,P1,0));mu0=div(P[1]*S,baseL);eta0=div(P[2]*S,baseL)
 a=logup(A);b=logup(B)
 # far mass weighted / f_j (for j=k-1 and k+1)
 V=mul(F,ex(19*(lo-1),20*t));W=mul(F,ex(19*(lo+1),20*t))
 # E[(kz/D)^2] near, E[r], E[r(r-1)] near + far
 Z=div(400*moment2(a),361)
 mu=min(mu0,div(2*(b+S),3))+r*W
 eta=min(eta0,div(4*moment2(b),9))+r*(r-1)*W
 if mu>=(lo+1)*S:return None
 # contributions to L*h/D
 near=div(D*t*Z,2*lo*(t*(D-hi+1)-D))
 far=div(hi*D*V,2*(D-hi+1))
 pair=div((D-lo)*eta*S,2*D*((lo+1)*S-mu))
 L=near+far+pair
 return L if 20*L<9*S else None

def certify(n,fac,D,pairs,c,lo,hi):
 todo=[(lo,hi)];bad=[];success=0;worst=0
 if lo>hi:return [],0,0
 while todo:
  a,b=todo.pop()
  for t in (8,6,4,12,16,24,32):
   L=gate_interval(n,fac,D,pairs,c,a,b,t)
   if L is not None:break
  else:
   if a==b:bad.append(a);continue
   m=(a+b)//2;todo.extend(((a,m),(m+1,b)));continue
  success+=1;worst=max(worst,L)
 return bad,success,worst

def polynomial(n,fac):
 _,_,D,ds=data(n,fac)
 F=[d for d in ds if 1<d<n and d*d%n!=0]
 C=[d for d in ds if 1<d<n and d*d%n==0]
 W=[ds[n//d] for d in F];N=len(F)
 adj=[sum(1<<j for j,e in enumerate(F) if i!=j and d*e%n==0) for i,d in enumerate(F)]
 def ib(m):
  while m:
   b=m&-m;yield b.bit_length()-1;m^=b
 @cache
 def go(m):
  if not m:return {0:1}
  iso=0;ws=0;j=-1;maxdeg=0
  for i in ib(m):
   deg=(adj[i]&m).bit_count()
   if not deg:iso|=1<<i;ws+=W[i]
   elif deg>maxdeg:j=i;maxdeg=deg
  if iso:return {d+ws:v for d,v in go(m^iso).items()}
  A=dict(go(m^(1<<j)));B=go(m&~((1<<j)|adj[j]));w=W[j]
  for d,v in B.items():
   A[d]=A.get(d,0)-v;A[d+w]=A.get(d+w,0)+v
  return {d:v for d,v in A.items() if v}
 full=(1<<N)-1;P=dict(go(full))
 for q in C:
  w=ds[n//q];m=sum(1<<j for j,d in enumerate(F) if d*q%n!=0)
  for d,v in go(m).items():
   P[d]=P.get(d,0)-w*v;P[d+1]=P.get(d+1,0)+w*v
 P={d:v for d,v in P.items() if v}
 assert max(P)==D and P[D]>0 and sum(P.values())==1 and sum(d*v for d,v in P.items())==n-ds[n]-1
 return D,P,go.cache_info()

def check(n,fac,bad):
 D,P,info=polynomial(n,fac)
 lo=min(bad)-1;hi=max(bad)+1
 coeff=[0]*(hi-lo+1)
 for d,v in P.items():
  if d<lo:continue
  q=comb(d,lo)*v
  for k in range(lo,min(hi,d)+1):
   coeff[k-lo]+=q
   if k<min(hi,d):q=q*(d-k)//(k+1)
 assert all(v>0 for v in coeff)
 for k in bad:
  assert coeff[k-lo]**2>coeff[k-lo-1]*coeff[k-lo+1],(n,fac,k)
 return len(P),info


def scalar_checks(R,r,sumRq,a,K,t,C,e):
 selfc=all(v%2==0 for v in e)
 A=R*(1+selfc)+10*(sumRq-R*selfc)
 assert 27**a>=A*10**a and K>=101 and 2<t<=32 and K+1>r
 assert F(t,t-2)*F(400*(a*a+2*a+2),361*K)+F(r*(r-1),2*(K+1-r))+F(1,1000)<F(9,20)
 assert 1000*K*A<=1<<(19*(K-1)//(20*t))
 T=prod(v+1 for v in e)
 assert F(1,1)/(F(99,100)*C*K*2)+F(2*T,1)/(F(99,100)**2*C*K)+F(1,1)/(F(99,100)*C*K*K*2)<F(1,10)
 assert F(300,99)/(F(9,10)**3*F(99,100)**2*C)+F(T*T,1)/(F(9,10)**4*F(99,100)**4*C*C*K)<1
 # Rigorous upper bound on log(2), by atanh(1/3) series and tail.
 assert 2*sum(F(1,3**(2*j+1)*(2*j+1)) for j in range(17))+F(2,35*3**35)/F(8,9)<F(693147180559946,10**15)
 # At most six distinct primes: ratio upper bound for S2/(n*(N+1)).
 primes=[2,3,5,7,11,13]
 assert (prod(F(p+1,p) for p in primes)-1)/(1-prod(F(p-1,p) for p in primes))<3
 return A

def main():
 ids=list(map(int,sys.argv[1:])) if len(sys.argv)>1 else list(range(len(TABLE)))
 totals=Counter()
 for idx in ids:
  e,R,r,RR,a,K,t,C,nt,nres,nlit,nineq=TABLE[idx]
  assert orientation_stats(e)==(R,r,RR)
  A=scalar_checks(R,r,RR,a,K,t,C,e)
  ct=Counter();seen=set();mx=0;worst=0;maxlit=0;maxrows=0
  for ee in sorted(set(permutations(e))):
   for n,p in enum(ee,C*K*K):
    assert n not in seen;seen.add(n);mx=max(mx,n);ct['tuples']+=1
    assert n<C*K*K*p[0]**2 and sum(ee)==8
    N,S1,S2=moments(p,ee);J=early(K,N,S1,S2)
    assert gate(J,N,S1,S2)
    if J==K-1:ct['early']+=1;continue
    ct['residual']+=1
    fac=tuple(zip(p,ee));pairs,c,D,_=data(n,fac)
    lo=J+1;hi=min(K-1,(D-1)//2)
    assert lo>=6
    bad,count,L=certify(n,fac,D,pairs,c,lo,hi)
    ct['intervals']+=count;worst=max(worst,L)
    if bad:
     ct['literal']+=1;ct['inequalities']+=len(bad);maxlit=max(maxlit,n)
     rows,_=check(n,fac,bad);maxrows=max(maxrows,rows)
    else:ct['interval_pass']+=1
  assert (ct['tuples'],ct['residual'],ct['literal'],ct['inequalities'])==(nt,nres,nlit,nineq),(idx,ct)
  print(idx,e,'R',R,'r',r,'A',A,'K',K,'C',C,dict(ct),'maxn',mx,'maxliteral',maxlit,'maxrows',maxrows,'maxLscale',worst,flush=True)
  totals.update(ct)
 print('TOTAL',dict(totals),'PASS')

if __name__=='__main__':main()
