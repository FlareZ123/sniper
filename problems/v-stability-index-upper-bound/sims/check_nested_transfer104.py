#!/usr/bin/env python3
"""Deterministic, targeted diagnostic for nested-support transfer theorem.
Sampling is only over ideals/residues; all count and quotient corners for
an included residue are treated exactly. Not used in the analytic proof.
"""
from itertools import product
from math import gcd, lcm
from random import Random
import argparse


def order(d, w):
    return d // gcd(d, *w)


def residue(d, w, k):
    return tuple(k * z % d for z in w)


def group_data(d, u, v):
    Lu, Lv = order(d, u), order(d, v)
    us = {residue(d, u, k) for k in range(Lu)}
    vs = {residue(d, v, k) for k in range(Lv)}
    g = len(us & vs)
    return Lu // g, Lv // g, g, Lu, Lv


def count_table(d, u, v, Lu, Lv):
    # Independent literal reduction: compare every count with all shorter
    # counts in its residue class, testing coordinatewise exponent dominance.
    byres = {}
    entries = []
    for s, t in sorted(product(range(Lu), range(Lv)), key=lambda h: (sum(h), h)):
        z = tuple(s*a+t*b for a,b in zip(u,v))
        r = tuple(a % d for a in z)
        earlier = byres.setdefault(r, [])
        if not any(j+k < s+t and all(b <= a for a,b in zip(z,w)) for j,k,w in earlier):
            entries.append((s,t,z))
        earlier.append((s,t,z))
    return entries


def le(a,b):
    return all(x<=y for x,y in zip(a,b))


def corners(A, B, n):
    current = {(0,)*n}
    for choices in A:
        nxt = set()
        for p in current:
            for x in choices:
                y=tuple(max(a,b) for a,b in zip(p,x))
                if any(le(b,y) for b in B) or any(le(z,y) for z in nxt):
                    continue
                nxt = {z for z in nxt if not le(y,z)}
                nxt.add(y)
        current=nxt
        if not current:
            break
    return current


def max_allowed(B, n):
    if not B:
        return []
    # A globally all-blocked quotient is below max cap in every axis.
    # Branch from the coordinatewise maximum cap minus one, covering all such q.
    hi=tuple(max(b[i] for b in B)-1 for i in range(n))
    if min(hi)<0:
        return []
    todo=[hi]; seen=set(); ans=[]
    while todo:
        q=todo.pop()
        if q in seen:
            continue
        seen.add(q)
        bad=next((b for b in B if le(b,q)),None)
        if bad is None:
            if all(any(b[i]==q[i]+1 and all(b[j]<=q[j] for j in range(n) if j!=i)
                       for b in B) for i in range(n)):
                ans.append(q)
        else:
            for i in range(n):
                if bad[i]>0:
                    p=list(q);p[i]=bad[i]-1;todo.append(tuple(p))
    return ans


def profile(d, table, r):
    n=len(r); rows=[]
    for s,t,z in table:
        c=tuple((a-b+d-1)//d for a,b in zip(z,r))
        G=s+t-sum(c)
        hit=tuple((a-b)%d==1 for a,b in zip(z,r))
        rows.append((c,G,hit))
    for gamma in range(sum(r)//d+1):
        if sum(r)-d*(gamma+1)+1<0:
            continue
        B=set(c for c,G,h in rows if G>gamma)
        A=[]
        for i in range(n):
            req={tuple(max(0,x-(j==i)) for j,x in enumerate(c))
                 for c,G,h in rows if G==gamma and h[i]}
            if not req:
                break
            A.append(req)
        if len(A)<n:
            continue
        C=corners(A,B,n)
        if not C:
            continue
        allblocked=[q for q in max_allowed(B,n) if any(le(c,q) for c in C)]
        yield gamma,C,allblocked


def capacity(d, table, a):
    return max(s+t+sum((x-y)//d for x,y in zip(a,z))
               for s,t,z in table if le(z,a))


def greedy_socle(rng,d,table,n,k):
    cuts=sorted([0,d*k-1]+[rng.randrange(d*k) for _ in range(n-1)])
    a=[cuts[i+1]-cuts[i] for i in range(n)]
    assert capacity(d,table,a)<k
    idx=list(range(n));rng.shuffle(idx)
    for i in idx:
        lo,hi=a[i],d*k
        while hi-lo>1:
            m=(lo+hi)//2;a[i]=m
            if capacity(d,table,a)<k:lo=m
            else:hi=m
        a[i]=lo
    assert capacity(d,table,a)==k-1
    for i in range(n):
        aa=list(a);aa[i]+=1
        assert capacity(d,table,aa)==k
    return tuple(a)


def composition(rng, total, k):
    out=[0]*k
    for _ in range(total):
        out[rng.randrange(k)]+=1
    return out


def families(seed, target):
    rng=Random(seed)
    chosen=set()
    attempts=0
    while len(chosen)<target and attempts<target*3000:
        attempts+=1
        Q=rng.randrange(2,7); P=rng.randrange(Q,10); g=rng.randrange(2,12)
        m=rng.randrange(2,5); pvt=1 if rng.randrange(3) else 2
        if pvt>=Q:
            continue
        a=[rng.randrange(1,g) for _ in range(m-1)]
        a.append((-sum(a))%g)
        if not a[-1] or gcd(g,*a)!=1:
            continue
        lam=rng.choice([z for z in range(1,g) if gcd(g,z)==1])
        b=[lam*x%g for x in a]
        ku=P-sum(a)//g; kv=Q-pvt-sum(b)//g
        if min(ku,kv)<0:
            continue
        d=lcm(P,Q)*g
        if d>144:
            continue
        uc=composition(rng,ku,m);vc=composition(rng,kv,m+pvt)
        u=tuple(d//(P*g)*(a[i]+g*uc[i]) for i in range(m))+(0,)*pvt
        v=tuple(d//(Q*g)*(b[i]+g*vc[i]) for i in range(m))+tuple(d//Q*(1+vc[m+i]) for i in range(pvt))
        assert sum(u)==sum(v)==d and max(u)<d and max(v)<d
        dat=group_data(d,u,v)
        if dat[:3]!=(P,Q,g):
            continue
        key=(d,tuple(sorted(zip(u,v))))
        if key in chosen:
            continue
        chosen.add(key)
        yield d,u,v,dat
    assert len(chosen)==target, (len(chosen),target)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--families',type=int,default=80);ap.add_argument('--residues',type=int,default=64);ap.add_argument('--seed',type=int,default=10420261209)
    args=ap.parse_args(); rng=Random(args.seed+1)
    stats={'families':0,'residues':0,'profiles':0,'minimal_envelopes':0,'all_blocked':0,'max_descent_excess':-100000,'max_lift_excess':-100000}
    qhist={}; examples=[];greedy=0
    for d,u,v,(P,Q,g,Lu,Lv) in families(args.seed,args.families):
        n=len(u);table=count_table(d,u,v,Lu,Lv)
        R=max(s+t for s,t,z in table)
        assert R==g*P+Q-2, (d,u,v,P,Q,g,R)
        KD=R+max(0,Q-4); KL=max(1,R+2*Q-2*n)
        hitchoices=[sorted({(z[i]-1)%d for s,t,z in table}) for i in range(n)]
        rset={tuple(d-1 for _ in u)}
        # Sample both unconstrained hit-compatible residues and residues
        # around a single count (more likely to possess actual socles).
        for k in range(args.residues):
            if k%2:
                rset.add(tuple(rng.choice(x) for x in hitchoices))
            else:
                _,_,z=rng.choice(table)
                rset.add(tuple((z[i]-1-rng.randrange(0, min(d,4)))%d for i in range(n)))
        # Generate actual socles at powers near the theorem's boundaries,
        # plus early and randomly chosen powers. Their residues are added to
        # the all-power profile test; the local lift/descent is tested literally.
        tests=[1,max(1,R-1),R,R+1,KD+1,KL,KL+1]
        tests += [rng.randrange(1,R+Q+2) for _ in range(max(1,args.residues//4))]
        for k in tests:
            a=greedy_socle(rng,d,table,n,k);greedy+=1
            rset.add(tuple(x%d for x in a))
            if k>KD:
                ok=False
                for i in range(n):
                    if a[i]<d:continue
                    b=list(a);b[i]-=d
                    if capacity(d,table,b)!=k-2:continue
                    if all(capacity(d,table,[x+(j==h) for j,x in enumerate(b)])==k-1 for h in range(n)):
                        ok=True;break
                assert ok, ('literal no descent',d,u,v,k,a,R,P,Q,g)
            if k>=KL:
                assert any(capacity(d,table,[x+d*(j==i) for j,x in enumerate(a)])==k for i in range(n)), ('literal no lift',d,u,v,k,a,R,P,Q,g)
        stats['families']+=1;qhist[Q]=qhist.get(Q,0)+1
        for r in sorted(rset):
            stats['residues']+=1
            for gamma,C,B in profile(d,table,r):
                stats['profiles']+=1;stats['minimal_envelopes']+=len(C);stats['all_blocked']+=len(B)
                for q in C:
                    k=sum(q)+gamma+1
                    stats['max_descent_excess']=max(stats['max_descent_excess'],k-KD)
                    assert k<=KD, ('late onset',d,u,v,r,gamma,q,k,R,P,Q,g)
                for q in B:
                    k=sum(q)+gamma+1
                    stats['max_lift_excess']=max(stats['max_lift_excess'],k-KL)
                    assert k<KL, ('late all-blocked',d,u,v,r,gamma,q,k,R,P,Q,g)
                    if k>=R:
                        examples.append((d,u,v,r,gamma,q,k,R,P,Q,g))
    print('PASS',stats,'relative Q histogram',qhist,'literal greedy socles',greedy)
    print('all-blocked at/after R in sample:', examples[:10])

if __name__=='__main__':main()
