import itertools,random,argparse,collections
import networkx as nx
from psd_two_seed_linear_agent51 import ordinary_lanes,theta
from psd_three_seed_linear_agent51 import generated

def capacity(p,t):
    if t==0:return 2
    if p==1:return 4*t+2
    if t==1:return 2*p+4
    if t==2:return 6*p+4
    return (6*p-4)*t-7*(p-2)

def parallel(p,t):
    assert p>=2 and t>=3
    g=nx.Graph();L=[];center=[];jumps={};n=0
    for i in range(p):
        if i==1:h=t;d=0
        else:
            r=1 if i==0 else 2
            d=2*(t-r)+2;ell=t-r;h=d+ell
        lane=list(range(n,n+2*h+1));n+=len(lane);nx.add_path(g,lane);L.append(lane);center.append(lane[h])
        if i!=1:jumps[i]=(lane[h-d],lane[h+d])
    for i,(a,b) in jumps.items():g.add_edges_from([(center[1],a),(center[1],b)])
    for i in range(2,p):g.add_edge(center[0],center[i])
    return g,L,center

def check(g,seeds,lanes):
    p=len(lanes);which={v:i for i,L in enumerate(lanes) for v in L};pos={v:j for L in lanes for j,v in enumerate(L)}
    blue=set(seeds);initial=set(which[v] for v in seeds);first={i:0 for i in initial};nodes=[];active=[];episodes={};eid=0;counts=[];touches={};initial_jumps=0
    def add(C,pool,parent,ep):
        C=set(C);pool=set(pool);B=set().union(*(set(g[v])-C for v in C));assert B<=pool and len(pool)==2
        labels={which[v] for v in pool};i=len(nodes);nodes.append(dict(C=C,pool=pool,labels=labels,parent=parent,episode=ep));return i
    if len(initial)==2:episodes[0]=dict(pool=blue.copy(),parent=None,new=2,round=0,jumps=[]);eid=1
    for C in nx.connected_components(g.subgraph(set(g)-blue)):active.append(add(C,blue,None,0 if eid else None))
    t=0
    while active:
        t+=1;nxt=[];targets=set();interiors=set()
        for i in active:
            x=nodes[i];C=x['C'];chosen={}
            for u in sorted(x['pool']):
                W=set(g[u])&C
                if len(W)==1:chosen.setdefault(next(iter(W)),u)
            if not chosen:return None
            assert not(targets&set(chosen));targets.update(chosen)
            new=(x['pool']-set(chosen.values()))|set(chosen);assert len(new)==2
            labels={which[v] for v in new};touch={which[v] for v in chosen if which[v] not in first};
            for z in touch:
                first[z]=t;touches[z]=(t,sum(which[v]==z for v in chosen))
            for v,u in chosen.items():
                if any(w in blue and which[w]==which[v] for w in g[v]):continue
                interiors.add(v);assert which[v]!=which[u]
                if which[v] in touch:continue
                assert x['episode'] is not None and len(labels)==1
                ep=episodes[x['episode']];b=next(w for w in ep['pool'] if which[w]==which[v]);direction=1 if pos[v]>pos[b] else -1
                ep['jumps'].append((t,which[v],direction,u,v))
            children=list(nx.connected_components(g.subgraph(C-set(chosen))));ep=None
            if children and len(labels)==2:
                if labels==x['labels']:ep=x['episode'];assert ep is not None
                else:
                    assert labels-x['labels']<=touch
                    ep=eid;eid+=1;episodes[ep]=dict(pool=new,parent=i,new=len(labels-x['labels']),round=t,jumps=[])
            for child in children:nxt.append(add(child,new,i,ep))
        a=len(interiors);counts.append(a);prev=sum(counts[:-1]);assert len(targets)<=a+2*(2+prev)
        blue.update(targets);active=nxt
    jumps=0;special=0;double=0
    for ep in episodes.values():
        bs=ep['jumps'];assert len(bs)<=2 and len({z[2] for z in bs})==len(bs)
        assert all(z[0]>ep['round'] for z in bs)
        jumps+=len(bs);parent=ep['parent']
        if parent is not None and len(nodes[parent]['labels'])==1 and ep['new']==1:assert len(bs)<=1;special+=1
    assert len(touches)==p-len(initial)
    double=sum(m==2 for r,m in touches.values());assert all(m in (1,2) for r,m in touches.values())
    assert sum(counts)==sum(m for r,m in touches.values())+jumps
    assert len(g)<=2+4*t+sum((2*(t-r)+1)*a for r,a in enumerate(counts,1))<=capacity(p,t) or p==1
    assert len(g)<=capacity(p,t),(p,t,len(g),counts,episodes,touches)
    return t,sum(counts),jumps,double,special

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--random',type=int,default=500);ap.add_argument('--seed',type=int,default=180904);ap.add_argument('--skip-atlas',action='store_true');ap.add_argument('--skip-families',action='store_true');ap.add_argument('--max-p',type=int,default=12);ap.add_argument('--max-t',type=int,default=12);a=ap.parse_args();rng=random.Random(a.seed)
    count=0;tot=[0]*5
    def record(r):
        nonlocal count
        if r is not None:
            count+=1
            for i,v in enumerate(r):tot[i]+=v
    for g in ([] if a.skip_atlas else nx.graph_atlas_g()):
        if len(g)<2:continue
        L=None
        for p in range(1,len(g)+1):
            for s in itertools.combinations(g,p):
                L=ordinary_lanes(g,s)
                if L is not None:break
            if L is not None:break
        for s in itertools.combinations(g,2):record(check(g,s,L))
    print('atlas',count,'totals',tot)
    count=0;tot=[0]*5
    for _ in range(a.random):
        g,L=generated(rng,rng.randint(2,7))
        for _ in range(10):record(check(g,tuple(rng.sample(list(g),2)),L))
    print('random',count,'totals',tot)
    count=0;tot=[0]*5
    for p in ([] if a.skip_families else range(2,a.max_p+1)):
        for t in range(1,a.max_t+1):
            if t<=2:
                g,s=theta(p,t);L=ordinary_lanes(g,s);seeds=(0,1)
            else:
                g,L,c=parallel(p,t);assert ordinary_lanes(g,[l[0] for l in L]) is not None;seeds=c[:2]
                leaves=[L[0][0],L[0][-1],L[1][0]];assert all(nx.shortest_path_length(g,u,v)>=2*t for u,v in itertools.combinations(leaves,2))
            assert L is not None and len(L)==p
            r=check(g,seeds,L);assert r is not None and r[0]==t and len(g)==capacity(p,t)
            record(r)
    print('exact capacity families',count,'totals',tot)
if __name__=='__main__':main()
