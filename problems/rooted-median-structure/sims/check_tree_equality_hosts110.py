#!/usr/bin/env python3
"""Enumerate equality incidence recipes on small trees; check literal medicos.
Independent BFS and triple intersections from check_unrestricted_product110.
"""
from itertools import product
from collections import defaultdict, Counter
from check_unrestricted_product110 import rank_factor, distances, actual_medicos
from check_tree_products110 import stats, split_weights


def partitions(items, edge):
    if not items:
        yield ()
        return
    x,*rest=items
    for p in partitions(rest,edge):
        yield ((x,),)+p
        for i,g in enumerate(p):
            if all(edge[y]!=edge[x] for y in g):
                yield p[:i]+((x,)+g,)+p[i+1:]


def recipes(T):
    n=len(T)+1; links=[]; next_id=n; blocks=[]; choices=[]
    for u,v,w in T:
        vs,es,short=rank_factor(w,0)
        idx={(0,0):u,(w-1,1):v}
        for p in vs:
            if p not in idx: idx[p]=next_id; next_id+=1
        links.extend((idx[x],idx[y]) for x,y in es)
        if w==1:
            opts=[(),(((0,0),(0,1)),),(((0,0),(0,1)),)*2]
        else:
            opts=[tuple(short)]
            if w==3:
                A=((0,0),(1,0),(2,0),(2,1))
                B=((0,0),(0,1),(1,1),(2,1))
                opts.extend([(A,short[0]),(B,short[1]),(A,B)])
        choices.append([tuple(tuple(idx[p] for p in c) for c in opt) for opt in opts])
    adj=[set() for _ in range(next_id)]
    for u,v in links: adj[u].add(v); adj[v].add(u)
    cap=[0 if w==1 else 2 if w==2 else 1 for u,v,w in T]
    h,L=stats(T,frozenset.union(*split_weights(T)))
    assert h==len(adj)
    for opt in product(*choices):
        chains=[c for cs in opt for c in cs]
        edge=[e for e,cs in enumerate(opt) for c in cs]
        vertex_opts=[]
        for v in range(n):
            inc=[e for e,(a,b,w) in enumerate(T) if v in (a,b)]
            ends=[i for i,c in enumerate(chains) if v in (c[0],c[-1])]
            req=sum(cap[e] for e in inc)-max((cap[e] for e in inc),default=0)
            valid=[]
            for p in partitions(ends,edge):
                crossing=[g for g in p if len(g)>=2]
                t=Counter(edge[i] for g in crossing for i in g)
                if sum(min(t[e],cap[e]) for e in inc)-len(crossing)!=req: continue
                if any(len(g)==1 and cap[edge[g[0]]]==0 for g in p): continue
                valid.append((p,t))
            if not valid: break
            vertex_opts.append(valid)
        else:
            for vc in product(*vertex_opts):
                if any(w>1 and sum(len(c)-1 for c in opt[e])!=4+
                       sum(max(0,vc[v][1][e]-cap[e]) for v in (a,b))
                       for e,(a,b,w) in enumerate(T)): continue
                parent=list(range(len(chains)))
                def root(i):
                    while parent[i]!=i: i=parent[i]
                    return i
                for p,t in vc:
                    for g in p:
                        for j in g[1:]: parent[root(j)]=root(g[0])
                groups=defaultdict(list)
                for i,c in enumerate(chains): groups[root(i)].append(i)
                fs=[]
                for g in groups.values():
                    assert len({edge[i] for i in g})==len(g)
                    fs.append(set().union(*(chains[i] for i in g)))
                assert sum(map(len,fs))==L
                yield adj,fs,opt


def check(T,adj,fs):
    n=len(T)+1; h=len(adj); out=[set(a) for a in adj]
    for F in fs:
        idx={p:len(out)+j for j,p in enumerate(sorted(F))}
        out.extend(set() for _ in F)
        for p in F:
            u=idx[p]; out[u].add(p); out[p].add(u)
            out[u].update(idx[v] for v in adj[p]&F)
    D=distances(out)
    assert actual_medicos(D)==set(range(n)),(T,fs,actual_medicos(D))
    tadj=[[] for _ in range(n)]
    for a,b,w in T: tadj[a].append((b,w)); tadj[b].append((a,w))
    for a in range(n):
        d={a:0}; q=[a]
        for b in q:
            for c,w in tadj[b]:
                if c not in d: d[c]=d[b]+w; q.append(c)
        assert D[a][:n]==[d[b] for b in range(n)]
    return len(out)


def main():
    hist=Counter(); count=vertices=0
    Tlist=[]
    for n in range(2,5):
        for parents in product(*(range(v) for v in range(1,n))):
            for weights in product((1,2,3,4),repeat=n-1):
                Tlist.append(tuple((p,v,w) for v,(p,w) in enumerate(zip(parents,weights),1)))
    for T in Tlist:
        for adj,fs,opt in recipes(T):
            vertices+=check(T,adj,fs); count+=1
            for e,(_,_,w) in enumerate(T):
                if w==3: hist['rank3_lengths_'+str(sorted(len(c)-1 for c in opt[e]))]+=1
                if w==1 and opt[e]: hist['light_bridge_'+str(len(opt[e]))]+=1
    assert hist['rank3_lengths_[2, 3]'] and hist['rank3_lengths_[3, 3]'] and hist['light_bridge_2']
    print('PASS',len(Tlist),'trees',count,'literal equality hosts',vertices,'vertices',dict(hist))

if __name__=='__main__': main()
