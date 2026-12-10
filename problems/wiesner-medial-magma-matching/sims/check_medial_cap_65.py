#!/usr/bin/env python3
"""Exact independent verifier for Agent65's 847/200 certificate."""
import json
import math
from fractions import Fraction
from pathlib import Path

ROWS=[
([24,48,74],[43,83,66],1247),([34,57,79],[48,96,48],1201),
([29,43,55,84],[47,23,72,50],1221),([23,39,44,65,78],[39,30,36,71,16],1266),
([22,41,49,70,73,76,82,87],[38,39,27,48,10,2,9,19],1214),([40,76],[96,96],1207),
([56,80],[128,64],1152),([58,77],[128,64],1152),([61,71],[128,64],1152),([62,68],[128,64],1152),
([33,43,73,84],[64,64,48,16],1280),([29,41,69,82],[48,80,32,32],1283),
([25,36,47,73],[32,32,64,64],1280),([36,48,72],[64,64,64],1280),([64],[192],1152)]
def require(condition, message):
    if not condition: raise ValueError(message)
def counts(ts,n):
    if not ts:
        yield []
    else:
        for x in range(n//ts[0]+1):
            for rest in counts(ts[1:], n-x*ts[0]):
                yield [x]+rest
def ceildiv(a,b): return (a+b-1)//b
def knapsack(N,i,W):
    items=[];reward=0
    for k,w in sorted(W.items()):
        reward+=w;items.append((k,reward))
    dp=[0]*(N-i+1)
    for b in range(1,len(dp)):
        dp[b]=max([dp[b-1]]+[dp[b-k]+v for k,v in items if k<=b])
    return dp[-1]

def verify(d):
    N=d['N']; D=Fraction(*d['D']); S=d['S']; L=math.lcm(*range(1,N//2+1)); T=24576
    require(N==384 and D==Fraction(847,200) and S==10**6,'certificate parameters')
    for ts,aa,rhs in ROWS:
        require(ts==sorted(set(ts)) and 0<ts[0]<=ts[-1]<96 and len(ts)==len(aa)
                and all(a>=0 for a in aa) and sum(aa)==192 and 768<=rhs<=1536,'coverage row')
    scalar_checks=0
    for ts,aa,rhs in ROWS[6:]:
        levels=[sum(aa[:j+1]) for j in range(len(aa))]
        for ns in counts(ts,191):
            s=sum(v*x for v,x in zip(levels,ns)); q=sum(v*v*x for v,x in zip(levels,ns))
            m=max([v for v,x in zip(levels,ns) if x]+[0])
            require(s*s-q<=(rhs-768)*(s-m),'scalar tuple')
            scalar_checks+=1
    capset={x['i'] for x in d['caps']}
    need={i for i in range(1,N//2+1) if D.denominator*N*N<=D.numerator*i*(N+1-i)}
    require(need<=capset and len(capset)==len(d['caps']),'cap coverage')
    require(all(0<=r<len(ROWS) and len(qs)==len(ROWS[r][0]) and all(q==0 for q in qs) and m>=0
                for r,qs,m in d['tests']),'nonnegative ordinary coverage tests')
    gaps=[]
    for cap in d['caps']:
        i=cap['i']; eta=cap['eta']; v=dict(cap['v']); W={k:w for k,w,u in cap['w']}; U={k:u for k,w,u in cap['w']}
        require(1<=i<=N//2 and eta>=0 and all(1<=j<=i and x>=0 for j,x in v.items())
                and (eta>0 or not v),'energy data')
        require(len(v)==len(cap['v']) and len(W)==len(cap['w']) and all(1<=k<i and w>0 and U[k]>=0 for k,w in W.items()),'packing data')
        en=sum(a*b*N*(L//max(j,k)) for j,a in v.items() for k,b in v.items())
        kn=knapsack(N,i,W)
        rhs=ceildiv(D.numerator*eta*(N+1-i),D.denominator*N)+(ceildiv(en,L*eta) if eta else 0)+ceildiv(D.numerator*kn,D.denominator)+sum(ceildiv(U[k]**2,w) for k,w in W.items())
        for j in range(1,i+1):
            c=0
            for r,qs,m in d['tests']:
                ts,aa,rr=ROWS[r]
                c+=m*(128*sum(a for t,a in zip(ts,aa) if t*N//192<j)-16*rr)
            hv=sum(N*(L//max(j,k))*a for k,a in v.items())
            fu=N*(L//j)*sum(u for k,u in U.items() if k<j)
            gap=L*c+2*T*(hv+fu)-T*L*rhs
            require(gap>0,('nonpositive separation',i,j,gap))
            gaps.append((gap,i,j))
    g,i,j=min(gaps)
    print('PASS:',scalar_checks,'scalar tuple checks;',len(d['caps']),'caps;',len(gaps),'bin inequalities')
    print('minimum normalized margin',Fraction(g,T*L*S),'at cap',i,'bin',j)
    return Fraction(g,T*L*S)

if __name__=='__main__':
    verify(json.loads(Path(__file__).with_name('medial-cap-65.json').read_text()))
