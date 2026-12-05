#!/usr/bin/env python3
"""Independent coverage counts and terminal-factorization diagnostics."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import random
import sys

T=47
KS=((2,1,1),(2,2,0),(3,1,0))

def budget_counts():
    # Each allowed unordered double-path split is one distinct item type.
    # Arbitrary multiplicity per type; append one single path of length >=1.
    dp=[[0]*(T+1) for _ in range(4)]
    dp[0][0]=1
    for a in range(1,T+1):
        for b in range(a,T+1):
            c=a+b-2
            if not 1<=c<=T: continue
            for k in range(1,4):
                for s in range(c,T+1): dp[k][s]+=dp[k-1][s-c]
    return [[sum(dp[k][:t]) for t in range(T+1)] for k in range(4)]

def counts(ks,B):
    out=Counter();groups=0
    for ts in product(*(range(k+1,T+1) for k in ks)):
        if sum(ts)>T or any(ks[i]==ks[i+1] and ts[i]>ts[i+1] for i in range(2)):continue
        groups+=1
        n=sum(ts)+3
        out[n]+=B[ks[0]][ts[0]]*B[ks[1]][ts[1]]*B[ks[2]][ts[2]]
    return out,groups

def check_log(path,mode,B):
    lines=Path(path).read_text().splitlines();header=lines[0].split();tail=lines[-1].split()
    expected,groups=counts(KS[mode],B);total=sum(expected.values())
    assert header[:2]==['mode',str(mode)] and int(header[3])==groups and int(header[5])==total
    actual={int(s.split()[1]):int(s.split()[3]) for s in lines if s.startswith('order ')}
    assert actual==expected
    cursor=0;intervals=0;nodes=leaves=point=axis=0;largest=-10**100;depth=0
    for s in lines:
        if not s.startswith('interval '):continue
        a=s.split();assert int(a[1])==cursor;cursor=int(a[2]);intervals+=1
        d={a[i]:int(a[i+1]) for i in range(3,len(a),2)}
        assert d['covered']==total and d['upper']<0
        nodes+=d['nodes'];leaves+=d['leaves'];point+=d['point'];axis+=d['axis'];largest=max(largest,d['upper']);depth=max(depth,d['maxdepth'])
    assert cursor==3926 and tail[:3]==['PASS','mode',str(mode)]
    assert {tail[i]:int(tail[i+1]) for i in range(3,len(tail),2)}==dict(intervals=intervals,nodes=nodes,leaves=leaves,point=point,axis=axis,depth=depth,upper=largest)
    return total,groups,intervals

def prod(xs):
    v=1
    for x in xs:v*=x
    return v

def bracket(L,z):return sum(z**j for j in range(L))

def pc(branch,z):
    ell,pairs=branch;k=len(pairs)
    U=prod(bracket(a+b-1,z) for a,b in pairs)
    D=z**(ell+k-1)*prod(bracket(a,z)*bracket(b,z)-bracket(a-1,z)*bracket(b-1,z) for a,b in pairs)
    return (U-z*D)/(1-z),(U-D)/(1-z)

def count_by_hubs(branches,q):
    # Direct hub assignments, not the transfer eigenvalues. Path extension
    # counts by elementary color-state dynamic programming.
    def walk(L,s,t):
        dp=[int(i==s) for i in range(q)]
        for _ in range(L):dp=[sum(dp)-dp[i] for i in range(q)]
        return dp[t]
    ans=0
    for s,t in product(range(q),repeat=2):
        val=1
        for ell,pairs in branches:
            bv=0
            for inner in product(range(q),repeat=len(pairs)):
                colors=(s,)+inner+(t,)
                term=walk(ell,colors[0],colors[1])
                for i,(a,b) in enumerate(pairs,1):term*=walk(a,colors[i],colors[i+1])*walk(b,colors[i],colors[i+1])
                bv+=term
            val*=bv
        ans+=val
    return ans

def diagnostics():
    rng=random.Random(49);tests=0
    for ks in KS:
        for _ in range(24):
            branches=[]
            for k in ks:
                pairs=[]
                for _ in range(k):
                    a,b=1+rng.randrange(4),1+rng.randrange(4)
                    if a==b==1:b=2
                    pairs.append((a,b))
                branches.append((1+rng.randrange(5),pairs))
            M=sum(ell+sum(a+b for a,b in pairs) for ell,pairs in branches);n=M-5
            for q in (2,3,4):
                z=F(1,1-q);r=[pc(b,z) for b in branches]
                h=prod(p for p,c in r)-z*prod(c for p,c in r)
                signed=(-1)**n*(1-z)*z**(-n)*h
                assert signed==count_by_hubs(branches,q)
                tests+=1
    return tests

if __name__=='__main__':
    B=budget_counts();total=groups=intervals=0
    if len(sys.argv)!=4:raise SystemExit('usage: check_theta_bundles_agent49.py mode0.log mode1.log mode2.log')
    for i,path in enumerate(sys.argv[1:]):
        t,g,a=check_log(path,i,B);total+=t;groups+=g;intervals+=a
    print('PASS indexed profiles',total,'branch-budget groups',groups,'intervals',intervals,'literal hub-color checks',diagnostics())
