#!/usr/bin/env python3
"""Exact local regression for Agent 48 block-kernel treedepth theorem.
Cheap-cut orientation oracle adapted from weighted-chain-check-agent48.py;
no reduction is used inside the oracle. Standard library only, fixed seed.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations
from random import Random
import argparse, json, time

def compact(edges,k):
    z=defaultdict(int)
    for u,v,w in edges:
        assert u!=v and w>0
        if u>v:u,v=v,u
        z[u,v]=min(k,z[u,v]+w)
    return [(u,v,w) for (u,v),w in sorted(z.items())]

def threshold(vertices,edges,k,retained=None):
    vs=sorted(vertices);n=len(vs);pos={v:i for i,v in enumerate(vs)}
    if n<k:return False
    if k<=1:return bool(n)
    es=compact([(pos[u],pos[v],w) for u,v,w in edges],k)
    full=(1<<n)-1;rm=None if retained is None else sum(1<<pos[v] for v in retained)
    adj=[0]*n
    for u,v,w in es:adj[u]|=1<<v;adj[v]|=1<<u
    def connected(s):
        reached=frontier=s&-s
        while frontier:
            bit=frontier&-frontier;frontier^=bit
            new=adj[bit.bit_length()-1]&s&~reached
            reached|=new;frontier|=new
        return reached==s
    eggs=[s for s in range(1,full+1) if s.bit_count()<=n-k+1 and (rm is None or s&rm) and connected(s)]
    # Subset zeta transform: each entry is the bitset of all eggs inside it.
    contained=[0]*(full+1)
    for i,e in enumerate(eggs):contained[e]=1<<i
    for bit in (1<<j for j in range(n)):
        for start in range(0,full+1,2*bit):
            for s in range(start+bit,start+2*bit):contained[s]|=contained[s-bit]
    hits=[contained[full^sum(1<<v for v in h)] for h in combinations(range(n),k-1)]
    if not all(hits):return False
    cuts=[]
    for s in range(1,full,2):
        if sum(w for u,v,w in es if ((s>>u)^(s>>v))&1)<k:
            a,b=contained[s],contained[full^s]
            if a and b:cuts.append((a,b))
    cuts.sort(key=lambda ab:min(ab[0].bit_count(),ab[1].bit_count()),reverse=True)
    @lru_cache(None)
    def go(allowed):
        if any(not(h&allowed) for h in hits):return False
        choice=None;best=-1
        for a,b in cuts:
            x,y=allowed&a,allowed&b
            if not x or not y:continue
            ax,ay=allowed^x,allowed^y
            fx=any(not(h&ax) for h in hits);fy=any(not(h&ay) for h in hits)
            if fx and fy:return False
            if fx:return go(ay)
            if fy:return go(ax)
            score=min(x.bit_count(),y.bit_count())
            if score>best:best,choice=score,(ax,ay)
        if choice is None:return True
        x,y=choice
        if x.bit_count()<y.bit_count():x,y=y,x
        return go(x) or go(y)
    return go((1<<len(eggs))-1)

def cut_table(vertices,edges,marks,k):
    vs=sorted(vertices);pos={v:i for i,v in enumerate(vs)}
    n=len(vs);mp=[pos[v] for v in sorted(marks)]
    es=[(pos[u],pos[v],w) for u,v,w in compact(edges,k)]
    out=[k]*(1<<len(marks))
    for s in range(1<<n):
        pat=sum(((s>>p)&1)<<i for i,p in enumerate(mp))
        if out[pat]:out[pat]=min(out[pat],sum(w for u,v,w in es if ((s>>u)^(s>>v))&1))
    return out

def word_reduce(word):
    if not word:return ()
    m=min(word);i=word.index(m);j=len(word)-1-word[::-1].index(m)
    if i==j or m>=2:middle=(m,)
    else:middle=(1,2,1) if any(w>1 for w in word[i+1:j]) else (1,)
    return word_reduce(word[:i])+middle+word_reduce(word[j+1:])

def paths_graph(paths,k):
    vs=set();es=[]
    for p,w in paths:vs.update(p);es.extend((u,v,a) for u,v,a in zip(p,p[1:],w))
    return vs,compact(es,k)

def compress_paths(paths,marks,k):
    new=[];fresh=max(v for p,w in paths for v in p)+1
    for p,w in paths:
        split=[0]+[i for i in range(1,len(p)-1) if p[i] in marks]+[len(p)-1]
        for a,b in zip(split,split[1:]):
            z=word_reduce(tuple(w[a:b]))
            if z==tuple(w[a:b]):q=p[a:b+1]
            else:q=[p[a]]+list(range(fresh,fresh+len(z)-1))+[p[b]];fresh+=len(z)-1
            new.append((q,z))
    return paths_graph(new,k)

def saturate(vertices,edges,marks,k):
    adj={v:set() for v in vertices}
    for u,v,w in edges:adj[u].add(v);adj[v].add(u)
    root=min(marks);parent={root:None};children=defaultdict(list)
    def dfs(v):
        for w in sorted(adj[v]):
            if w not in parent:parent[w]=v;children[v].append(w);dfs(w)
    dfs(root);assert set(parent)==vertices
    deleted=0
    def visit(v,ancestors):
        nonlocal deleted
        groups=Counter();keep={v}
        for c in children[v]:
            sub=visit(c,ancestors|{v})
            if sub&marks:keep|=sub
            else:
                anchors=frozenset(a for w in sub for a in adj[w] if a in ancestors|{v});assert anchors
                if groups[anchors]<k:groups[anchors]+=1;keep|=sub
                else:deleted+=len(sub)
        return keep
    kept=visit(root,set());assert marks<=kept
    return kept,[(u,v,w) for u,v,w in edges if u in kept and v in kept],deleted

def make_paths(core_edges,lengths,weights):
    n=max(max(e) for e in core_edges)+1;out=[]
    for (u,v),l,w in zip(core_edges,lengths,weights):
        p=[u]+list(range(n,n+l-1))+[v];n+=l-1;out.append((p,tuple(w)))
    return out

def random_case(rng,k,index):
    if index%4==0:
        m=rng.randrange(k+2,min(k+5,11));ce=[(0,1)]*m;lengths=[2]*m
        ws=[rng.choice(((1,2),(2,1),(1,3),(3,1))) for _ in ce]
        marks={0,1}
        if index%12==0:marks.add(rng.randrange(2,m+2))
        kind='theta_saturation'
    elif index%4==1:
        m=rng.randrange(3,5);ce=[(0,1)]*m;lengths=[rng.randrange(2,5) for _ in ce]
        while sum(lengths)-m+2>9:lengths[max(range(m),key=lambda j:lengths[j])]-=1
        ws=[[rng.randrange(1,4) for _ in range(l)] for l in lengths];marks=None;kind='theta_words'
    else:
        ce=list(combinations(range(4),2)) if index%4==2 else [(u,v) for u in range(2) for v in range(2,5)]+[(0,1)]
        lengths=[1]*len(ce)
        for i in rng.sample(range(len(ce)),rng.randrange(1,4)):lengths[i]=rng.randrange(2,4)
        while max(max(e) for e in ce)+1+sum(l-1 for l in lengths)>9:lengths[max(range(len(ce)),key=lambda j:lengths[j])]-=1
        ws=[[rng.randrange(1,4) for _ in range(l)] for l in lengths];marks=None;kind='K4_core' if index%4==2 else 'bipartite_plus_link_core'
    paths=make_paths(ce,lengths,ws);old,oe=paths_graph(paths,k)
    if marks is None:marks=set(rng.sample(sorted(old),rng.choice((2,2,3))))
    mid,me=compress_paths(paths,marks,k);new,ne,removed=saturate(mid,me,marks,k)
    a=rng.randrange(0,max(1,min(4,13-len(old)+1)))
    if index%3==0 and len(old)+max(0,k-len(marks))<=13:a=max(a,k-len(marks))
    ext=set(range(1000,1000+a));ee=[]
    for u,v in combinations(sorted(ext),2):
        if rng.random()<.6:ee.append((u,v,rng.randrange(1,4)))
    for u in ext:
        choices=[v for v in sorted(marks) if rng.random()<.6] or [rng.choice(sorted(marks))]
        for v in choices:ee.append((u,v,rng.randrange(1,4)))
    return kind,old,oe,new,ne,marks,ext,ee,len(mid),removed

def check_marked(seed,trials):
    rng=Random(seed);stats=Counter();examples=[]
    for i in range(trials):
        k=rng.choice((4,4,5,6));kind,old,oe,new,ne,marks,ext,ee,mid,removed=random_case(rng,k,i)
        if len(new)>=len(old) and not removed:continue
        stats['cases']+=1;stats[kind]+=1;stats['vertices_removed']+=len(old)-len(new)
        stats['actual_saturation']+=bool(removed);stats['path_stage_reduced']+=mid<len(old)
        assert cut_table(old,oe,marks,k)==cut_table(new,ne,marks,k),(kind,old,oe,new,ne,marks,k)
        d=marks|ext;a=threshold(old|ext,oe+ee,k,d);b=threshold(new|ext,ne+ee,k,d)
        assert a==b,('directional',kind,old,oe,new,ne,marks,ext,ee,k,a,b)
        stats['directed_positive']+=a
        u=threshold(new|ext,ne+ee,k)
        if u:
            assert threshold(old|ext,oe+ee,k),('lift',kind,old,oe,new,ne,marks,ext,ee,k)
            stats['unrestricted_lift_positive']+=1
        if removed and a and len(examples)<3:examples.append({'k':k,'old_edges':oe,'new_edges':ne,'marks':sorted(marks),'exterior_edges':ee})
    return dict(stats),examples

def check_boundary(seed,trials):
    rng=Random(seed);stats=Counter()
    for i in range(trials):
        k=rng.choice((4,4,5));p=rng.choice((2,3,k));A=set(range(p));base=[]
        for u,v in combinations(sorted(A),2):
            if rng.random()<(.9 if p>=k and i%2==0 else .5):base.append((u,v,rng.randrange(1,4)))
        typ=[(a,rng.randrange(1,4)) for a in sorted(A) if rng.random()<.7] or [(0,1)]
        m=k+2+rng.randrange(2);old=set(A);full=list(base);new=set(A);reduced=list(base);contributions=[]
        for j in range(m):
            v=p+j;old.add(v);full.extend((v,a,w) for a,w in typ)
            if j<k+1:new.add(v);reduced.extend((v,a,w) for a,w in typ)
            if rng.random()<.7:
                u,a=rng.sample(sorted(A),2);contributions.append((u,a,rng.randrange(1,4)))
        full.extend(contributions);reduced.extend(contributions)
        a=threshold(old,full,k);b=threshold(new,reduced,k);assert a==b,('ordinary',old,full,new,reduced,k,a,b)
        da=threshold(old,full,k,A);db=threshold(new,reduced,k,A);assert da==db,('directed',old,full,new,reduced,k,da,db)
        stats['cases']+=1;stats['ordinary_positive']+=a;stats['directed_positive']+=da
        stats['low_boundary']+=sum(w for a,w in typ)<k;stats['high_boundary']+=sum(w for a,w in typ)>=k
        stats['positive_boundary_contributions']+=bool(contributions)
    A=set(range(4));base=[(u,v,1) for u,v in combinations(range(4),2)]+[(2,3,1)]
    old=A|{4};oe=base+[(0,4,1),(4,1,1)];good=base+[(0,1,1)]
    assert threshold(old,oe,4,A) and threshold(A,good,4) and not threshold(A,base,4)
    stats['boundary_edge_omission_counterexample']=1
    return dict(stats)

def main():
    p=argparse.ArgumentParser();p.add_argument('--marked',type=int,default=300);p.add_argument('--boundary',type=int,default=200);p.add_argument('--seed',type=int,default=195748);p.add_argument('--out');args=p.parse_args()
    start=time.monotonic();m,examples=check_marked(args.seed,args.marked);print('marked',json.dumps(m,sort_keys=True),flush=True)
    b=check_boundary(args.seed+1,args.boundary);print('boundary',json.dumps(b,sort_keys=True),flush=True)
    report={'seed':args.seed,'requested_marked_trials':args.marked,'requested_boundary_trials':args.boundary,'marked':m,'boundary':b,'sample_positive_saturation':examples,'elapsed_seconds':round(time.monotonic()-start,3)}
    if args.out:
        with open(args.out,'w') as f:json.dump(report,f,indent=2,sort_keys=True);f.write('\n')
    print('PASS',report['elapsed_seconds'],flush=True)
if __name__=='__main__':main()
