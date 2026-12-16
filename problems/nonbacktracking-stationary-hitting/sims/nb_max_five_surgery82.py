"""Exact scalar and weighted-tree diagnostics for conditional-forest surgery."""
from fractions import Fraction as F
from itertools import combinations
from collections import defaultdict
from random import Random
from math import prod

LAM=F(3,16);EPS=F(1,2000)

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

def h(x):return LAM*x*x+(1-LAM)*(x*x+(1-x)*(1-x))/2

def check(n,E,loops,beta,portmass):
    d=beta.copy()
    for a,b in E:d[a]+=1;d[b]+=1
    for a in loops:d[a]+=2
    assert all(3<=x<=5 for x in d)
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
            J=1-sum(x*x for x in portmass[v]);rv=F(0)
            for C in cs:
                C=set(C);x=sum(mu[i] for i in C)
                j=[i for i,(a,b) in enumerate(E) if (a==v and b in C) or (b==v and a in C)]
                assert j and len(selected.intersection(j))==1
                norm=sum(c[i] for i in j);variance=1-sum((c[i]/norm)**2 for i in j)
                rv+=variance*h(x);J-=x*x
                for i in j:
                    if i in selected:
                        means[v,i]+=prob*x;second[v,i]+=prob*x*x
            assert J>=0
            if delta<=2:supp+=prob*J;rv+=J
            if v not in loops:assert rv-g>=EPS*(d[v]-delta)
            else:assert rv-g+1>=EPS*(d[v]-delta)
            reserve+=prob*rv;forests+=1
    pairvar=sum(second[key]-mean*mean for key,mean in means.items())
    assert pairvar+supp>=reserve
    rank=len(E)+len(loops)-n+1
    assert omit==2*rank
    assert pairvar+supp-cost+len(loops)>=F(rank,1000)
    return len(trees),forests,pairvar+supp-cost+len(loops)

def main():
    for d in range(3,6):
        for delta in range(1,d):
            O=d-delta;v=1-F(36,35*(O+1))
            g=F(1,delta)-F(1,d)-(F(1,3) if delta==1 else 0)
            fac=F(19,32) if delta==1 else F(13,32) if delta==2 else F(247,1024)
            assert fac*v-g>=EPS*O
    rng=Random(8210);cases=0;tv=0;fv=0;min_gap=None;parallel=0;loop_cases=0;five=0
    while cases<90:
        n=rng.randrange(3,7)
        # Start with a cycle, add arbitrary labelled chords and parallel edges.
        E=[(i,(i+1)%n) for i in range(n)];d=[2]*n;loops=[]
        for _ in range(rng.randrange(7)):
            a,b=rng.sample(range(n),2)
            if d[a]<5 and d[b]<5:E.append((a,b));d[a]+=1;d[b]+=1
        for v in range(n):
            if d[v]<=3 and rng.randrange(5)==0:loops.append(v);d[v]+=2
        beta=[rng.randrange(max(0,3-x),6-x) for x in d]
        if sum(beta)<4:continue
        assert all(conn(n,E,i) for i in range(len(E)))
        if len(set(tuple(sorted(e)) for e in E))<len(E):parallel+=1
        if loops:loop_cases+=1
        if any(a+b==5 for a,b in zip(d,beta)):five+=1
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
    print(parallel,'parallel kernels;',loop_cases,'loop kernels;',five,'degree-five kernels; min diagnostic gap',min_gap)

if __name__=='__main__':main()
