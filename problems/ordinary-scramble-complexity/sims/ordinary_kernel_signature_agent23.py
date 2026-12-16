#!/usr/bin/env python3
"""Explicit finite-signature DPs for ordinary matching-kernel scrambles.

Uses only integer arithmetic and the companion exact orientation CSP.
The direct comparator enumerates original cheap bag cuts and actual
vertex deletions, with no root restriction.
"""
from collections import defaultdict
from itertools import combinations,product
import argparse,random
from partial_theta_matching_agent23 import subsets,cover_cost
from kernel_two_anchor_matching_agent23 import generate
from multiroot_kernel_matching_agent23 import compression,cut_shores,comps,requirement,decision,masks_and_costs,feasible,direct


def interval_signatures(w,k):
    """Signature (gap,internal minimum) per interval; terminal gap.
    Internal minimum 0 means singleton. All gaps are nonempty.
    """
    L=len(w);at=[set() for _ in range(L)];at[0].add(())
    for b in range(L):
        for sig in at[b]:
            if len(sig)>=k:continue
            for a in range(b+1,L):
                gap=min(w[b:a])
                for z in range(a,L):
                    inn=min(w[a:z]) if a<z else 0
                    at[z].add(sig+((gap,inn),))
    return {(sig,min(w[b:])) for b in range(L) for sig in at[b]}


def interval_signatures_naive(w,k):
    L=len(w);out=set()
    def rec(b,sig):
        out.add((sig,min(w[b:])))
        if len(sig)==k:return
        for a in range(b+1,L):
            for z in range(a,L):rec(z,sig+((min(w[b:a]),min(w[a:z]) if a<z else 0),))
    rec(0,());return out


def compatible_interval_signature(b,ends,sigs,k):
    nv=b;E=[];I=[]
    for (u,v),(seq,last) in zip(ends,sigs):
        cur=u
        for gap,inn in seq:
            a=nv;nv+=1;E.append((cur,a,gap))
            if inn:
                z=nv;nv+=1;E.append((a,z,inn))
            else:z=a
            I.append((1<<a)|(1<<z));cur=z
        E.append((cur,v,last))
    assert len(I)==k
    for mask in range(1,1<<nv,2):
        if sum(w for u,v,w in E if (mask>>u^mask>>v)&1)>=k:continue
        if any(s&mask==s for s in I) and any(not s&mask for s in I):return False
    return True


def interval_gate(g,k,check=False):
    bags,b,paths,links,A,B,R=g;W=[[len(E) for E in L] for L in links]
    opts=[interval_signatures(w,k) for w in W]
    if check:assert all(o==interval_signatures_naive(w,k) for o,w in zip(opts,W))
    ends=[(p[0],p[-1]) for p in paths]
    return any(compatible_interval_signature(b,ends,S,k) for S in product(*opts) if sum(len(s) for s,t in S)==k)


def ordinary_shores(g,k):
    bags,b,paths,links,A,B,R=g;E=[(u,v,len(L)) for p,LL in zip(paths,links) for u,v,L in zip(p,p[1:],LL)]
    return [s for s in range(1,1<<len(bags),2) if s!=(1<<len(bags))-1 and sum(w for u,v,w in E if (s>>u^s>>v)&1)<k]


def brute_interval_gate(g,k,shores):
    bags,b,paths,links,A,B,R=g;I=[]
    for p in paths:
        for a in range(1,len(p)-1):
            for z in range(a,len(p)-1):I.append(sum(1<<u for u in p[a:z+1]))
    req=[requirement(s,shores) for s in I]
    def rec(start,left,used,a,b):
        if left==0:return True
        for j in range(start,len(I)-left+1):
            if used&I[j]:continue
            x,y=req[j]
            if x&b or y&a:continue
            if rec(j+1,left-1,used|I[j],a|x,b|y):return True
        return False
    return rec(0,k,0,0,0)


def segment_signature(g,i,a,z,k):
    bags,b,paths,links,A,B,R=g;p=paths[i];L=links[i][a:z];w=[len(E) for E in L]
    left=list(sorted(bags[p[a]]));right=list(sorted(bags[p[z]]));P=left+right;K=set(P)
    e0=[cover_cost(L,[u,u+1],set(),K) for u in range(len(L)-1)]
    reps,pi,syn=compression(w,e0);rank={u:j for j,u in enumerate(reps)};table=[]
    for tag in range(1<<len(P)):
        D={v for j,v in enumerate(P) if tag>>j&1}
        c=[cover_cost(L,[u],D,K) for u in range(len(L))]
        e=[cover_cost(L,[u,u+1],D,K) for u in range(len(L)-1)]
        row=tuple(sorted((tuple(rank[u] for u in M),v) for M,v in masks_and_costs(c,e,reps,syn) if v<k))
        table.append(row)
    return (len(left),len(right),tuple(w[u] for u in reps),tuple(table))


def mark_signatures(g,i,k):
    p=g[2][i];L=len(p)-1;S={(a,z):segment_signature(g,i,a,z,k) for a in range(L) for z in range(a+1,L+1)}
    at=[set() for _ in range(L+1)];at[0].add(())
    for a in range(L):
        for seq in at[a]:
            if len(seq)>=k:continue
            for z in range(a+1,L+1):at[z].add(seq+(S[a,z],))
    out=at[-1]
    brute=set()
    for t in range(min(k-1,L-1)+1):
        for marks in combinations(range(1,L),t):
            x=(0,)+marks+(L,);brute.add(tuple(S[a,z] for a,z in zip(x,x[1:])))
    assert out==brute
    return out


def signature_decision(g,k,S):
    bags,b,paths,links,A,B,R=g;sz=[len(Bg) for Bg in bags[:b]];K=[];tabs=[]
    for p,seq in zip(paths,S):
        cur=p[0]
        for j,(left,right,w,tab) in enumerate(seq):
            assert sz[cur]==left
            if j==len(seq)-1:v=p[-1];assert sz[v]==right
            else:v=len(sz);sz.append(right)
            K.append((cur,v,w));tabs.append(tab);cur=v
    nv=0;BG=[]
    for n in sz:BG.append(list(range(nv,nv+n)));nv+=n
    bnew=len(sz);R=set(range(nv));PP=[];LL=[]
    for u,v,w in K:
        p=[u]
        for _ in w[1:]:p.append(len(BG));BG.append([nv]);nv+=1
        p.append(v);PP.append(p);LL.append([[None]*a for a in w])
    gnew=(BG,bnew,PP,LL,0,1,R)
    Q=list(cut_shores(gnew,k,[range(len(w)) for u,v,w in K]).values());req={};out=set()
    for D in subsets(R,k-1):
        active={u for u in range(bnew) if set(BG[u])-D};opts=[]
        for (u,v,w),tab in zip(K,tabs):
            mask=sum(1<<j for j,z in enumerate(BG[u]+BG[v]) if z in D);opts.append(tab[mask])
        for M in feasible(opts,k-1-len(D)):
            C=comps(gnew,active,M);p=set()
            for s in C.values():
                if s not in req:req[s]=requirement(s,Q)
                p.add(req[s])
            out.add(tuple(sorted(p)))
    return decision(out)


def ordinary(g,k,check=True):
    bags,b,paths,links,A,B,R=g
    if any(len(Bg)>=k for Bg in bags):return True,'bag',0
    gate=interval_gate(g,k,check)
    if check:assert gate==brute_interval_gate(g,k,ordinary_shores(g,k))
    if gate:return True,'packing',0
    opts=[mark_signatures(g,i,k) for i in range(len(paths))];cnt=0
    for S in product(*opts):
        if sum(len(s)-1 for s in S)>=k:continue
        cnt+=1
        if signature_decision(g,k,S):return True,'rooted',cnt
    return False,'negative',cnt


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=2301545);ap.add_argument('--cases',type=int,default=100);args=ap.parse_args();rng=random.Random(args.seed);total=defaultdict(int)
    fixtures=[(3,[(0,1,[2]*4),(0,1,[2]*3)],{0,1}),
              (4,[(0,1,[2]*5),(0,1,[2]*3)],{0,1}),
              (5,[(0,1,[1,3,1,3,1]),(0,1,[1,1]),(0,1,[1,2,1])],set())]
    for k,K,shared in fixtures:
        g=generate(rng,k,K,0,1,shared,nested=True);ans,kind,n=ordinary(g,k);shores=ordinary_shores(g,k);real=(*g[:-1],set(range(sum(map(len,g[0])))))
        d,_=direct(real,k,shores);assert ans==d
        total['instances']+=1;total['YES']+=int(ans);total['NO']+=int(not ans);total[kind]+=1;total['signature_trials']+=n;total['cheap_shores']+=len(shores);total['vertex_deletions']+=sum(1 for _ in subsets(real[-1],k-1))
    for j in range(args.cases):
        k=rng.choice([3,4,5]);mode=j%4
        if mode==0:E=[(0,1),(0,1)];shared={0,1}
        elif mode==1:E=[(0,1),(0,1),(0,1)];shared=set()
        elif mode==2:E=[(0,1),(1,2),(2,0)];shared={0,1,2}
        else:E=[(0,1),(1,2),(1,3)];shared=set()
        K=[(u,v,[rng.randint(1,min(2,k-1)) for _ in range(rng.randint(1,4))]) for u,v in E]
        if j%3!=0 and mode in (1,3):K=[(u,v,[1]+w[1:-1]+[1] if len(w)>1 else [1]) for u,v,w in K]
        g=generate(rng,k,K,0,1,shared,nested=(j%3!=0 or bool(j%2)));bags,b,paths,links,A,B,R=g
        if len(bags)>13 or sum(map(len,bags))>22:continue
        ans,kind,n=ordinary(g,k);shores=ordinary_shores(g,k);real=(*g[:-1],set(range(sum(map(len,bags)))))
        d,_=direct(real,k,shores);assert ans==d,(g,k,ans,d,kind)
        total['instances']+=1;total['YES']+=int(ans);total['NO']+=int(not ans);total[kind]+=1;total['signature_trials']+=n
        total['cheap_shores']+=len(shores);total['vertex_deletions']+=sum(1 for _ in subsets(real[-1],k-1))
        if (j+1)%10==0:print('completed',j+1,flush=True)
    print('seed',args.seed,'requested',args.cases)
    for a in sorted(total):print(a,total[a])
    print('PASS')

if __name__=='__main__':main()
