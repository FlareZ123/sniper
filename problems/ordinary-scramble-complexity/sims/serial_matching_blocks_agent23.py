#!/usr/bin/env python3
"""Finite diagnostics for serial matching blocks and independent terminal charges.
Uses exact integer orientation CSP and direct vertex-deletion comparator.
"""
from collections import defaultdict
import argparse,random
from partial_theta_matching_agent23 import cover_cost,subsets
from kernel_two_anchor_matching_agent23 import generate
from multiroot_kernel_matching_agent23 import compression,cut_shores,comps,requirement,decision,masks_and_costs,feasible,direct


def instance(rng,k,spec,marks,nested=True):
    # spec: list of blocks; each consists of parallel path words, or one bridge-run word.
    K=[];groups=[]
    for i,W in enumerate(spec):
        groups.append(tuple(range(len(K),len(K)+len(W))))
        K.extend((i,i+1,w) for w in W)
    b=len(spec)+1
    shared={u for u in marks if sum(u in (a,b) for a,b,w in K)==2}
    # Nonroot degree-two kernel nodes can be kept for these diagnostics iff their ports are disjoint.
    g=generate(rng,k,K,0,b-1,shared,nested)
    bags,_,p,L,A,B,_=g
    R={x for u in marks for x in bags[u]}
    return (bags,b,p,L,A,B,R),groups,tuple(marks)


def serial_cuts(Q,groups,marks):
    out=[]
    for key,shore in Q.items():
        mask,z=key;ok=True
        for a,b in zip(marks,marks[1:]):
            transitions=sum(any(z[j]>=0 for j in groups[i]) for i in range(a,b))
            if transitions!=((mask>>a^mask>>b)&1):ok=False;break
        if ok:out.append(shore)
    return out


def compare(g,k,groups,marks,with_direct=False):
    bags,b,paths,links,A,B,R=g;W=[[len(E) for E in L] for L in links]
    K=set(x for u in range(b) for x in bags[u]);assert R<=K and len(R)>=k
    for u in range(b):
        if u in marks:continue
        pp=[{v for E in L for e in E for v in e if v in bags[u]} for p,L in zip(paths,links) if u in (p[0],p[-1])]
        assert sum(map(len,pp))==len(set().union(*pp))
    ee=[[cover_cost(L,[j,j+1],set(),R) for j in range(len(L)-1)] for L in links]
    reps,pi,syn=zip(*(compression(w,e) for w,e in zip(W,ee)))
    Q=cut_shores(g,k,[range(len(w)) for w in W]);Qr=cut_shores(g,k,reps)
    qs=list(Q.values());qrs=list(Qr.values());ss=serial_cuts(Q,groups,marks);srs=serial_cuts(Qr,groups,marks)
    out=[set() for _ in range(4)];cache=[{} for _ in out];stat=defaultdict(int)
    stat.update(instances=1,full_cuts=len(qs),serial_cuts=len(ss),virtual_cuts=len(qrs),virtual_serial_cuts=len(srs))
    def req(s,i):
        if s not in cache[i]:cache[i][s]=requirement(s,(qs,ss,qrs,srs)[i])
        return cache[i][s]
    for D in subsets(R,k-1):
        active={u for u in marks if set(bags[u])-D};assert active
        budget=k-1-len(D)
        cs=[[cover_cost(L,[j],D,R) for j in range(len(L))] for L in links]
        es=[[cover_cost(L,[j,j+1],D,R) for j in range(len(L)-1)] for L in links]
        fo=[masks_and_costs(c,e,range(len(c))) for c,e in zip(cs,es)]
        vo=[masks_and_costs(c,e,r,s) for c,e,r,s in zip(cs,es,reps,syn)]
        fc=[dict(x) for x in fo];vc=[dict(x) for x in vo]
        for j,L in enumerate(fo):
            for M,v in L:
                mm=tuple(sorted({pi[j][x] for x in M}));assert vc[j][mm]<=v
                stat['down_masks']+=1
        for opts,i in [(fo,0),(vo,2)]:
            for M in feasible(opts,budget):
                C=comps(g,active,M);supports=list(C.values())
                for j in (i,i+1):out[j].add(tuple(sorted({req(s,j) for s in supports})))
                stat['virtual_patterns' if i else 'full_patterns']+=1
                if i==2 and any(vc[j][m]<fc[j][m] for j,m in enumerate(M)):stat['synthetic_patterns']+=1
    ans=[decision(P) for P in out];assert len(set(ans))==1,(g,k,ans)
    stat['YES']=int(ans[0]);stat['NO']=int(not ans[0])
    if with_direct:
        d,_=direct(g,k,qs);assert d==ans[0];stat['direct']=1
        stat['vertex_deletions']=sum(1 for _ in subsets(set(range(sum(map(len,bags)))),k-1))
    return stat


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=2301546);ap.add_argument('--cases',type=int,default=90);args=ap.parse_args();rng=random.Random(args.seed);total=defaultdict(int)
    fixtures=[(4,[[[1,2,2,2,2,1]],[[1],[1,1]],[[1,1]]],(0,3)),(5,[[[1,2,2,2,2,1]],[[1,2,1],[1,1]],[[1,1,1,1,1]]],(0,3)),(4,[[[1,1]],[[1,2,2,2,1]],[[1,1],[1,1]],[[1]]],(0,1,4)),(5,[[[1,1],[1,1]],[[1,1,1,1,1]],[[1,1],[1,1]]],(0,3))]
    cases=list(fixtures)
    for j in range(args.cases):
        k=rng.choice([3,4,5]);n=rng.randint(2,4)
        spec=[]
        for i in range(n):
            c=rng.choice([1,1,2]);spec.append([[rng.choice([1,1,2] if k>=4 else [1]) for _ in range(rng.randint(1,3))] for _ in range(c)])
        marks=(0,n) if rng.random()<.7 else (0,rng.randrange(1,n),n)
        cases.append((k,spec,marks))
    for i,(k,spec,marks) in enumerate(cases):
        g,groups,marks=instance(rng,k,spec,marks,nested=True)
        if sum(map(len,g[0]))>27 and i>=len(fixtures):continue
        z=compare(g,k,groups,marks,with_direct=sum(map(len,g[0]))<=20)
        for a,v in z.items():total[a]+=v
        if i%10==0:print('case',i,z['YES'],z['full_patterns'],z['synthetic_patterns'],flush=True)
    print('seed',args.seed,'cases',args.cases)
    for a in sorted(total):print(a,total[a])
    print('PASS')

if __name__=='__main__':main()
