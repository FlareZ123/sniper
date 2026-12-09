#!/usr/bin/env python3
"""Exact diagnostics for the parity-impact theorem. No finite premise in proof."""
from itertools import product
from functools import lru_cache
from math import comb
import argparse
import random

@lru_cache(maxsize=300_000)
def moves(c):
    n=len(c); q=[0]
    for x in c: q.append(max(0,q[-1]+x-1))
    top=max((i for i,x in enumerate(c) if x==1),default=-1)
    out=[]
    for j in range(max(0,top),n):
        if c[j] != (1 if j==top else 2): continue
        b=j+1
        while b<=n and q[b]: b+=1
        if b>n: b=n+q[-1]
        d=b-j-1
        hits=tuple(i for i in range(j+1,min(b-1,n)) if c[i]==2)
        assert d == q[j+1]+2*len(hits), (c,j,d,q,hits)
        cc=c[:j]+(c[j]-1,)+c[j+1:]
        out.append((j,d,q[j+1],hits,cc))
    return tuple(out)

def histories(c,path=()):
    if not any(c):
        yield path
        return
    for j,d,q,hit,cc in moves(c):
        yield from histories(cc,path+((j,d,q,hit),))

def initial_q(c):
    q=[0]
    for x in c:q.append(max(0,q[-1]+x-1))
    return q[1:]

def audit(c,path,pi,record_long=False):
    n=len(c); q0=initial_q(c)
    twos=tuple(i for i,x in enumerate(c) if x==2)
    recorded={j:k for k,(j,d,q,hits) in enumerate(path) if d%2==pi and c[j]==2}
    assert len(recorded)==len(twos)
    hidden={j:k for k,(j,d,q,hits) in enumerate(path) if d%2!=pi and c[j]==2}
    assert len(hidden)==len(twos)
    known={k for k,(j,d,q,hits) in enumerate(path) if d%2==pi or (record_long and d>=3)}
    cap=sum((d-1)//2 for k,(j,d,q,hits) in enumerate(path) if k not in known and d>0)
    hh=[0]*n
    for k,(j,d,q,hits) in enumerate(path):
        if k not in known:
            for i in hits:
                assert k<recorded[i] and k<hidden[i]
                hh[i]+=1
    assert sum(hh)<=cap
    aa=[]; ss=[]; obs_q=[]
    for i in twos:
        k=recorded[i]; j,d,q,hits=path[k]
        T=sum(l>i and l<i+d and recorded[l]>k for l in twos)
        obs=d-2*T
        assert obs==q
        lower_known=sum(l<i<l+dd for a,(l,dd,qq,_) in enumerate(path[:k]) if a in known)
        A=q0[i]-obs-lower_known
        s=int(hidden[i]<k)
        assert A==hh[i]+s,(c,path,pi,i,A,hh[i],s)
        aa.append(A);ss.append(s);obs_q.append(obs)
    base=sum(max(0,a-1) for a in aa)
    m=sum(a>0 for a in aa)
    dev=sum(a>0 and s==0 for a,s in zip(aa,ss))
    assert sum(hh)==base+dev and dev<=cap-base
    generic=sum(comb(m,k) for k in range(min(m,cap-base)+1))
    if cap==0: assert ss==[int(a>0) for a in aa] and generic==1
    sharp=generic
    if pi==1:
        z=sum(d==0 for _,d,_,_ in path)-sum(x==1 and q==0 for x,q in zip(c,q0))
        forced=sum(a==0 and q==1 for a,q in zip(aa,obs_q))
        m1=sum(a>0 and q==1 for a,q in zip(aa,obs_q))
        h1=z-forced
        assert h1==sum(a>0 and q==1 and s==0 for a,q,s in zip(aa,obs_q,ss))
        assert 0<=h1<=min(m1,cap-base)
        sharp=comb(m1,h1)*sum(comb(m-m1,k) for k in range(min(m-m1,cap-base-h1)+1))
        assert sharp<=generic
    else:
        assert all(q!=0 or s==1 for q,s in zip(obs_q,ss))
        mz=sum(q==0 for q in obs_q)
        sharp=sum(comb(m-mz,k) for k in range(min(m-mz,cap-base)+1))
        assert sharp<=generic
    return tuple(aa),tuple(ss),tuple(hh),generic,sharp

def run(n):
    num=0; fibers=0; mixed=0; compressed=0
    for c in product(range(3),repeat=n):
        groups={}; compressed_groups={}; signatures={}
        for path in histories(c):
            num+=1
            w=tuple(d for _,d,_,_ in path)
            labels=tuple(j for j,_,_,_ in path)
            for pi in range(2):
                skeleton=tuple(j for j,d,_,_ in path if d%2==pi)
                key=(pi,w,skeleton)
                aa,ss,hh,bound,sharp=audit(c,path,pi)
                skey=(key,ss)
                assert skey not in signatures,(c,key,ss,signatures.get(skey),labels)
                signatures[skey]=labels
                if key not in groups: groups[key]=[aa,bound,sharp,0]
                old=groups[key];assert old[:3]==[aa,bound,sharp]
                old[3]+=1;assert old[3]<=sharp
                long=tuple(j for j,d,_,_ in path if d%2!=pi and d>=3)
                key2=(key,long)
                assert key2 not in compressed_groups,(c,key2,compressed_groups.get(key2),labels)
                compressed_groups[key2]=labels
                _,_,_,b2,s2=audit(c,path,pi,True)
                assert b2==s2==1
                compressed+=int(any(d>=3 and d%2==pi for d in w) and all(d<=2 or d%2==pi for d in w))
        fibers+=len(groups); mixed+=sum(g[3]>1 for g in groups.values())
    return num,fibers,mixed,compressed

def random_tests(seed,count):
    rng=random.Random(seed)
    for _ in range(count):
        n=rng.randrange(1,51)
        c=tuple(rng.randrange(3) for _ in range(n));a=c;path=[]
        while any(a):
            j,d,q,hits,a=rng.choice(moves(a));path.append((j,d,q,hits))
        for pi in range(2):
            audit(c,path,pi);assert audit(c,path,pi,True)[3:]==(1,1)
    return count

def main():
    p=argparse.ArgumentParser();p.add_argument('--max',type=int,default=6);p.add_argument('--random',type=int,default=4000);p.add_argument('--seed',type=int,default=17);args=p.parse_args()
    total=[0]*4
    for n in range(1,args.max+1):
        stats=run(n);total=[x+y for x,y in zip(total,stats)];print(n,*stats,'PASS',flush=True)
    print('TOTAL',*total,'random',random_tests(args.seed,args.random),'PASS',flush=True)
if __name__=='__main__':main()
