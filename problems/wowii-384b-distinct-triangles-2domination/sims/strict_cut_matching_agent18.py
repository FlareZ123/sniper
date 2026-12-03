"""Exact standard-library replay of the matching/guard strict-cut certificates.
Independently enumerates the original six-class local options with the new restrictions.
"""
from fractions import Fraction
from itertools import combinations,product
from math import lcm,prod,comb
from pathlib import Path
import json,sys,gzip,base64

def C(n,r):return comb(n,r) if 0<=r<=n else 0

def options(K,a,b,s,t,kind):
 A=(a,s,K-a-s);B=(b,t,K-b-t);cap=list(A);cap[kind]-=1
 for iT,iH,iO in product(*(range(v+1) for v in cap)):
  i=iT+iH+iO
  if kind!=1 and i>1:continue
  if kind==0 and (i!=1 or (iT and t==2*a and a>=2)):continue
  for cT,cH,cO in product(*(range(v+1) for v in B)):
   c=cT+cH+cO
   if c<=i or (kind==0 and c!=2) or (kind==1 and cT==0):continue
   if s==2*b and b and cT!=(kind==1):continue
   if t==2*a and a and kind==0 and (cT or cO):continue
   if kind==0 and a==1 and cH!=t:continue
   if kind==0 and cH<max(0,t-2*(a-1)):continue
   xT=cT*min(1,iH if s==2*b and b else i)
   xN=(iH+iO)*(cH+cO)+iT*(min(2,cH) if t==2*a and a else min(2,cH+cO))
   non=cT+cO;ecross=C(cH,2)+(non if cH else non//2);eown=C(iH,2)
   for low in range(3):
    if kind==0:
     if low:continue
    elif i+c+low<3 or c+low<3 or (i+low>=2)!=(kind==1):continue
    # A low triangle implies a crossing 2-attachment; flipping its endpoint loses at least 2 high cut edges.
    U=min(C(i+c,2),xT+xN+ecross+eown)+int(low>0 and c-i>=2)
    yield (iT,iH,iO,cT,cH,cO),low,min(2*K,max(1,U))

def profiles(K):
 for a in range(4):
  for b in range(4-a):
   for s in range(min(2*b,K-a)+1):
    for t in range(min(2*a,K-b)+1):
     if (a,b,s,t)<=(b,a,t,s):yield (a,b,s,t)

def count(N,d,q,low):
 B=prod(C(n,k) for n,k in zip(N,q));zero,one=1,0
 for n,r,k in zip(N,d,q):
  zz=C(n-r,k);oo=r*C(n-r,k-1)
  zero,one=zero*zz,one*zz+zero*oo
 return B-(zero if low<2 else 0)-(one if low==0 else 0)

def guard(j,d,low):
    side=j//3
    other=d[3:] if side==0 else d[:3]
    return j%3!=0 and sum(other)+low==3 and other[1]>=2

def verify(row):
    K,a,b,s,t,samples,beta,gamma,eta=row
    N=(a,s,K-a-s,b,t,K-b-t);active=[j for j,n in enumerate(N) if n]
    gmin=(max(0,a-2*(2*a-t)),max(0,b-2*(2*b-s)))
    assert len(beta)==len(active) or not samples
    assert len(gamma)==15 or not samples
    assert len(eta)==2 and all(isinstance(v,int) and v>=0 for v in eta)
    beta=dict(zip(active,beta));pairs=list(combinations(range(6),2))
    alpha=[None]*(2*K);num=0
    if samples:
        assert all(isinstance(p,int) and p>0 for q,p in samples)
        denoms=[]
        for q,p in samples:
            NN=(K,K) if len(q)==2 else N
            assert len(q)==len(NN) and all(0<=x<=n for n,x in zip(NN,q))
            denoms.append(prod(C(n,x) for n,x in zip(NN,q)))
        M=lcm(*denoms);den=M*sum(p for q,p in samples)
    for j in active:
        NN=list(N);NN[j]-=1
        op=options(K,a,b,s,t,j) if j<3 else ((d[3:]+d[:3],low,U) for d,low,U in options(K,b,a,t,s,j-3))
        for d,low,U in op:
            num+=1
            assert all(0<=r<=n for r,n in zip(d,NN))
            if not samples:
                assert U<2*K
                continue
            c=0
            for (q,p),D in zip(samples,denoms):
                ns=(K-(j<3),K-(j>=3)) if len(q)==2 else NN
                ds=(sum(d[:3]),sum(d[3:])) if len(q)==2 else d
                v=count(ns,ds,q,low);assert 0<=v<=D
                c+=p*(M//D)*v
            bsum=sum(g*(d[v] if j==u else -d[u] if j==v else 0) for g,(u,v) in zip(gamma,pairs))
            r=c-beta[j]-bsum-eta[j//3]*int(guard(j,d,low))
            if alpha[U-1] is None or r<alpha[U-1]:alpha[U-1]=r
    if not samples:return None,num
    for x in range(2*K-2,-1,-1):
        if alpha[x+1] is not None and (alpha[x] is None or alpha[x+1]<alpha[x]):alpha[x]=alpha[x+1]
    if any(v is None for v in alpha):return None,num
    lower=Fraction(sum(alpha)+sum(N[j]*beta[j] for j in active)+sum(g*e for g,e in zip(gmin,eta)),den)
    assert lower>K,(K,a,b,s,t,lower)
    return lower,num

def main(path):
    rows=json.loads(gzip.decompress(base64.b64decode(Path(path).read_text())));seen=set();counted=0;summary={}
    for row in rows:
        K,*p=row[:5];key=(K,*p)
        assert key not in seen and tuple(p) in set(profiles(K))
        seen.add(key);bound,n=verify(row);counted+=n
        summary.setdefault(K,[]).append((bound,tuple(p)))
    assert seen=={(K,*p) for K in (10,11) for p in profiles(K)}
    for K,vals in sorted(summary.items(),reverse=True):
        print('h=',2*K,'profiles=',len(vals),'impossible labels=',sum(v is None for v,p in vals),'min finite bound=',min((v,p) for v,p in vals if v is not None))
    print('PASS:',len(rows),'profiles;',counted,'local options; exact integer arithmetic.')

if __name__=='__main__':
    default=Path(__file__).resolve().parent.parent/'im-results'/'strict-cut-matching-certs-agent18.json.gz.b64'
    main(sys.argv[1] if len(sys.argv)>1 else default)
