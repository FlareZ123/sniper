#!/usr/bin/env python3
"""Three-step local sufficient criterion via run-covering double tokens."""
from itertools import combinations
from random import Random
from math import comb
import argparse
from cyclic_time3_tokens_agent8 import gaps,good2

def run_list(A,m):
    p=sorted(A-{m})
    return [[x%m for x in range(a+1,b)] for a,b in zip(p,p[1:]+[p[0]+m])]

def local(A,r,k):
    q=r-1;m=r*k-1;A=set(A);z=m in A;s=q if z else q-1
    runs=run_list(A,m);long=[i for i,R in enumerate(runs) if len(R)>q]
    p=len(long);L=q*(k-1)
    if not p:return None
    if p>s or max(len(runs[i])-q for i in long)+p>q+1:return None
    if k==2:return None
    extras=s-p
    C=[x for R in runs for x in R];M=len(C)
    offset={x:i for i,x in enumerate(C)}
    mandatory={}; reserved=None
    if not extras:
        start=C[0];fixed={}
    elif p==1:
        i=long[0];e=len(runs[i])-q
        pair=runs[i][e-1];start=C[(offset[pair]+2)%M]
        fixed={i:pair};reserved=q+extras
        assert reserved<=M-2
    else:
        i,j=long[:2]
        e=len(runs[i])-q
        pair1=runs[i][e-1];pair2=runs[j][q-1]
        G=(offset[pair2]-(offset[pair1]+2))%M
        if (G-extras+1)%q==0:
            pair1=runs[i][e];G-=1
        assert G>=q+extras and (G-extras+1)%q!=0,(A,r,k,p,s,G,extras)
        start=C[(offset[pair1]+2)%M];fixed={i:pair1,j:pair2};reserved=q+extras
    startidx=offset[start];C=C[startidx:]+C[:startidx];idx={x:i for i,x in enumerate(C)}
    candidates={}
    for i in long:
        e=len(runs[i])-q
        points=[fixed[i]] if i in fixed else runs[i][e-1:q]
        candidates[i]=[]
        for pair in points:
            u=idx[pair]
            assert u+1<M
            before=sum(idx[fixed[j]]<u if j in fixed else idx[runs[j][0]]<u for j in long if j!=i)
            if reserved is not None:
                assert u>=reserved
                before+=extras
            token=u-before
            candidates[i].append((token%q,pair,token))
    used=set()
    for i in list(fixed)+[i for i in long if i not in fixed]:
        opt=next(((c,a,t) for c,a,t in candidates[i] if c not in used),None)
        assert opt is not None,(A,r,k,p,s,fixed,candidates,used)
        c,a,t=opt;used.add(c);mandatory[idx[a]]=t
    reserve_marks=set([i for i in range(q) if i not in used][:extras])
    assert len(reserve_marks)==extras
    W=[set() for i in range(q)];pos=0
    for t in range(L):
        if pos in mandatory:
            assert t==mandatory[pos]
            width=2
        else:width=1+(t in reserve_marks)
        W[t%q].update(C[pos:pos+width]);pos+=width
    assert pos==M
    if not z:
        missing=next(i for i in range(q) if len(W[i])==k-1);W[missing].add(m)
    assert all(len(B)==k and good2(B,r,k) for B in W),(A,r,k,W,candidates,mandatory)
    assert set.union(*W)==set(range(m+1))-A
    return W

def main():
    p=argparse.ArgumentParser();p.add_argument('--seed',type=int,default=801605);p.add_argument('--samples',type=int,default=1000);a=p.parse_args();rng=Random(a.seed)
    total=forced=threshold=full=0
    for r in range(3,18):
        q=r-1
        for k in range(3,20):
            n=r*k;m=n-1
            if comb(n,k)<=2500:tests=combinations(range(n),k);full+=1
            else:tests=(rng.sample(range(n),k) for _ in range(a.samples))
            for T in tests:
                A=set(T);runs=run_list(A,m);N=sum(max(0,len(R)-q) for R in runs)
                W=local(A,r,k);total+=1;forced+=W is not None
                if m not in A and 0<N<=q-1:
                    assert W is not None;threshold+=1
    for _ in range(50000):
        q=rng.randrange(2,30);r=q+1;k=rng.randrange(3,50);z=rng.randrange(2);p=k-z;m=r*k-1
        G=[r]*p
        if z:G[rng.randrange(p)]+=q
        else:G[rng.randrange(p)]-=1
        for j in range(rng.randrange(q+1)):
            i=rng.randrange(p);v=rng.randrange(p)
            if G[i]>1:G[i]-=1;G[v]+=1
        A={sum(G[:i]) for i in range(p)}
        if z:A.add(m)
        W=local(A,r,k);total+=1;forced+=W is not None
    print(f'PASS {total} targets, {full} exhaustive parameter cases, {forced} constructed time-two witness partitions, {threshold} positive rim defects <=q-1; seed={a.seed}')
if __name__=='__main__':main()
