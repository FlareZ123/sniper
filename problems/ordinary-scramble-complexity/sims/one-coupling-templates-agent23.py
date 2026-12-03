#!/usr/bin/env python3
"""Exact small-instance regression for the one-unmarked-coupling template theorem.
Standard library only.  The reference oracle enumerates vertex deletions and
all cheap bag-monochromatic cuts.  The second oracle uses profile-wise
coordinate-extremal template requirements, not compatibility of the eggs that
cover deletions.  Both solve their finite orientation constraints exactly.
"""
from itertools import combinations
from collections import defaultdict
from random import Random
import json

RNG = Random(231203)

def bits(x):
    while x:
        t=x & -x; yield t.bit_length()-1; x-=t

def subsets(n,k):
    for i in range(k+1):
        for s in combinations(range(n),i): yield sum(1<<j for j in s)

def reduce_masks(ms):
    ans=[]
    for x in sorted(set(ms),key=lambda q:(q.bit_count(),q)):
        if not any((y & x)==y for y in ans): ans.append(x)
    return tuple(ans)

def sat(clauses,nc):
    # Each clause: OR of options, each option: AND of groups, each group:
    # OR of masks of orientation literals which must all hold.
    if any(not c for c in clauses): return False,None,0
    low=(1<<nc)-1
    def opp(x): return ((x & low)<<nc) | (x>>nc)
    memo=set(); nodes=0
    def solve(A):
        nonlocal nodes
        nodes+=1
        if A in memo: return None
        O=opp(A); best=None
        for clause in clauses:
            possible=[]; done=False
            for option in clause:
                live=[]; ok=True
                for group in option:
                    if any((x & ~A)==0 for x in group): continue
                    g=tuple(x for x in group if not x&O)
                    if not g: ok=False; break
                    live.append(g)
                if ok:
                    if not live: done=True; break
                    possible.append(live)
            if done: continue
            if not possible: memo.add(A); return None
            score=(len(possible), min(len(g) for op in possible for g in op))
            if best is None or score<best[0]: best=(score,possible)
        if best is None: return A
        # Any orientation bit in an unresolved live group may be branched on.
        group=min((g for op in best[1] for g in op),key=lambda g:(len(g),sum((x&~A).bit_count() for x in g)))
        lit=(min(group,key=lambda x:(x&~A).bit_count())&~A)
        lit &= -lit
        assert lit and not lit&A and not opp(lit)&A
        for b in (lit,opp(lit)):
            sol=solve(A|b)
            if sol is not None: return sol
        memo.add(A); return None
    a=solve(0); return a is not None,a,nodes

def case(a,r,h,lens,high=False,marked=False,one_anchor=False,planted=False):
    # Build actual port cliques, allowing shared ports and shared end neighbors.
    # Each node in q is a core vertex or a robust bag; links have actual edges.
    m=len(lens); n=a; modules=[]; qverts=[[i] for i in range(a)]
    adj=[0]*a; qe=defaultdict(int); linkcaps=[]
    def add(u,v,w,qu,qv):
        assert u!=v
        adj[u]|=1<<v;adj[v]|=1<<u
        if qu!=qv: qe[min(qu,qv),max(qu,qv)]+=w
    for _ in range(m):
        bs=[]
        for _ in range(lens[len(modules)]):
            b=1 if planted else RNG.randint(1,2)
            vs=list(range(n,n+b));n+=b;adj.extend([0]*b)
            j=len(qverts);qverts.append(vs);bs.append(j)
            for u,v in combinations(vs,2): add(u,v,r,j,j)
        modules.append(bs)
        caps=[]
        for x,y in zip(bs,bs[1:]):
            c=1 if planted else RNG.randint((r+1)//2 if high else 1,r-1)
            caps.append(c)
            for _ in range(c): add(RNG.choice(qverts[x]),RNG.choice(qverts[y]),1,x,y)
        linkcaps.append(caps)
        if planted:
            add(0,qverts[bs[0]][0],1,0,bs[0]);add(1,qverts[bs[-1]][0],1,1,bs[-1])
        elif one_anchor:
            u=RNG.randrange(a)
            for b in (bs[0],bs[-1]): add(u,RNG.choice(qverts[b]),1,u,b)
        else:
            for b in set((bs[0],bs[-1])):
                for _ in range(RNG.randint(1,2)):
                    u=RNG.randrange(a);add(u,RNG.choice(qverts[b]),RNG.randint(0,2),u,b)
    for u,v in combinations(range(a),2):
        if not planted and RNG.random()<.30: add(u,v,RNG.randint(0,2),u,v)
    # In most tests all nonempty root subsets are eligible.  Also exercise
    # arbitrary eligibility, including non-upward-closed collections.
    elig=[x for x in range(1,1<<a) if planted or RNG.random()<.85]
    if not elig: elig=[1]
    root=(1<<a)-1; full=(1<<n)-1; Q=(1<<len(qverts))-1
    vq={v:j for j,vs in enumerate(qverts) for v in vs}
    qmasks=[sum(1<<v for v in vs) for vs in qverts]
    # All cheap cuts, with one orientation representative (root vertex 0 fixed).
    cuts=[]; simple=[]
    for s in range(1,Q):
        if not s&1: continue
        cap=sum(w for (u,v),w in qe.items() if ((s>>u)^(s>>v))&1)
        if cap>=r: continue
        trans=[tuple(i for i,(u,v) in enumerate(zip(bs,bs[1:])) if ((s>>u)^(s>>v))&1) for bs in modules]
        idx=len(cuts);cuts.append(s)
        if all(len(ts)<=1 for ts in trans): simple.append((idx,trans))
    nc=len(cuts)
    # Enumerate actual vertex-deletion witnesses and deduplicate trace shapes.
    doms=set(); shapes=set(); actual=0
    for D in subsets(n,h-1):
        options=set()
        for X in elig:
            if X&D:continue
            live=full & ~(D|(root^X))
            C=X&-X; frontier=C
            while frontier:
                v=(frontier&-frontier).bit_length()-1;frontier&=frontier-1
                new=adj[v]&live&~C;C|=new;frontier|=new
            if X&~C:continue
            e=sum(1<<j for j,vs in enumerate(qmasks) if C&vs)
            options.add(e);shapes.add(e);actual+=1
        doms.add(tuple(sorted(options)))
    shapes=sorted(shapes); ids={e:i for i,e in enumerate(shapes)}
    domains=[tuple(ids[e] for e in opts) for opts in sorted(doms)]
    req=[]
    for e in shapes:
        x=0
        for i,s in enumerate(cuts):
            if not e&~s:x|=1<<i
            elif not e&s:x|=1<<(i+nc)
        req.append(x)
    def opp(x):return ((x&((1<<nc)-1))<<nc)|(x>>nc)
    ref=[tuple(((req[j],),) for j in domain) for domain in domains]
    yes,sol,nodes=sat(ref,nc)
    # Choose no markers or a random subset.  Compute finite profiles.
    M=[]
    for bs in modules:
        M.append(set(i for i in range(len(bs)-1) if marked and ((len(M)==0) if planted else RNG.random()<.70)))
    def local(e,bs): return tuple(i for i,v in enumerate(bs) if e>>v&1)
    occ=[[local(e,bs) for bs in modules] for e in shapes]
    profiles=[];types=[]
    for i,e in enumerate(shapes):
        p=[e&root]; typ=[]
        for l,(bs,caps) in enumerate(zip(modules,linkcaps)):
            u=occ[i][l];side=0 if not u else 3 if u[0]==0 and u[-1]==len(bs)-1 else 1 if u[0]==0 else 2
            assert not u or u[0]==0 or u[-1]==len(bs)-1
            if side==1:
                assert u==tuple(range(u[-1]+1));v=min(caps[u[-1]:],default=r)
            elif side==2:
                assert u==tuple(range(u[0],len(bs)));v=min(caps[:u[0]],default=r)
            else:v=min(caps,default=r) if side==0 else r
            p.append((side,v,tuple((not u or u[-1]<=t,not u or u[0]>t) for t in sorted(M[l]))));typ.append(side)
        profiles.append(tuple(p));types.append(typ)
    groups=defaultdict(list)
    for i,p in enumerate(profiles): groups[p].append(i)
    # Worst-case local cost for every pair of realized profiles, for a left
    # trace and a right trace.  Extremal occupied positions are independent.
    leftmax={p:tuple(max((occ[t][l][-1] if occ[t][l] else 0) for t in g) for l in range(m)) for p,g in groups.items()}
    rightmin={p:tuple(min((occ[t][l][0] if occ[t][l] else len(modules[l])-1) for t in g) for l in range(m)) for p,g in groups.items()}
    def universal(i,j,l,left):
        p,q=profiles[i],profiles[j]
        if not left:p,q=q,p
        return min(linkcaps[l][leftmax[p][l]:rightmin[q][l]],default=r)
    # Promise: every separable pair has a simple cut with at most one
    # nonuniversal local cost.  Also record the weaker marked-coupling test.
    sep_pairs=0;good=True;mark_good=True;multi=0;transfer=0
    separating=[]
    for i,e in enumerate(shapes):
        for j in range(i):
            f=shapes[j]
            if not req[i]&opp(req[j]): continue
            sep_pairs+=1;choice=None;mark_choice=False
            for t,ts in simple:
                s=cuts[t]
                if not ((not e&~s and not f&s) or (not f&~s and not e&s)):continue
                coupling=[];bad=[]
                for l,bb in enumerate(modules):
                    if not ts[l]:continue
                    k=ts[l][0]
                    if occ[i][l] and occ[j][l] and k not in M[l]: coupling.append(l)
                    # Is i on the left end's side of this cut?
                    left=bool(e&s)==bool(s&(1<<bb[0]))
                    if linkcaps[l][k]<universal(i,j,l,left):bad.append(l)
                if len(coupling)>1: multi+=1
                if len(coupling)<=1:mark_choice=True
                if len(bad)<=1 and choice is None:choice=(t,ts,bad)
                if choice is not None and mark_choice:break
            if not mark_choice:mark_good=False
            if choice is None:good=False
            else:separating.append((i,j,choice))
    assert good or not mark_good
    if not good:return dict(accepted=0,markedAccepted=int(mark_good),yes=int(yes),n=n,cuts=nc,actual=actual,pairs=sep_pairs,multi=multi,refNodes=nodes)
    options=[]
    def shorter(t,i,l):
        if types[i][l]==1:return occ[t][l][-1]<=occ[i][l][-1]
        if types[i][l]==2:return occ[t][l][0]>=occ[i][l][0]
        return True
    for i,p in enumerate(profiles):
        gs=[reduce_masks(req[t] for t in groups[p] if shorter(t,i,l)) for l in range(m) if types[i][l] in (1,2)]
        if not gs: gs=[reduce_masks(req[t] for t in groups[p])]
        options.append(tuple(gs))
    cert=[tuple(sorted(set(options[i] for i in domain))) for domain in domains]
    yes2,sol2,nodes2=sat(cert,nc)
    assert yes==yes2,(yes,yes2,modules,linkcaps,M)
    # Independently test cut transfer on sampled replacements of each pair.
    for i,j,(_,ts,cp) in separating:
        l=cp[0] if cp else None
        pool_i=[t for t in groups[profiles[i]] if l is None or shorter(t,i,l)]
        pool_j=[t for t in groups[profiles[j]] if l is None or shorter(t,j,l)]
        for _ in range(min(3,len(pool_i)*len(pool_j))):
            t,u=RNG.choice(pool_i),RNG.choice(pool_j)
            assert req[t]&opp(req[u]),(i,j,t,u,cp)
            transfer+=1
    return dict(accepted=1,markedAccepted=int(mark_good),yes=int(yes),n=n,cuts=nc,actual=actual,pairs=sep_pairs,multi=multi,transfer=transfer,refNodes=nodes,certNodes=nodes2,profiles=len(groups),domains=len(domains))

if __name__=='__main__':
    stats=defaultdict(int);accepted=0;yes_accept=0
    for t in range(800):
        r=RNG.choice([3,4,5]);h=RNG.randint(2,min(r,4));a=RNG.choice([3,4]);m=RNG.choice([2,2,3]);lens=[RNG.choice([2,2,3]) for _ in range(m)]
        z=case(a,r,h,lens,high=(t%4==0),marked=(t%4==1),one_anchor=(t%4==2))
        for k,v in z.items():stats[k]+=v
        if z['accepted']:yes_accept+=z['yes'];accepted+=1
    plant0=case(2,3,3,[4,4],planted=True)
    plant1=case(2,3,3,[4,4],planted=True,marked=True)
    assert not plant0["accepted"] and plant1["accepted"] and not plant0["yes"] and not plant1["yes"]
    print(json.dumps(dict(cases=800,accepted=accepted,accepted_yes=yes_accept,**{k:v for k,v in stats.items() if k!='accepted'},plant_no_mark=plant0,plant_marked=plant1),sort_keys=True))
