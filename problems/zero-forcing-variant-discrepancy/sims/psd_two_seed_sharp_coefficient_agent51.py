import itertools,random,argparse,collections
import networkx as nx
from psd_two_seed_linear_agent51 import ordinary_lanes
from psd_three_seed_linear_agent51 import generated

def nested(p,t):
    g=nx.Graph();L=[];center=[];jumps=[];n=0
    assert p>=2 and t>=p
    for i in range(1,p+1):
        if i<p:
            d=2*(t-i)+2;ell=t-i;h=d+ell
        else:h=t-p+2;d=0
        lane=list(range(n,n+2*h+1));n+=len(lane);nx.add_path(g,lane);L.append(lane);center.append(lane[h])
        if i<p:jumps.append((lane[h-d],lane[h+d]))
    for i,(a,b) in enumerate(jumps):g.add_edges_from([(center[i+1],a),(center[i+1],b)])
    for i in range(p-2):g.add_edge(center[i],center[i+2])
    return g,L,center

def analyze(g,seeds,lanes):
    p=len(lanes);which={v:i for i,L in enumerate(lanes) for v in L};pos={v:j for L in lanes for j,v in enumerate(L)};end={L[0] for L in lanes}|{L[-1] for L in lanes}
    def internal(C):
        return sum(1 for L in lanes for j,v in enumerate(L) if v in C and j>0 and L[j-1] not in C and any(w not in C for w in L[j+1:]))
    nodes=[];active=[];roots=[];first={which[v]:-1 for v in seeds}
    episodes={};eid=0
    def add(C,pool,parent,depth,ep=None):
        C=set(C);pool=set(pool);B=set().union(*(set(g[v])-C for v in C));assert B<=pool and len(pool)==2
        labels={which[v] for v in pool};i=len(nodes)
        nodes.append(dict(C=C,pool=pool,labels=labels,parent=parent,depth=depth,children=[],targets={},marked=bool(end&C),h=internal(C),episode=ep))
        assert nodes[-1]['h']<=1
        if parent is None:roots.append(i)
        else:nodes[parent]['children'].append(i)
        return i
    initial_labels={which[v] for v in seeds}
    if len(initial_labels)==2:episodes[0]=dict(pool=set(seeds),parent=None,new=2,births=[]);eid=1
    for C in nx.connected_components(g.subgraph(set(g)-set(seeds))):active.append(add(C,seeds,None,0,0 if eid else None))
    t=0
    while active:
        nxt=[]
        for i in active:
            x=nodes[i];C=x['C'];chosen={}
            for u in sorted(x['pool']):
                W=set(g[u])&C
                if len(W)==1:chosen.setdefault(next(iter(W)),u)
            if not chosen:return None
            x['targets']=chosen;new=(x['pool']-set(chosen.values()))|set(chosen);assert len(new)==2
            labels={which[v] for v in new};touch={which[v] for v in chosen if which[v] not in first};
            for z in touch:first[z]=t
            x['touch']=touch
            ep=None
            children=list(nx.connected_components(g.subgraph(C-set(chosen))))
            if children and len(labels)==2:
                if labels==x['labels']:ep=x['episode'];assert ep is not None
                else:
                    assert labels-x['labels']<=touch
                    ep=eid;eid+=1;episodes[ep]=dict(pool=new,parent=i,new=len(labels-x['labels']),births=[])
            for child in children:nxt.append(add(child,new,i,t+1,ep))
        active=nxt;t+=1
    H=sum(nodes[i]['h'] for i in roots);assert H<=1
    direct=0;marked_cross=0
    for i,x in enumerate(nodes):
        if not x['marked']:
            assert len({which[v] for v in x['C']})==1 and len(x['C'])<=2*(t-x['depth'])
            continue
        inc=max(0,sum(nodes[j]['h'] for j in x['children'])-x['h'])
        cross=[(v,u) for v,u in x['targets'].items() if which[v]!=which[u]];marked_cross+=len(cross)
        assert inc<=1 and inc<=len(cross)
        if not inc:continue
        # All positive fragment births are either double first-touch, or one cross into a partial lane.
        newlane=[(v,u) for v,u in cross if which[v] in x['touch']]
        if newlane:
            assert len(newlane)==2 and len({which[v] for v,u in newlane})==1
            direct+=1
        else:
            assert x['episode'] is not None and len(cross)==1
            v,u=cross[0];ep=episodes[x['episode']]
            b=next(w for w in ep['pool'] if which[w]==which[v]);direction=1 if pos[v]>pos[b] else -1
            ep['births'].append((i,which[v],direction,u,v))
    special=0
    for ep in episodes.values():
        bs=ep['births'];assert len(bs)<=2
        assert len({(z[1],z[2]) for z in bs})==len(bs)
        assert len({z[2] for z in bs})==len(bs) or len({z[1] for z in bs})==1
        parent=ep['parent']
        if parent is not None and len(nodes[parent]['labels'])==1 and ep['new']==1:
            assert len(bs)<=1;special+=1
    M=sum(1 for i,x in enumerate(nodes) if not x['marked'] and (x['parent'] is None or nodes[x['parent']]['marked']))
    assert M<=H+direct+sum(len(ep['births']) for ep in episodes.values())
    if p>=2:
        assert M<=2*p-2,(p,M,episodes,direct,H,g.edges,seeds,lanes)
        assert len(g)<= (6*p-4)*t-2*p+8 or t==0
    return t,M,len(episodes),sum(len(ep['births']) for ep in episodes.values()),special,direct

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--random',type=int,default=1000);ap.add_argument('--seed',type=int,default=180902);a=ap.parse_args();rng=random.Random(a.seed)
    count=0;maxes=[0]*6;tot=[0]*6
    def record(r):
        nonlocal count
        if r is not None:
            count+=1
            for i,v in enumerate(r):maxes[i]=max(maxes[i],v);tot[i]+=v
    for g in nx.graph_atlas_g():
        if len(g)<2:continue
        L=None
        for p in range(1,len(g)+1):
            for s in itertools.combinations(g,p):
                L=ordinary_lanes(g,s)
                if L is not None:break
            if L is not None:break
        for s in itertools.combinations(g,2):record(analyze(g,s,L))
    print('atlas',count,'max',maxes,'tot',tot)
    count=0;maxes=[0]*6;tot=[0]*6
    for _ in range(a.random):
        g,L=generated(rng,rng.randint(2,7))
        for _ in range(10):record(analyze(g,tuple(rng.sample(list(g),2)),L))
    print('random',count,'max',maxes,'tot',tot)
    count=0;maxes=[0]*6;tot=[0]*6
    for p in range(2,13):
        for t in range(p,p+13):
            g,L,c=nested(p,t);seeds=[l[0] for l in L];assert ordinary_lanes(g,seeds) is not None
            r=analyze(g,c[:2],L);assert r is not None and r[0]==t and r[1]==2*p-2
            assert len(g)==(6*p-4)*t-3*p*(p-2)
            leaves=[L[0][0],L[0][-1],L[1][0]];assert all(nx.shortest_path_length(g,u,v)>=2*t for u,v in itertools.combinations(leaves,2))
            record(r)
    print('nested',count,'max',maxes,'tot',tot)
if __name__=='__main__':main()
