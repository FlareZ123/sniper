import itertools,random,argparse,collections
import networkx as nx
from psd_two_seed_linear_agent51 import ordinary_lanes, theta

def check(g,seeds,lanes):
    p=len(lanes); k=len(seeds);assert k==3
    which={v:i for i,L in enumerate(lanes) for v in L};pos={v:j for L in lanes for j,v in enumerate(L)}
    tokens={v:[] for v in g}
    for i,L in enumerate(lanes):tokens[L[0]].append(2*i);tokens[L[-1]].append(2*i+1)
    def internal(C):
        h=0
        for L in lanes:
            h+=sum(1 for j,v in enumerate(L) if v in C and j>0 and L[j-1] not in C and any(w not in C for w in L[j+1:]))
        return h
    nodes=[];active=[];roots=[]
    def add(C,pool,parent,depth):
        C=set(C);pool=set(pool);B=set().union(*(set(g[v])-C for v in C));assert B<=pool and len(pool)==k
        marked=set().union(*(set(tokens[v]) for v in C));i=len(nodes)
        nodes.append(dict(C=C,pool=pool,parent=parent,depth=depth,children=[],targets={},marked=marked,h=internal(C)))
        assert nodes[-1]['h']<=2
        if parent is None:roots.append(i)
        else:nodes[parent]['children'].append(i)
        return i
    for C in nx.connected_components(g.subgraph(set(g)-set(seeds))):active.append(add(C,seeds,None,0))
    t=0
    while active:
        nxt=[]
        for i in active:
            x=nodes[i];C=x['C'];chosen={}
            for u in sorted(x['pool']):
                W=set(g[u])&C
                if len(W)==1:chosen.setdefault(next(iter(W)),u)
            if not chosen:return None
            x['targets']=chosen;new=(x['pool']-set(chosen.values()))|set(chosen)
            assert len(new)==3
            for child in nx.connected_components(g.subgraph(C-set(chosen))):nxt.append(add(child,new,i,t+1))
        active=nxt;t+=1
    first={which[v]:-1 for v in seeds}
    for x in nodes:
        for v in x['targets']:first.setdefault(which[v],x['depth'])
    for x in nodes:
        x['cross']=sum(which[v]!=which[u] for v,u in x['targets'].items())
        x['touch']=any(first[which[v]]==x['depth'] for v in x['targets'])
        x['labels']={which[v] for v in x['pool']}
        assert sum(nodes[j]['h'] for j in x['children'])<=x['h']+x['cross']
        if not x['marked']:
            assert len({which[v] for v in x['C']})==1
            assert len(x['C'])<=4*(t-x['depth'])
    marked=[i for i,x in enumerate(nodes) if x['marked']]
    starts=[i for i in roots if nodes[i]['marked']];paths=[]
    while starts:
        i=starts.pop();path=[]
        while True:
            path.append(i);kids=[j for j in nodes[i]['children'] if nodes[j]['marked']]
            if not kids:break
            starts.extend(kids[1:]);i=kids[0]
        paths.append(path)
    exc=0;blocks=0;maxswitch=0;twoblocks=0
    for path in paths:
        cross=0;length=0
        for i,j in zip(path,path[1:]):
            x,y=nodes[i],nodes[j]
            exceptional=x['touch'] or x['marked']!=y['marked'] or x['labels']!=y['labels']
            if exceptional:
                exc+=1
                if length:
                    assert cross<=2,('block violation',path,g.edges,seeds,lanes,nodes)
                    blocks+=1;maxswitch=max(maxswitch,cross);twoblocks+=cross==2
                cross=length=0
            else:
                length+=1;cross+=x['cross']
                if cross>2:raise AssertionError(('block violation',path,g.edges,seeds,lanes,nodes))
        if length:
            assert cross<=2;blocks+=1;maxswitch=max(maxswitch,cross);twoblocks+=cross==2
    M=sum(1 for i in range(len(nodes)) if not nodes[i]['marked'] and (nodes[i]['parent'] is None or nodes[nodes[i]['parent']]['marked']))
    totalcross=sum(nodes[i]['cross'] for i in marked)
    assert len(paths)<=2*p and exc<=10*p and blocks<=len(paths)+exc
    assert totalcross<=5*(len(paths)+exc)<=60*p
    assert M<=2+totalcross and len(g)<=3+254*p*t
    return t,M,totalcross,exc,blocks,maxswitch,twoblocks

def generated(rng,p):
    g=nx.Graph();L=[];birth={};death={};v=0
    for i in range(p):
        lane=list(range(v,v+rng.randint(1,10)));v=lane[-1]+1;L.append(lane);nx.add_path(g,lane);birth[lane[0]]=0
    active=[0]*p;clock=0
    while any(active[i]+1<len(L[i]) for i in range(p)):
        i=rng.choice([i for i in range(p) if active[i]+1<len(L[i])]);clock+=1;death[L[i][active[i]]]=clock;active[i]+=1;birth[L[i][active[i]]]=clock
    for lane in L:death[lane[-1]]=clock+1
    density=rng.uniform(0.01,0.65)
    for i,j in itertools.combinations(range(p),2):
        for u in L[i]:
            for v in L[j]:
                if max(birth[u],birth[v])<min(death[u],death[v]) and rng.random()<density:g.add_edge(u,v)
    return g,L

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--random',type=int,default=3000);ap.add_argument('--seed',type=int,default=180903);a=ap.parse_args();rng=random.Random(a.seed)
    summary=collections.Counter();maxima=[0]*7
    def record(r):
        if r is not None:
            summary['schedules']+=1;summary['cross']+=r[2];summary['blocks']+=r[4];summary['twoswitch_blocks']+=r[6]
            for i,v in enumerate(r):maxima[i]=max(maxima[i],v)
    for g in nx.graph_atlas_g():
        if len(g)<3:continue
        L=None
        for p in range(1,len(g)+1):
            for s in itertools.combinations(g,p):
                L=ordinary_lanes(g,s)
                if L is not None:break
            if L is not None:break
        for s in itertools.combinations(g,3):record(check(g,s,L))
    print('atlas',dict(summary),'maxima',maxima)
    summary.clear();maxima=[0]*7
    for _ in range(a.random):
        g,L=generated(rng,rng.randint(2,7))
        if len(g)<3:continue
        assert ordinary_lanes(g,[lane[0] for lane in L]) is not None
        for _ in range(10):record(check(g,tuple(rng.sample(list(g),3)),L))
    print('random',dict(summary),'maxima',maxima)
    count=0
    for p in range(3,13):
        for t in range(1,13):
            g,s=theta(p-1,t);a,b=len(g),len(g)+1
            g.add_edges_from([(0,a),(0,b),(a,b)])
            L=ordinary_lanes(g,s+[a]);assert L is not None and len(L)==p
            r=check(g,(0,1,a),L);assert r is not None and r[0]==t
            assert len(g)==4*(p-1)*t-2*p+8
            count+=1
    print('triangle-attached theta constructions PASS',count)
if __name__=='__main__':main()
