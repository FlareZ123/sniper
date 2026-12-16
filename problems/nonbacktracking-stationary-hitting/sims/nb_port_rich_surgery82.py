"""Exact rational diagnostics for port-rich / articulation-rich surgery.
No external dependencies. Universal theorem is analytic, not a census.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import defaultdict
from random import Random
from math import prod

LAM=F(1,6)

def conn(n,E,ignore=-1):
    seen={0};queue=[0];adj=[[] for _ in range(n)]
    for i,(a,b) in enumerate(E):
        if i!=ignore:adj[a].append(b);adj[b].append(a)
    for a in queue:
        for b in adj[a]:
            if b not in seen:seen.add(b);queue.append(b)
    return len(seen)==n

def components(n,E,omit):
    adj=[[] for _ in range(n)]
    for a,b in E:
        if a!=omit and b!=omit:adj[a].append(b);adj[b].append(a)
    seen={omit};cs=[]
    for root in range(n):
        if root in seen:continue
        c=[root];seen.add(root)
        for a in c:
            for b in adj[a]:
                if b not in seen:seen.add(b);c.append(b)
        cs.append(c)
    return cs

def threshold(d):
    return 1 if d<=4 else 2 if d==5 else 3 if d<=7 else 4 if d<=105 else 5

def C(d):return F(9,8) if d<=4 else F(13,12) if d==5 else F(16,15)
def k(delta):return F(7,12) if delta==1 else F(5,12) if delta==2 else F(35,144)
def h(s):return LAM*s*s+(1-LAM)*(s*s+(1-s)*(1-s))/2

def check(n,E,loops,beta,portmass):
    d=beta.copy()
    for a,b in E:d[a]+=1;d[b]+=1
    for a in loops:d[a]+=2
    assert all(x>=3 for x in d)
    assert all(v in loops or beta[v]+len(components(n,E,v))>=threshold(d[v]) for v in range(n))
    c=[1/(1-F(1,d[a])-F(1,d[b])) for a,b in E]
    mu=[sum(row) for row in portmass]
    assert sum(mu)==1 and sum(beta)>=4
    trees=[]
    for inds in combinations(range(len(E)),n-1):
        T=[E[i] for i in inds]
        if conn(n,T):trees.append((inds,T,prod(c[i] for i in inds)))
    Z=sum(w for _,_,w in trees)
    means=defaultdict(F);second=defaultdict(F);reserve=F(0);cost=F(0);supp=F(0)
    omit=F(0);forests=0
    for inds,T,w in trees:
        prob=w/Z;selected=set(inds)
        for v in range(n):
            cs=components(n,T,v);delta=len(cs)+beta[v]
            g=F(1,delta)-F(1,d[v])-(F(1,3) if delta==1 else 0)
            cost+=prob*g;omit+=prob*(d[v]-delta)
            J=1-sum(x*x for x in portmass[v]);rv=F(0);vg=F(0)
            for cc in cs:
                cc=set(cc);s=sum(mu[i] for i in cc)
                j=[i for i,(a,b) in enumerate(E) if (a==v and b in cc) or (b==v and a in cc)]
                assert j and len(selected.intersection(j))==1
                norm=sum(c[i] for i in j);variance=1-sum((c[i]/norm)**2 for i in j)
                if len(j)>=2:assert variance>=1-C(d[v])/len(j)
                else:assert variance==0
                vg+=variance;rv+=variance*h(s);J-=s*s
                for i in j:
                    if i in selected:
                        means[v,i]+=prob*s;second[v,i]+=prob*s*s
            assert J>=0
            if delta<=2:supp+=prob*J;rv+=J
            assert rv>=k(delta)*vg
            O=d[v]-delta
            if v not in loops:
                if O:assert vg>=1-C(d[v])/(O+1) and rv>g
                else:assert rv==g or rv>g
            else:assert rv-g+loops.count(v)>0
            reserve+=prob*rv;forests+=1
    pairvar=sum(second[key]-mean*mean for key,mean in means.items())
    assert pairvar+supp>=reserve
    rank=len(E)+len(loops)-n+1
    assert omit==2*rank
    margin=pairvar+supp-cost+len(loops)
    assert margin>0
    return len(trees),forests,margin

def main():
    for d in range(3,8):
        for delta in range(threshold(d),d):
            O=d-delta;g=F(1,delta)-F(1,d)-(F(1,3) if delta==1 else 0)
            assert k(delta)*(1-C(d)/(O+1))>g
    for O in range(1,102):assert -60*O*O+6100*O-560>0
    rng=Random(8211);cases=0;tv=0;fv=0;min_gap=None;parallel=0;loop_cases=0;high=0;max_d=0
    # Noncactus K5, all internal degrees four, arbitrarily many ports.
    configs=[(5,list(combinations(range(5),2)),[],[0,1,2,3,200]),
             (7,list(combinations(range(4),2))+list(combinations((0,4,5,6),2)),[],[1,1,1,1,1,1,1]),
             (2,[(0,1),(0,1)], [0,0,1],[0,200])]
    for _ in range(57):
        n=rng.randrange(3,7);E=[(i,(i+1)%n) for i in range(n)];d=[2]*n;loops=[]
        for _ in range(rng.randrange(6)):
            a,b=rng.sample(range(n),2);E.append((a,b));d[a]+=1;d[b]+=1
        for v in range(n):
            if rng.randrange(5)==0:loops.append(v);d[v]+=2
        beta=[]
        for v in range(n):
            b=rng.choice([0,1,2,3,4,6,12,100,200])
            while d[v]+b<3 or (v not in loops and b+len(components(n,E,v))<threshold(d[v]+b)):b+=1
            beta.append(b)
        if sum(beta)<4:beta[0]+=4
        configs.append((n,E,loops,beta))
    for n,E,loops,beta in configs:
        assert all(conn(n,E,i) for i in range(len(E)))
        d=beta.copy()
        for a,b in E:d[a]+=1;d[b]+=1
        for a in loops:d[a]+=2
        max_d=max(max_d,max(d));high+=max(d)>5
        if len(set(tuple(sorted(e)) for e in E))<len(E):parallel+=1
        if loops:loop_cases+=1
        for mode in range(3):
            t=sum(beta)
            if mode==0:
                raw=[0]*t;raw[rng.randrange(t)]=1
            elif mode==1:raw=[1]*t
            else:raw=[rng.randrange(11) for _ in range(t)]
            if not sum(raw):raw[0]=1
            x=[F(a,sum(raw)) for a in raw];portmass=[];p=0
            for b in beta:portmass.append(x[p:p+b]);p+=b
            nt,nf,gap=check(n,E,loops,beta,portmass);tv+=nt;fv+=nf
            min_gap=gap if min_gap is None else min(min_gap,gap)
        cases+=1
    print('PASS',cases,'kernels;',3*cases,'port mixtures;',tv,'tree visits;',fv,'star-forest visits;')
    print(parallel,'parallel kernels;',loop_cases,'loop kernels;',high,'original degree>5 kernels; max degree',max_d,'; min diagnostic gap',min_gap)

if __name__=='__main__':main()
