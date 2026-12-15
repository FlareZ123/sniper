#!/usr/bin/env python3
"""Exact small-graph separator for heterogeneous reverse residual rows.
All arithmetic Fraction/integer. The cut enumeration is independent of
weighted_residual27.cpp's augmenting-path algorithm."""
from fractions import Fraction as F
import random

def cut_lines(adj, nb):
    """Integer (intercept,slope) mincut lines for each source prefix."""
    lines=[]
    for j in range(1,len(adj)+1):
        masks=[0]*(1<<j)
        for s in range(1,1<<j):
            v=s&-s;i=v.bit_length()-1
            masks[s]=masks[s^v]|adj[i]
        best={}
        for s,m in enumerate(masks):
            a=j-s.bit_count();b=m.bit_count()
            best[b]=min(a,best.get(b,j))
        lines.append(tuple((a,b) for b,a in best.items()))
    return lines

def prefix_flows(lines,tau):
    return [min(a+b*tau for a,b in ls) for ls in lines]

def eval_tau(lines,price,mean_y,mean_b,nb,tau,full_only=False):
    base=len(price)*mean_y-sum(price)-tau*nb*mean_b
    old=F(0);weighted=F(0);ans=None
    for j,(p,f) in enumerate(zip(price,prefix_flows(lines,tau))):
        assert f>=old
        weighted+=p*(f-old);old=f
        if f and (not full_only or j==len(price)-1):
            z=(base+weighted)/f
            if ans is None or z>ans[0]:ans=(z,tau,f,j+1)
    return ans

def optimal(adj,nb,price,mean_y,mean_b,full_only=False,full_breakpoints=False):
    """Best lower bound on fixed deficit at a nonnegative seed.
    Returns (bound,tau,coupled_mass,prefix_length), or None if no edges.
    Assumes direct aggregate cap inequality holds at seed."""
    assert len(adj)==len(price)>0 and nb>0
    assert all(0<=a<1<<nb for a in adj) and all(x>=0 for x in price)
    assert 0<=len(price)*mean_y<=sum(price) and mean_b>=0
    order=sorted(range(len(price)),key=lambda i:-price[i])
    adj=[adj[i] for i in order];price=[price[i] for i in order]
    lines=cut_lines(adj,nb)
    if full_breakpoints:
        ls=lines[-1];ratios=set()
        for a,b in ls:
            for c,d in ls:
                if b!=d and (t:=F(c-a,b-d))>0:
                    val=a+b*t
                    if val==min(i+j*t for i,j in ls):ratios.add(t)
    else:
        ratios={F(a,b) for a in range(1,len(adj)+1) for b in range(1,nb+1)}
    vals=[eval_tau(lines,price,mean_y,mean_b,nb,t,full_only) for t in ratios]
    vals=[v for v in vals if v is not None]
    return max(vals) if vals else None

def brute(adj,nb,price,mean_y,mean_b,p,q):
    """Independent exhaustive DP over all assignments of integer clones."""
    A=len(adj);C=q*(A*mean_y-sum(price))-p*nb*mean_b
    states={(0,)*nb:F(0)}
    for i in range(A):
        for _ in range(q):
            nxt=dict(states)
            for load,w in states.items():
                for j in range(nb):
                    if adj[i]>>j&1 and load[j]<p:
                        v=list(load);v[j]+=1;v=tuple(v);z=w+price[i]
                        if v not in nxt or z>nxt[v]:nxt[v]=z
            states=nxt
    return max(((C+w)/sum(load) for load,w in states.items() if sum(load)),default=None)

def test():
    rng=random.Random(27025);checks=0;strict_mass=None;strict_ratio=None
    for k in range(900):
        a=rng.randrange(1,5);b=rng.randrange(1,5)
        adj=[rng.randrange(1<<b) for i in range(a)]
        if not any(adj):continue
        price=[F(rng.randrange(0,13),12) for i in range(a)]
        y=sum(price)/a*F(rng.randrange(3,11),10);d=F(rng.randrange(0,7),12)
        opt=optimal(adj,b,price,y,d)
        order=sorted(range(a),key=lambda i:-price[i]);aa=[adj[i] for i in order];pp=[price[i] for i in order]
        lines=cut_lines(aa,b)
        for p,q in ((1,1),(1,2),(2,1),(2,3),(3,2)):
            v=eval_tau(lines,pp,y,d,b,F(p,q));ref=brute(adj,b,price,y,d,p,q)
            assert (None if v is None else v[0])==ref
            assert ref is None or ref<=opt[0]
            checks+=1
        mass=optimal(adj,b,price,y,d,full_only=True)
        ratio=optimal(adj,b,price,y,d,full_breakpoints=True)
        if strict_mass is None and opt[0]>mass[0]:strict_mass=(adj,b,price,y,d,opt,mass)
        if strict_ratio is None and ratio is not None and opt[0]>ratio[0]:strict_ratio=(adj,b,price,y,d,opt,ratio)
    assert strict_mass is not None and strict_ratio is not None
    # Positive strict separation: prefix ratios are genuinely needed.
    adj=[6,7,7,9,3];b=4;price=[F(1,12),F(1,6),F(7,12),F(7,12),F(1,12)]
    opt=optimal(adj,b,price,F(6,25),F(1,4))
    ratio=optimal(adj,b,price,F(6,25),F(1,4),full_breakpoints=True)
    assert opt[0]==F(11,60) and ratio[0]==F(7,240)
    print('Exact parametric residual checks',checks)
    print('Strict improvement over maximum mass:',strict_mass)
    print('Strict positive improvement over full-fibre breakpoints:',opt,ratio)
if __name__=='__main__':test()
