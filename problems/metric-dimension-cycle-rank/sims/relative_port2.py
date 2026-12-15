"""Relative slack-one port criterion, arbitrary integer marker positions."""
import argparse,itertools as it,random
import networkx as nx


def data(K,matching,length):
    pairs=[tuple(sorted(e)) for e in matching];used={u for e in pairs for u in e}
    assert len(used)==2*len(pairs)
    ports=pairs+[(u,) for u in sorted(set(K)-used)];idx={u:i for i,A in enumerate(ports) for u in A}
    key=lambda u,v:tuple(sorted((u,v)))
    W=K.copy()
    for u,v in W.edges():W[u][v]['weight']=length[key(u,v)]
    dist=dict(nx.all_pairs_dijkstra_path_length(W,weight='weight'))
    if any(dist[u][v]!=length[key(u,v)] for u,v in K.edges()):return None
    Q=nx.Graph();Q.add_nodes_from(range(len(ports)));arcs=[]
    for u,v in K.edges():
        A,B=idx[u],idx[v]
        if A==B:continue
        if Q.has_edge(A,B):return None
        L=length[key(u,v)];Q.add_edge(A,B);arcs.extend([(A,B,u,v,L),(B,A,v,u,L)])
    if any(not any(A==i and u==w for A,B,u,v,L in arcs) for i,ps in enumerate(ports) if len(ps)==2 for w in ps):return None
    ls=[length[e] for e in pairs]+[0]*(len(ports)-len(pairs))
    return ports,idx,dist,Q,arcs,ls


def metric(D,positions):
    ports,idx,dist,Q,arcs,ls=D
    a={};shift=[]
    for A,ps in enumerate(ports):
        if len(ps)==1:a[ps[0]]=0;shift.append(0)
        else:
            u,v=ps;t=positions[A];l=ls[A];assert 0<=t<=l
            a[u]=t;a[v]=l-t;shift.append(min(t,l-t))
    beta={u:a[u]-shift[idx[u]] for u in idx}
    F={u:[min(dist[u][v]+a[v] for v in ps)-shift[B] for B,ps in enumerate(ports)] for u in idx}
    return a,shift,beta,F


def criterion(D,positions,old=False):
    ports,idx,dist,Q,arcs,ls=D
    a,shift,beta,F=metric(D,positions)
    if any(F[u][B]<=beta[u] for u,A in idx.items() for B in range(len(ports)) if B!=A):return False
    if old:
        if any(abs(ls[A]-2*positions[A])>1 for A,ps in enumerate(ports) if len(ps)==2):return False
        return all(F[w][B]>=L+beta[v] for A,B,u,v,L in arcs for w in ports[A])
    if not all(F[w][B]-beta[w]>=L+beta[v]-beta[u]-1 for A,B,u,v,L in arcs for w in ports[A]):return False
    for A,ps in enumerate(ports):
        if len(ps)==1:continue
        D0=abs(a[ps[0]]-a[ps[1]])
        if not D0:continue # minimal effective edge proves discriminator
        near,far=sorted(ps,key=lambda u:a[u])
        if not any(F[near][B]-beta[near]-(F[far][B]-beta[far])>=2*D0-1 for C,B,u,v,L in arcs if C==A and u==far):return False
    return True


def exact(K,length,D,positions):
    ports,idx,dist,Q,arcs,ls=D;G=nx.Graph();G.add_nodes_from(K);nextv=max(K)+1;marks={}
    for u,v in K.edges():
        u,v=sorted((u,v));L=length[u,v];path=[u]+list(range(nextv,nextv+L-1))+[v];nextv+=L-1;G.add_edges_from(zip(path,path[1:]))
        if idx[u]==idx[v]:A=idx[u];marks[A]=path[positions[A]]
    for A,ps in enumerate(ports):
        if len(ps)==1:marks[A]=ps[0]
    distances=dict(nx.all_pairs_shortest_path_length(G));a,shift,beta,F=metric(D,positions)
    code={}
    for x in G:
        vec=[distances[x][marks[A]]-shift[A] for A in range(len(ports))];h=tuple(q-min(vec) for q in vec)
        assert h not in code,(list(K.edges()),length,ports,positions,x,code.get(h));code[h]=x
    # exact weighted-port values must equal the actual subdivided graph distances.
    assert all(distances[u][marks[A]]-shift[A]==F[u][A] for u in K for A in marks)
    return len(G)


def trials(seed,n):
    rng=random.Random(seed);passed=oldpass=newonly=skewpass=vertices=eligible=0;examples=[]
    for k in range(n):
        K=nx.petersen_graph() if k%4==0 else nx.random_regular_graph(3,rng.choice([8,10,12,14,16]),seed=rng.randrange(2**32))
        if not nx.is_biconnected(K):continue
        M=nx.max_weight_matching(K,maxcardinality=True,weight='random_weight')
        # randomize the matching choice by explicit weights
        for u,v in K.edges():K[u][v]['rw']=rng.randrange(1000)
        M=nx.max_weight_matching(K,maxcardinality=True,weight='rw')
        if len(M)<len(K)//2-1:continue
        match={tuple(sorted(e)) for e in M}
        lo=rng.choice([2,3,4]);hi=2*lo+1
        length={tuple(sorted((u,v))):rng.randint(lo,hi) for u,v in K.edges()}
        if k%2==0:
            for e in match:length[e]=rng.choice(list(range(lo+(lo%2),hi+1,2)))
        D=data(K,sorted(match),length)
        if D is None:continue
        eligible+=1;ports,idx,dist,Q,arcs,ls=D
        mid=[tuple(sorted({l//2,(l+1)//2})) for l in ls]
        old=any(criterion(D,p,old=True) for p in it.product(*mid))
        oldpass+=old
        candidates=list(it.product(*mid))
        # exercise deliberately skew placements, not just successful midpoint cases
        for _ in range(24):candidates.append(tuple(rng.randint(max(0,l//2-2),min(l,(l+1)//2+2)) if l else 0 for l in ls))
        good=None
        for p in candidates:
            if not criterion(D,p):continue
            passed+=1;vertices+=exact(K,length,D,p);skewpass+=any(abs(l-2*t)>1 for l,t in zip(ls,p));good=p
        if good is not None and not old:
            newonly+=1
            if len(examples)<2:
                ex=(list(K.edges()),length,sorted(match),good);examples.append(ex);print('NEW',ex,flush=True)
    print('PASS',eligible,'eligible kernels;',oldpass,'old midpoint feasible;',newonly,'new-only kernels;',passed,'certified placements;',skewpass,'skew placements;',vertices,'exact codes')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=20261215);ap.add_argument('--trials',type=int,default=500);args=ap.parse_args();trials(args.seed,args.trials)
