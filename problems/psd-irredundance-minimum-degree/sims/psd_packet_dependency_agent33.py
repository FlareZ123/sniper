"""Deterministic replay of packet-dependency elimination (stdlib only)."""
import argparse,random
from collections import Counter

def order_packets(parts,tree_edges,target,protected=None):
    owner={v:i for i,p in enumerate(parts) for v in p}
    succ={i:owner[v] for i,v in enumerate(target) if v is not None}
    assert all(i!=j for i,j in succ.items())
    und=[set() for _ in parts]
    for i,j in succ.items():
        und[i].add(j);und[j].add(i)
    unseen=set(range(len(parts)));groups=[]
    while unseen:
        todo=[min(unseen)];group=set(todo);unseen-=group
        while todo:
            i=todo.pop()
            for j in und[i]&unseen:
                group.add(j);unseen.remove(j);todo.append(j)
        groups.append(group)
    if protected is not None:groups.sort(key=lambda g:owner[protected] in g)
    result=[]
    for g in groups:
        last=owner[protected] if protected is not None and owner[protected] in g else min(g)
        path=[];pos={};v=last
        while v not in pos:
            pos[v]=len(path);path.append(v)
            if v not in succ:break
            v=succ[v]
        if path[-1] not in succ:spine=path[::-1]
        else:
            assert v in pos and succ[path[-1]]==v
            j=pos[v];spine=path[j:][::-1]+path[:j][::-1]
        off=g-set(path);before=[]
        while off:
            incoming={succ[i] for i in off if i in succ}
            leaf=min(off-incoming);off.remove(leaf);before.append(leaf)
        packet_order=before+spine
        assert len(packet_order)==len(g) and packet_order[-1]==last
        live=set(g)
        for i in packet_order:
            inc=[j for j in live if succ.get(j)==i]
            assert len(inc)<=1
            if inc:final=target[inc[0]]
            elif protected is not None and i==owner[protected]:final=protected
            else:final=min(parts[i])
            tr={v:set() for v in parts[i]}
            for x,y in tree_edges[i]:tr[x].add(y);tr[y].add(x)
            while len(tr)>1:
                x=min(v for v,nb in tr.items() if v!=final and len(nb)==1)
                y=next(iter(tr[x]));tr[y].remove(x);del tr[x];result.append(x)
            assert set(tr)=={final};result.append(final);live.remove(i)
    assert len(result)==len(owner) and len(set(result))==len(owner)
    if protected is not None:assert result[-1]==protected
    return result

def build_case(rng,ncomp):
    parts=[];trees=[];n=0
    for _ in range(ncomp):
        size=rng.randint(1,7);p=list(range(n,n+size));n+=size
        parts.append(p);trees.append([(v,rng.choice(p[:j])) for j,v in enumerate(p) if j])
    owner={v:i for i,p in enumerate(parts) for v in p}
    kinds=[rng.choice('EEW') for _ in parts]
    weak={i:rng.choice(p) for i,p in enumerate(parts) if kinds[i]=='W'}
    targets=[]
    for i,p in enumerate(parts):
        out=[v for v in range(n) if owner[v]!=i and (kinds[i]=='E' or weak.get(owner[v])!=v)]
        targets.append(rng.choice(out) if out and rng.random()<.8 else None)
    ws=list(weak)
    if len(ws)>=2 and rng.random()<.3:
        i,j=rng.sample(ws,2);targets[i]=weak[j];targets[j]=weak[i]
    rows=[set(e) for tr in trees for e in tr]
    for i,p in enumerate(parts):
        if kinds[i]=='E':
            row=set(rng.sample(p,rng.randint(1,len(p))))
            if targets[i] is not None:row.add(targets[i])
            rows.append(row)
    rows += [set(rng.sample(range(n),rng.randint(1,min(n,7)))) for _ in range(rng.randint(0,4))]
    r=len(rows);adj=[set() for _ in range(n+r)]
    def add(x,y):adj[x].add(y);adj[y].add(x)
    prob=rng.random()
    for x in range(n):
        for y in range(x+1,n):
            i,j=owner[x],owner[y]
            if i!=j:
                if weak.get(i)==x and targets[i]!=y:continue
                if weak.get(j)==y and targets[j]!=x:continue
            if rng.random()<prob or (i!=j and (weak.get(i)==x or weak.get(j)==y)):add(x,y)
    for i,w in weak.items():assert len([x for x in adj[w] if owner[x]!=i])<=1
    for j,row in enumerate(rows):
        for v in row:add(v,n+j)
        for i in range(j):add(n+i,n+j)
    return parts,trees,targets,adj,n,r,kinds

def check(adj,order,n,r):
    a=[s.copy() for s in adj];width=0
    for x in order:
        nb=a[x].copy();width=max(width,len(nb))
        assert len(nb)<=r+1,(x,len(nb),r,order)
        for v in nb:a[v].update(nb-{v});a[v].remove(x)
        a[x].clear()
    return width

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--trials',type=int,default=10000)
    ap.add_argument('--seed',type=int,default=33168920261202)
    args=ap.parse_args();rng=random.Random(args.seed);counts=Counter();max_gap=-999
    for t in range(args.trials):
        parts,trees,target,adj,n,r,kinds=build_case(rng,rng.randint(1,14))
        for p in (None,rng.randrange(n)):
            o=order_packets(parts,trees,target,p)
            w=check(adj,o,n,r);max_gap=max(max_gap,w-r);counts['orders']+=1
            counts['protected' if p is not None else 'unprotected']+=1
        counts['weak_packets']+=kinds.count('W');counts['extra_packets']+=kinds.count('E')
    print(dict(counts),'max_width_minus_boundary',max_gap,'PASS')

if __name__=='__main__':main()
