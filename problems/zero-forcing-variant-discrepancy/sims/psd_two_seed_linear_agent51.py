import itertools, random, argparse
import networkx as nx

def ordinary_lanes(g, seeds):
    blue=set(seeds); nxt={}; prev={}
    while len(blue)<len(g):
        step=None
        for u in sorted(blue):
            white=set(g[u])-blue
            if len(white)==1:
                step=(u, next(iter(white))); break
        if step is None:return None
        u,v=step; assert u not in nxt and v not in prev
        nxt[u]=v;prev[v]=u;blue.add(v)
    lanes=[]
    for u in seeds:
        lane=[u]
        while lane[-1] in nxt:lane.append(nxt[lane[-1]])
        assert len(g.subgraph(lane).edges)==len(lane)-1
        lanes.append(lane)
    assert sum(map(len,lanes))==len(g)
    return lanes

def psd_tree(g, seeds, lanes):
    which={v:i for i,L in enumerate(lanes) for v in L}
    endpoint={v:0 for v in g}
    for L in lanes:
        endpoint[L[0]]+=1;endpoint[L[-1]]+=1
    nodes=[]; initial=[]; active=[]
    def add(C,pool,parent,depth):
        C=set(C); pool=set(pool); B=set().union(*(set(g[v])-C for v in C))
        assert B<=pool and len(pool)==2
        i=len(nodes); nodes.append(dict(C=C,pool=pool,parent=parent,depth=depth,children=[],targets=set(),marked=sum(endpoint[v] for v in C)))
        if parent is not None:nodes[parent]['children'].append(i)
        else:initial.append(i)
        return i
    for C in nx.connected_components(g.subgraph(set(g)-set(seeds))):active.append(add(C,seeds,None,0))
    t=0
    while active:
        nxt=[]
        for i in active:
            x=nodes[i]; C=x['C'];pool=x['pool']; chosen={}
            for u in sorted(pool):
                W=set(g[u])&C
                if len(W)==1:chosen.setdefault(next(iter(W)),u)
            if not chosen:return None
            T=set(chosen); x['targets']=T;newpool=(pool-set(chosen.values()))|T
            assert len(newpool)==2
            for child in nx.connected_components(g.subgraph(C-T)):nxt.append(add(child,newpool,i,t+1))
        active=nxt;t+=1
    # Verify path decomposition and first-touch charge using actual global first round.
    first={which[v]:-1 for v in seeds}
    for x in nodes:
        for v in x['targets']:
            first.setdefault(which[v],x['depth'])
    roots=[]; events=set(); marked_births=0; extra=set()
    for i,x in enumerate(nodes):
        if x['marked']:
            marked_births+=len(x['targets']);assert len(x['targets'])<=2
            if x['marked']==1 and len(x['targets'])==2:
                token=next(v for v in x['C'] if endpoint[v]);assert token not in extra
                extra.add(token)
            uc=[j for j in x['children'] if not nodes[j]['marked']]
            assert len(uc)<=1
            if uc:events.add(i);roots.extend(uc)
        elif x['parent'] is None:roots.append(i)
        if not x['marked']:
            L={which[v] for v in x['C']};assert len(L)==1
            assert len(x['C'])<=2*(t-x['depth'])
    assert sum(not nodes[i]['marked'] for i in initial)<=1
    starts=[i for i in initial if nodes[i]['marked']]; paths=[]
    while starts:
        i=starts.pop();path=[]
        while True:
            path.append(i);kids=[j for j in nodes[i]['children'] if nodes[j]['marked']]
            if not kids:break
            starts.extend(kids[1:]);i=kids[0]
        paths.append(path)
    charged=set()
    for path in paths:
        last=None
        for pos,i in enumerate(path):
            if i not in events:continue
            if last is not None:
                candidates=[]
                for j in path[last+1:pos+1]:
                    for v in nodes[j]['targets']:
                        lane=which[v]
                        if first[lane]==nodes[j]['depth'] and lane not in charged:candidates.append(lane)
                assert candidates,(lanes,seeds,path,last,pos,nodes)
                charged.add(min(candidates))
            last=pos
    p=len(lanes);assert len(paths)<=2*p and len(charged)<=p-len({which[v] for v in seeds})
    assert len(roots)<=3*p and marked_births<=2*p*t+2*p
    if t:assert len(g)<=8*p*t-4*p+4
    else:assert len(g)==2
    return t,len(roots),len(events),len(charged)

def theta(p,t):
    g=nx.Graph();g.add_nodes_from([0,1]);nextv=2; branches=[]; starts=[]
    def attach(root,l):
        nonlocal nextv
        last=root
        for _ in range(l):g.add_edge(last,nextv);last=nextv;nextv+=1
        return last
    for j in range(p):
        L=[0]+list(range(nextv,nextv+2*t))+[1];nextv+=2*t;nx.add_path(g,L);branches.append(L)
        if j<p-1:starts.append(attach(L[1],t-1));attach(L[-2],t-1)
    starts.append(attach(0,t));attach(1,t)
    return g,starts

def main():
    pa=argparse.ArgumentParser();pa.add_argument('--random',type=int,default=300);pa.add_argument('--seed',type=int,default=1809);args=pa.parse_args();rng=random.Random(args.seed)
    tested=0; graphs=0; events=0; maxroots=0; repeats=0
    for g in nx.graph_atlas_g():
        if len(g)<2:continue
        lanes=None
        for p in range(1,len(g)+1):
            for s in itertools.combinations(g,p):
                lanes=ordinary_lanes(g,s)
                if lanes is not None:break
            if lanes is not None:break
        assert lanes
        found=False
        for s in itertools.combinations(g,2):
            r=psd_tree(g,s,lanes)
            if r is not None:tested+=1;events+=r[2];maxroots=max(maxroots,r[1]);repeats+=r[3];found=True
        graphs+=found
    print('atlas successful graphs/schedules/events/maxroots',graphs,tested,events,maxroots,repeats)
    rt=0;re=0;rr=0
    for _ in range(args.random):
        p=rng.randint(2,8);t=rng.randint(1,8);g,s=theta(p,t)
        # Randomly trim pendant tails; retain certified two-source schedules by filtering.
        for v in list(g):
            if g.degree(v)==1 and rng.random()<0.3 and v not in s:g.remove_node(v)
        L=ordinary_lanes(g,s)
        if L is None:continue
        for seeds in [(0,1),tuple(rng.sample(list(g),2))]:
            r=psd_tree(g,seeds,L)
            if r is not None:rt+=1;re+=r[2];rr+=r[3]
    print('random theta schedules/events/repeat charges',rt,re,rr)
    for p in range(2,13):
        for t in range(1,13):
            g,s=theta(p,t);L=ordinary_lanes(g,s);assert L and len(L)==p
            r=psd_tree(g,(0,1),L);assert r is not None and r[0]==t
            assert len(g)==4*p*t-2*p+4
    print('theta constructions PASS',11*12)
    rt=re=rr=0
    for _ in range(1500):
        p=rng.randint(2,6);g=nx.Graph();L=[];birth={};death={};v=0
        for i in range(p):
            lane=list(range(v,v+rng.randint(1,8)));v=lane[-1]+1;L.append(lane);nx.add_path(g,lane);birth[lane[0]]=0
        active=[0]*p;clock=0
        while any(active[i]+1<len(L[i]) for i in range(p)):
            i=rng.choice([i for i in range(p) if active[i]+1<len(L[i])]);clock+=1;death[L[i][active[i]]]=clock;active[i]+=1;birth[L[i][active[i]]]=clock
        for lane in L:death[lane[-1]]=clock+1
        density=rng.uniform(0.02,0.65)
        for i,j in itertools.combinations(range(p),2):
            for u in L[i]:
                for v in L[j]:
                    if max(birth[u],birth[v])<min(death[u],death[v]) and rng.random()<density:g.add_edge(u,v)
        assert ordinary_lanes(g,[lane[0] for lane in L]) is not None
        for seeds in [tuple(rng.sample(list(g),2)) for _ in range(8)]:
            r=psd_tree(g,seeds,L)
            if r is not None:rt+=1;re+=r[2];rr+=r[3]
    print('random interval-lane schedules/events/repeat charges',rt,re,rr)
if __name__=='__main__':main()
