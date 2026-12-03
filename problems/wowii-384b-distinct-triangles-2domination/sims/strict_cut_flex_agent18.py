"""Exact replay of dense-flexible guard certificates for even h=18."""
from fractions import Fraction
from itertools import combinations
from math import lcm,prod
from pathlib import Path
import base64,gzip,json,sys
from strict_cut_matching_agent18 import C,options,profiles,count,guard

RESIDUE={(0,3,4,0),(0,3,5,0),(1,2,2,1),(1,2,3,0),(1,2,3,1)}

def features(K,j,d,l):
    side=j//3; own=d[3*side:3*side+3]; other=d[3*(1-side):3*(1-side)+3]
    f=int(j%3==2 and sum(own)+l==1 and other[0]==0 and 2*sum(other)>K)
    cap=C(other[2],2) if j%3!=0 and sum(other)+l==3 else 0
    return [int(side==u and guard(j,d,l)) for u in range(2)]+[
        (cap if side==1-u else 0)-(4*p*f if side==u else 0)
        for u in range(2) for p in range(1,(K+1)//2)]

def rhs(K,a,b,s,t):
    return [max(0,a-2*(2*a-t)),max(0,b-2*(2*b-s))]+[
        -4*p*(p+1) for u in range(2) for p in range(1,(K+1)//2)]

def verify(row):
    K,a,b,s,t,samples,beta,gamma,eta=row
    N=(a,s,K-a-s,b,t,K-b-t);active=[j for j,n in enumerate(N) if n]
    G=rhs(K,a,b,s,t); assert len(eta)==len(G) and all(type(v)==int and v>=0 for v in eta)
    assert len(beta)==len(active) or not samples;assert len(gamma)==15 or not samples
    assert all(type(v)==int for v in beta+gamma)
    bd=dict(zip(active,beta));pairs=list(combinations(range(6),2))
    alpha=[None]*(2*K);num=0
    if samples:
        Ds=[]
        for q,p in samples:
            NN=(K,K) if len(q)==2 else N
            assert len(q)==len(NN) and all(type(x)==int and 0<=x<=n for n,x in zip(NN,q))
            assert type(p)==int and p>0
            Ds.append(prod(C(n,x) for n,x in zip(NN,q)))
        M=lcm(*Ds);P=sum(p for q,p in samples)
    for j in active:
        NN=list(N);NN[j]-=1
        op=options(K,a,b,s,t,j) if j<3 else ((d[3:]+d[:3],l,U) for d,l,U in options(K,b,a,t,s,j-3))
        for d,l,U in op:
            num+=1
            assert all(0<=r<=n for r,n in zip(d,NN)) and 1<=U<=2*K
            if not samples:
                assert U<2*K
                continue
            c=0
            for (q,p),D in zip(samples,Ds):
                ns=(K-int(j<3),K-int(j>=3)) if len(q)==2 else NN
                ds=(sum(d[:3]),sum(d[3:])) if len(q)==2 else d
                v=count(ns,ds,q,l);assert 0<=v<=D
                c+=p*(M//D)*v
            r=c-bd[j]-sum(g*(d[v] if j==u else -d[u] if j==v else 0) for g,(u,v) in zip(gamma,pairs))-sum(e*x for e,x in zip(eta,features(K,j,d,l)))
            if alpha[U-1] is None or r<alpha[U-1]:alpha[U-1]=r
    if not samples:return None,num
    for x in range(2*K-2,-1,-1):
        if alpha[x+1] is not None and (alpha[x] is None or alpha[x+1]<alpha[x]):alpha[x]=alpha[x+1]
    if None in alpha:return None,num
    lower=Fraction(sum(alpha)+sum(N[j]*bd[j] for j in active)+sum(e*x for e,x in zip(eta,G)),M*P)
    assert lower>K,(K,a,b,s,t,lower)
    return lower,num

def main(path):
    rows=json.loads(gzip.decompress(base64.b64decode(Path(path).read_text())))
    seen=set();total=0;vals=[];empty=0
    for row in rows:
        K,*p=row[:5];p=tuple(p);assert K==9 and p not in seen;seen.add(p)
        bound,n=verify(row);total+=n
        if bound is None:empty+=1
        else:vals.append((bound,p))
    assert seen==set(profiles(9))-RESIDUE
    print('h=18 profiles excluded:',len(seen),'of',len(set(profiles(9))))
    print('largest-label impossibilities:',empty,'least finite bound:',min(vals))
    print('local options:',total,'residue:',sorted(RESIDUE))
    print('PASS exact integer arithmetic')
if __name__=='__main__':
    default=Path(__file__).resolve().parent.parent/'im-results'/'strict-cut-flex-certs-agent18.json.gz.b64'
    main(sys.argv[1] if len(sys.argv)>1 else default)
