#!/usr/bin/env python3
"""Literal support-ideal check of the disconnected nested-pair cancellation.
Uses the same exact finite-field support recurrence as balanced separator20,
but enumerates every singular pair and checks each one's own contribution.
The diagnostic is not the analytic proof.
"""
from forest_balanced_separator20 import bits, partition, split_root
from functools import lru_cache
from random import Random
from itertools import combinations

def generate(d, rank, rng):
    L=2*d+1
    u=rng.randrange(15,50);M=9*u;a=3*u;S=3*u
    while True:
        leafw=partition(S,L,rng);w=max(leafw)
        if w<a-6:break
    center=rng.randrange(w+1,a-3);R=a-center
    nl=rng.randrange(1,min(3,d+1)+1);nr=rng.randrange(1,min(3,d+2,R)+1)
    weights=[center]+partition(a,nl,rng)+partition(R,nr,rng)
    left=list(range(1,nl+1));right=list(range(nl+1,nl+nr+1));arcs=[(left[0],0),(right[0],0)]
    for side in (left,right):
        for i in range(1,len(side)):
            x,y=rng.choice(side[:i]),side[i];arcs.append((x,y) if rng.randrange(2) else (y,x))
    def attach(side,count):
        deg={v:sum(v in e for e in arcs) for v in side}
        pending=[v for v in side if deg[v]==1]
        if len(pending)>count:return None
        return pending+[rng.choice(side) for _ in range(count-len(pending))]
    pl,pr=attach(left,d),attach(right,d+1)
    if pl is None or pr is None:return generate(d,rank,rng)
    ninternal=len(weights)
    for pa,w0 in zip(pl+pr,leafw):
        arcs.append((pa,len(weights)));weights.append(w0)
    assert sum(weights)==M and sum(leafw)==S
    return weights,arcs,ninternal,left,right,rank

def check(weights,arcs,ninternal,left,right,rank):
    N=len(weights);full=(1<<N)-1;J=(1<<ninternal)-1;A=sum(1<<i for i in left);B=J^A
    M=sum(weights);r=rank-1;L=N-ninternal;S=sum(weights[ninternal:]);K=((r*(L-1)-1)*M+S)//2
    adj=[0]*N;out=[0]*N
    for a,b in arcs:adj[a]|=1<<b;adj[b]|=1<<a;out[a]+=1
    E=[weights[i]+M*r*(1-out[i]) for i in range(N)]
    def es(mask):return sum(E[i] for i in bits(mask))
    p,x=split_root(K)
    def mono(e):return pow(x,(-e)%K,p)
    def inv(z):assert z%p;return pow(z%p,-1,p)
    @lru_cache(None)
    def comps(mask):
        ans=[]
        while mask:
            seen=0;todo=mask&-mask
            while todo:
                z=todo&-todo;todo^=z
                if seen&z:continue
                seen|=z;todo|=adj[z.bit_length()-1]&mask&~seen
            ans.append(seen);mask^=seen
        return tuple(ans)
    ideals=[mask for mask in range(1<<N) if all(not(mask>>b&1) or mask>>a&1 for a,b in arcs)]
    proper=[i for i in ideals if i and i!=full and len(comps(i))==1]
    singular=[i for i in proper if es(i)%K==0]
    assert A in singular and J in singular
    pairs=[(u,v) for u,v in combinations(singular,2) if not(u&v) or u&v in (u,v)]
    assert all(J in (u,v) for u,v in pairs)
    others=[v if u==J else u for u,v in pairs]
    assert A in others and all(u&J==u for u in others)
    connected=[u for u in others if len(comps(J^u))==1]
    assert connected==[A]
    # Map each support family's top coefficient by the exact set of singular
    # proper connected ideals it contains. The ordinary proper support-ideal
    # recursion does not use a residue-factorization assumption.
    @lru_cache(None)
    def rec(mask):
        ans={}
        for i in ideals:
            if i==mask or i&mask!=i:continue
            cur={():1}
            for c in comps(i):
                cc=rec(c);e=es(c);z=mono(e)
                if z==1:
                    assert e<0 and e%K==0
                    cc={tuple(sorted(k+(c,))):v*inv(-e//K)%p for k,v in cc.items()}
                else:cc={k:v*z*inv(1-z)%p for k,v in cc.items()}
                nxt={}
                for a,u in cur.items():
                    for b,v in cc.items():
                        k=tuple(sorted(a+b));assert len(k)<=2 and len(set(k))==len(k)
                        nxt[k]=(nxt.get(k,0)+u*v)%p
                cur=nxt
            for k,v in cur.items():ans[k]=(ans.get(k,0)+v)%p
        return ans
    actual=rec(full)
    def cutprod(block):
        prod=1
        for a,b in arcs:
            if not (block>>a&1 and block>>b&1):continue
            seen=1<<a;todo=seen
            while todo:
                z=todo&-todo;todo^=z
                new=adj[z.bit_length()-1]&block&~seen&~(1<<b);seen|=new;todo|=new
            prod=prod*inv(1-mono(es(seen)))%p
        return prod
    expected=inv(2)*(1-mono(rank*M))*cutprod(A)*cutprod(B)%p
    for i in range(ninternal,N):expected=expected*inv(1-mono(E[i]))%p
    assert expected and actual[tuple(sorted((A,J)))]==expected
    for u in others:
        if u!=A:assert actual.get(tuple(sorted((u,J))),0)==0
    return len(singular),len(others)-1,len(ideals)

def main():
    rng=Random(20261213201);tot=[0,0,0];count=0
    for d in (2,3,4):
        for rank in (2,3,4):
            for _ in range(4):
                res=check(*generate(d,rank,rng));tot=[a+b for a,b in zip(tot,res)];count+=1
    print('PASS',count,'trees;',tot[0],'singular ideals;',tot[1],'disconnected nested pairs;',tot[2],'support ideals')
    # Explicit second nested pair: 5+13+12=30, leaving two disconnected
    # internal branches of masses 25 and 5. The old direct-leaf hypothesis
    # fails (zero directly attached left leaves, one on the right).
    weights=[13,5,25,12,5]+[6]*5
    arcs=[(1,0),(3,0),(1,2),(3,4),(2,5),(2,6),(3,7),(4,8),(4,9)]
    res=check(weights,arcs,5,[1,2],[3,4],2)
    assert res==(3,1,116)
    print('PASS explicit disconnected nested-pair witness',res)

if __name__=='__main__':main()
