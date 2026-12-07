#!/usr/bin/env python3
"""Independent checks; pure Python. Unbounded proof in manuscript."""
from collections import defaultdict
from itertools import product
from math import gcd, comb
from random import Random
from functools import lru_cache


def same(s):
    return sum(a == b for a,b in zip(s,s[1:]+s[:1])) if s else 0


@lru_cache(None)
def nc(n):
    if n == 0:return ((),)
    out=[]
    for mask in range(1<<(n-1)):
        b=(0,)+tuple(i for i in range(1,n) if mask>>(i-1)&1)
        starts=tuple(i+1 for i in b); ends=b[1:]+(n,)
        for p in product(*(nc(e-a) for a,e in zip(starts,ends))):
            out.append((b,)+tuple(tuple(i+a for i in block) for a,part in zip(starts,p) for block in part))
    return tuple(out)


def word_checks():
    count=0
    for n in range(1,9):
        for s in product((-1,1),repeat=n):
            d=same(s)
            for p in nc(n):
                g=0
                for b in p:g=gcd(g,sum(s[i] for i in b))
                if g>=2:assert d>=g,(s,p,g,d)
                count+=1
    return count


def graph(m):
    x=len(m)+1;E=[];v=x
    for i,k in enumerate(m):
        for _ in range(k):
            E.extend(((i,v),(i+1,v)));v+=1
    return x,v,E


def expected(j,h,cap):
    if j==2:return (2*h-3)**3*((h-1)**2 if cap==3 else 1)
    return (-3)**(j-3)*(2*h-3)**2*(h-3)**2*((h-1)**2 if cap==3 else 1)


def literal(m):
    """All non-isolated-Y edge subsets, independently of interval DP."""
    x,n,E=graph(m);j=n-2*x;coeff=defaultdict(int)
    for st in product((1,2,3),repeat=n-x):
        p=list(range(n));w=[-1]*x+[1]*(n-x)
        def root(v):
            while p[v]!=v:v=p[v]
            return v
        def join(a,b):
            a,b=root(a),root(b)
            if a!=b:p[b]=a;w[a]+=w[b]
        e=0
        for k,a in enumerate(st):
            if a&1:join(*E[2*k]);e+=1
            if a&2:join(*E[2*k+1]);e+=1
        d=[w[i] for i in range(n) if p[i]==i]
        if all(z%j==0 for z in d):
            assert d.count(j)==1 and set(d)<={0,j}
            coeff[len(d)-1]+=(-1)**e
    return coeff


def transfer(m,h):
    """Integer weighted all-partition DP; no tail cutoff assumed."""
    n=len(m)+1;j=sum(m)-n;dp=[defaultdict(int) for _ in range(n)];dp[0][(0,0)]=1;ans=0
    for l in range(n):
        for (incoming,flag),v in dp[l].items():
            inner=0;weight=1
            for r in range(l,n):
                if r>l:inner+=m[r-1]-1;weight*= -3 if m[r-1]==2 else 1
                for b in range(m[r]+1 if r<n-1 else 1):
                    d=inner-1+incoming+b
                    if d not in (0,j) or flag+(d==j)>1:continue
                    w=v*weight*h;f=flag+(d==j)
                    if r==n-1:
                        if f==1:ans+=w
                    else:
                        w*=(-1)**m[r]*comb(m[r],b);dp[r+1][(m[r]-b,f)]+=w
    assert ans%h==0
    return ans//h


def graph_checks():
    rng=Random(344082);tested=sub=0
    for _ in range(500):
        order=list(range(4));sgn=[-1,1,-1,1];E=[(i,(i+1)%4) for i in range(4)]
        c=1;off=0;subcubic=rng.choice((True,False));blockverts=set(order)
        for _ in range(rng.randrange(1,20)):
            deg=[0]*len(sgn)
            for a,b in E:deg[a]+=1;deg[b]+=1
            a=rng.choice([v for v in order if not subcubic or deg[v]<3]);L=rng.randrange(1 if subcubic else 0,7);k=rng.randrange(2,7)*2
            seq=[];last=a
            for i in range(L+k-1):
                v=len(sgn);sgn.append(-sgn[last]);E.append((last,v));seq.append(v);last=v
            w=seq[L-1] if L else a;E.append((last,w));off+=max(0,L-1);c+=1
            blockverts.update(seq[max(0,L-1):]);blockverts.add(w)
            i=order.index(a);order[i+1:i+1]=seq
            p={v:i for i,v in enumerate(order)}
            for i,(a,b) in enumerate(E):
                a,b=sorted((p[a],p[b]))
                for u,v in E[:i]:
                    u,v=sorted((p[u],p[v]));assert not(a<u<b<v or u<a<v<b)
            d=same(tuple(sgn[v] for v in order));assert d<=c-1
            assert len(sgn)>=3*c+1
            if subcubic:
                assert d<=off and len(sgn)>=4*c+off and off==len(sgn)-len(blockverts);sub+=1
            tested+=1
    return tested,sub


def main():
    print('noncrossing word/partition checks',word_checks(),flush=True)
    print('outerplane insertions, subcubic subset',graph_checks(),flush=True)
    for cap in (3,4):
        for j in (2,3):
            m=[2,1]*j+[2] if cap==3 else [2]*(j+1);coeff=literal(m)
            for h in (4,9,25,81):assert sum(v*h**k for k,v in coeff.items())==expected(j,h,cap)
            print('literal cap,j,polynomial',cap,j,dict(sorted(coeff.items())),flush=True)
    checks=0
    for cap in (3,4):
        for j in range(2,101):
            m=[2,1]*j+[2] if cap==3 else [2]*(j+1);x,n,E=graph(m);assert n==(5 if cap==3 else 3)*j+4
            for h in (4,9,25,81,104):
                assert transfer(m,h)==expected(j,h,cap),(cap,j,h);checks+=1
    print('integer transfer/formula checks',checks)

if __name__=='__main__':main()
