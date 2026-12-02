#!/usr/bin/env python3
"""Exact MaxMinTaRDiS via normalized, pruned boundary profiles.
Small-instance implementation (explicit profile tables), independent brute force.
"""
from itertools import product, combinations
from functools import lru_cache
from random import Random
import time

@lru_cache(None)
def upward(b, tau):
    z=tau+1; full=(1<<z)-1
    return tuple(sum((full^((1<<t)-1))<<(i*z) for i,t in enumerate(ts))
                 for ts in product(range(z+1),repeat=b))

def close(R, A):
    out=0
    while A:
        l=A&-A;out|=R[l.bit_length()-1];A-=l
    return out

def tc(rows):
    R=list(rows)
    for i,ri in enumerate(R):
        mask=1<<i
        for j,rj in enumerate(R):
            if rj&mask:R[j]=rj|ri
    return tuple(R)

def lift(x, a, z):
    j=a*z;lo=(1<<j)-1
    return (x&lo)|((x&~lo)<<z)

def drop(x,a,z):
    j=a*z;lo=(1<<j)-1
    return (x&lo)|((x>>(j+z))<<j)

def put(tab,p,q,c):
    old=tab.get((p,q))
    if old is None or c<old:tab[p,q]=c

def canonical(b,tau,R,used,f,prune=True):
    full=(1<<(b*(tau+1)))-1
    base=min(c for (p,q),c in f.items() if q==full)
    assert all(c>=base for c in f.values())
    profile=tuple(sorted((p,q,c-base) for (p,q),c in f.items()
                         if not prune or c<=base+b))
    return (R,used,profile),base

def retain(out,key,val):
    if key not in out or out[key]<val:out[key]=val

def unpack(key):
    R,used,profile=key
    return R,used,{(p,q):c for p,q,c in profile}

def introduce(table,oldbag,v,tau,prune):
    z=tau+1;b=len(oldbag);bag=tuple(sorted(oldbag+(v,)));a=bag.index(v)
    m=((1<<z)-1)<<(a*z);out={}
    for key,base in table.items():
        R,used,f=unpack(key)
        R=list(lift(r,a,z) for r in R)
        R[a*z:a*z]=[m&~((1<<(a*z+t))-1) for t in range(z)]
        used=used[:a]+(0,)+used[a:]
        raw={}
        for (p,q),c in f.items():
            for t in range(z+1):
                qq=lift(q,a,z)|(m&~((1<<(a*z+t))-1))
                raw[lift(p,a,z),qq]=c
        nk,d=canonical(b+1,tau,tuple(R),used,raw,prune)
        retain(out,nk,base+d)
    return out,bag

def forget(table,bag,v,tau,prune):
    z=tau+1;b=len(bag);a=bag.index(v);new=bag[:a]+bag[a+1:]
    out={};qvals=upward(b-1,tau);first=1<<(a*z);target=1<<(a*z+tau)
    for key,base in table.items():
        R,used,f=unpack(key);ps={p for p,q in f};raw={}
        for p in ps:
            for seed in (0,1):
                pf=close(R,p|(first if seed else 0));pout=drop(pf,a,z)
                for q in qvals:
                    reach=close(R,pf|lift(q,a,z))
                    if reach&target and (p,reach) in f:
                        put(raw,pout,q,f[p,reach]+seed)
        nr=tuple(drop(r,a,z) for i,r in enumerate(R) if i//z!=a)
        nu=used[:a]+used[a+1:]
        nk,d=canonical(b-1,tau,nr,nu,raw,prune)
        retain(out,nk,base+d)
    return out,new

def edge(table,bag,e,tau,variant,prune):
    z=tau+1;b=len(bag);a,c=map(bag.index,e);out={};qvals=upward(b,tau)
    for key,base in table.items():
        R,used,f=unpack(key);ps={p for p,q in f}
        for t in range(1,tau+1):
            bit=1<<t
            if variant=='happy' and (used[a]|used[c])&bit:continue
            ru=list(R);nu=list(used)
            if variant=='happy':nu[a]|=bit;nu[c]|=bit
            shift=0 if variant=='nonstrict' else 1
            ru[a*z+t-shift]|=1<<(c*z+t)
            ru[c*z+t-shift]|=1<<(a*z+t)
            nr=tc(ru);raw={}
            for p in ps:
                pout=close(nr,p)
                for q in qvals:
                    reach=close(nr,p|q)
                    if (p,reach) in f:put(raw,pout,q,f[p,reach])
            nk,d=canonical(b,tau,nr,tuple(nu),raw,prune)
            retain(out,nk,base+d)
    return out

def join(left,right,bag,tau,variant,prune):
    out={};b=len(bag);qvals=upward(b,tau)
    for lk,lb in left.items():
        R1,u1,f1=unpack(lk);p1s={p for p,q in f1}
        for rk,rb in right.items():
            R2,u2,f2=unpack(rk)
            if variant=='happy' and any(a&b for a,b in zip(u1,u2)):continue
            R=tc(a|b for a,b in zip(R1,R2));used=tuple(a|b for a,b in zip(u1,u2))
            p2s={p for p,q in f2};raw={}
            for p1 in p1s:
                for p2 in p2s:
                    pout=close(R,p1|p2)
                    for q in qvals:
                        reach=close(R,p1|p2|q)
                        if (p1,reach) in f1 and (p2,reach) in f2:
                            put(raw,pout,q,f1[p1,reach]+f2[p2,reach])
            nk,d=canonical(b,tau,R,used,raw,prune)
            retain(out,nk,lb+rb+d)
    return out

def maxmin(n,edges,tau,variant,prune=True):
    # Elimination-tree decomposition, min-degree heuristic; each edge is
    # introduced at the bag of its earlier-eliminated endpoint.
    adj=[set() for _ in range(n)]
    for a,b in edges:adj[a].add(b);adj[b].add(a)
    left=set(range(n));bags={};order=[]
    while left:
        v=min(left,key=lambda v:(len(adj[v]&left),v));nb=adj[v]&left
        bags[v]=tuple(sorted(nb|{v}));order.append(v);left.remove(v)
        for a,b in combinations(nb,2):adj[a].add(b);adj[b].add(a)
    rank={v:i for i,v in enumerate(order)};children={v:[] for v in order};roots=[]
    local={v:[] for v in order}
    for v in order:
        nb=set(bags[v])-{v}
        if nb:children[min(nb,key=rank.get)].append(v)
        else:roots.append(v)
    for a,b in edges:local[min((a,b),key=rank.get)].append((a,b))
    empty={((),(),((0,0,0),)):0}
    def adapt(tab,bag,desired):
        for v in tuple(x for x in bag if x not in desired):tab,bag=forget(tab,bag,v,tau,prune)
        for v in tuple(x for x in desired if x not in bag):tab,bag=introduce(tab,bag,v,tau,prune)
        assert bag==desired
        return tab
    def solve(v):
        bag=bags[v];tab=adapt(empty,(),bag)
        for u in children[v]:
            child=adapt(solve(u),bags[u],bag)
            tab=join(tab,child,bag,tau,variant,prune)
        for e in local[v]:tab=edge(tab,bag,e,tau,variant,prune)
        return tab
    ans=0
    for v in roots:
        t=adapt(solve(v),bags[v],())
        if not t:return None
        ans+=max(t.values())
    return ans

def brute(n,edges,tau,variant):
    best=None
    for labels in product(range(1,tau+1),repeat=len(edges)):
        if variant=='happy':
            used=set();ok=True
            for (a,b),t in zip(edges,labels):
                if (a,t) in used or (b,t) in used:ok=False;break
                used.add((a,t));used.add((b,t))
            if not ok:continue
        rr=[1<<i for i in range(n)]
        for t in range(1,tau+1):
            now=[e for e,l in zip(edges,labels) if l==t]
            if variant=='nonstrict':
                while True:
                    nxt=rr[:]
                    for a,b in now:nxt[a]|=rr[b];nxt[b]|=rr[a]
                    if nxt==rr:break
                    rr=nxt
            else:
                nxt=rr[:]
                for a,b in now:nxt[a]|=rr[b];nxt[b]|=rr[a]
                rr=nxt
        val=min(s.bit_count() for s in range(1<<n) if all(s&r for r in rr))
        best=val if best is None else max(best,val)
    return best

def main():
    rng=Random(3112026);count=0;start=time.time()
    for n in range(1,5):
        all_edges=list(combinations(range(n),2))
        for m in range(1<<len(all_edges)):
            es=[e for j,e in enumerate(all_edges) if m>>j&1]
            for tau in (1,2,3):
                for variant in ('strict','nonstrict','happy'):
                    want=brute(n,es,tau,variant);got=maxmin(n,es,tau,variant)
                    assert got==want,(n,es,tau,variant,got,want)
                    count+=1
        print('exhaustive n',n,'checks',count,'seconds',round(time.time()-start,1),flush=True)
    for _ in range(150):
        n=rng.randrange(3,8);tau=rng.randrange(1,4)
        es=[(rng.randrange(v),v) for v in range(1,n) if rng.random()<.85]
        if rng.random()<.2:
            es=list(set(es)|{tuple(sorted(rng.sample(range(n),2)))})
        for variant in ('strict','nonstrict','happy'):
            want=brute(n,es,tau,variant);got=maxmin(n,es,tau,variant)
            assert got==want,(n,es,tau,variant,got,want)
            count+=1
    for _ in range(30):
        n=rng.randrange(5,10);tau=rng.randrange(2,5)
        es=[(rng.randrange(v),v) for v in range(1,n)]
        for variant in ('nonstrict','happy'):
            got=maxmin(n,es,tau,variant,True);want=maxmin(n,es,tau,variant,False)
            assert got==want,(n,es,tau,variant,got,want)
            count+=1
    print('TOTAL',count,'checks; seconds',round(time.time()-start,2),flush=True)

if __name__=='__main__':main()
